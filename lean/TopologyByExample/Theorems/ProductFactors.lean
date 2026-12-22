/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SparseTwin013

/-!
# Products in which one factor is countable in some sense

* The product of a countably tight space and a first countable space is countably tight, and a
  uniform-height cone over a countably tight space is countably tight.
* The product of a pseudocompact space and a sequentially compact space is pseudocompact.
* If two spaces are of second category and one of them has a countable π-base, then their product
  is of second category.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.ProductFactors

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Countable tightness -/

/-- The product of a countably tight space and a first countable space is countably tight. -/
theorem countablyTightSpace_prod [hX : CountablyTightSpace X] [FirstCountableTopology Y] :
    CountablyTightSpace (X × Y) := by
  refine ⟨fun A ⟨x, y⟩ hxy ↦ ?_⟩
  obtain ⟨V, hV⟩ := (𝓝 y).exists_antitone_basis
  have h : ∀ n, x ∈ closure (Prod.fst '' (A ∩ Prod.snd ⁻¹' V n)) := fun n ↦
    mem_closure_iff_nhds.mpr fun u hu ↦ by
      obtain ⟨p, ⟨hpu, hpV⟩, hpA⟩ := mem_closure_iff_nhds.mp hxy _
        (prod_mem_nhds hu (hV.toHasBasis.mem_of_mem (i := n) trivial))
      exact ⟨p.1, hpu, p, ⟨hpA, hpV⟩, rfl⟩
  choose C hCA hCc hxC using fun n ↦ hX.out _ _ (h n)
  have h' : ∀ n, ∃ D ⊆ A ∩ Prod.snd ⁻¹' V n, D.Countable ∧ Prod.fst '' D = C n := fun n ↦ by
    obtain ⟨D, hD, hDC⟩ := (subset_image_iff.mp (hCA n))
    obtain ⟨E, hED, hEb⟩ := (surjOn_image Prod.fst D).exists_bijOn_subset
    refine ⟨E, hED.trans hD, ?_, hEb.image_eq.trans hDC⟩
    exact countable_of_injective_of_countable_image hEb.injOn
      (by rw [hEb.image_eq, hDC]; exact hCc n)
  choose D hDA hDc hDC using h'
  refine ⟨⋃ n, D n, iUnion_subset fun n ↦ (hDA n).trans inter_subset_left,
    countable_iUnion hDc, mem_closure_iff_nhds.mpr fun t ht ↦ ?_⟩
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp ht
  obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.mp hv
  obtain ⟨a, hau, haC⟩ := mem_closure_iff_nhds.mp (hxC n) u hu
  obtain ⟨p, hp, rfl⟩ := hDC n ▸ haC
  exact ⟨p, huv ⟨hau, hn (hDA n hp).2⟩, mem_iUnion.mpr ⟨n, hp⟩⟩

/-- The product of a first countable space and a countably tight space is countably tight. -/
theorem countablyTightSpace_prod' [FirstCountableTopology X] [CountablyTightSpace Y] :
    CountablyTightSpace (X × Y) := by
  refine ⟨fun A z hz ↦ ?_⟩
  have hs : z.swap ∈ closure (Prod.swap ⁻¹' A) := by
    change z.swap ∈ closure (Homeomorph.prodComm Y X ⁻¹' A)
    rw [← (Homeomorph.prodComm Y X).preimage_closure A]
    exact hz
  obtain ⟨C, hCA, hCc, hC⟩ := (countablyTightSpace_prod (X := Y) (Y := X)).out _ _ hs
  refine ⟨Prod.swap '' C, image_subset_iff.mpr hCA, hCc.image _, ?_⟩
  exact image_closure_subset_closure_image continuous_swap ⟨_, hC, Prod.swap_swap z⟩

/-! ### Pseudocompactness -/

/-- The product of a pseudocompact space and a sequentially compact space is pseudocompact. -/
theorem pseudocompactSpace_prod [hX : PseudocompactSpace X] [SeqCompactSpace Y] :
    PseudocompactSpace (X × Y) := by
  suffices h : ∀ f : C(X × Y, ℝ), BddAbove (range f) by
    refine ⟨fun f ↦ ⟨h f, ?_⟩⟩
    obtain ⟨M, hM⟩ := h (-f)
    refine ⟨-M, forall_mem_range.mpr fun z ↦ ?_⟩
    have := hM (mem_range_self z)
    exact neg_le.mp this
  intro f
  by_contra hf
  have : ∀ n : ℕ, ∃ z, (n : ℝ) < f z := fun n ↦ by
    by_contra! h
    exact hf ⟨n, forall_mem_range.mpr h⟩
  choose z hz using this
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (z n).2
  let K : Set Y := insert y (range fun n ↦ (z (φ n)).2)
  have hK : IsCompact K := hy.isCompact_insert_range
  have hn : K.Nonempty := ⟨y, mem_insert _ _⟩
  have hc : Continuous fun x ↦ sSup ((fun b ↦ f (x, b)) '' K) :=
    hK.continuous_sSup (f := fun x b ↦ f (x, b)) f.continuous
  obtain ⟨⟨M, hM⟩, -⟩ := hX.bddAbove_and_bddBelow_range ⟨_, hc⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have h₁ : f (z (φ n)) ≤ sSup ((fun b ↦ f ((z (φ n)).1, b)) '' K) :=
    le_csSup (hK.image (by fun_prop)).bddAbove
      (mem_image_of_mem _ (mem_insert_of_mem _ (mem_range_self n)))
  have h₂ := hM (mem_range_self (z (φ n)).1)
  have h₃ : (n : ℝ) ≤ φ n := by exact_mod_cast hφ.le_apply
  have h₄ := hz (φ n)
  change sSup _ ≤ M at h₂
  linarith

/-- The product of a sequentially compact space and a pseudocompact space is pseudocompact. -/
theorem pseudocompactSpace_prod' [SeqCompactSpace X] [PseudocompactSpace Y] :
    PseudocompactSpace (X × Y) := by
  refine ⟨fun f ↦ ?_⟩
  have h := (pseudocompactSpace_prod (X := Y) (Y := X)).bddAbove_and_bddBelow_range
    (f.comp ⟨Prod.swap, continuous_swap⟩)
  have : range (f.comp ⟨Prod.swap, continuous_swap⟩ : C(Y × X, ℝ)) = range f :=
    Prod.swap_surjective.range_comp f
  rwa [this] at h

/-! ### Category -/

/-- Suppose that `Y` has a countable π-base and that `X × Y` is meagre. Then `X` or `Y` is
meagre. -/
theorem meagre_or_meagre [hY : CountablePiWeight Y] (h : IsMeagre (univ : Set (X × Y))) :
    IsMeagre (univ : Set X) ∨ IsMeagre (univ : Set Y) := by
  obtain ⟨B, hB, hBc⟩ := hY.out
  obtain ⟨S, hS, hSc, hSU⟩ := isMeagre_iff_eq_countable_union_isNowhereDense.mp h
  refine or_iff_not_imp_left.mpr fun hX ↦ ?_
  let T : Set (X × Y) → Set Y → Set X := fun N V ↦ ⋂ y ∈ V, {x | (x, y) ∈ closure N}
  have hT : ∀ N ∈ S, ∀ V ∈ B, IsNowhereDense (T N V) := fun N hN V hV ↦ by
    have hc : IsClosed (T N V) := isClosed_biInter fun y _ ↦
      isClosed_closure.preimage (Continuous.prodMk_left y)
    change interior (closure (T N V)) = ∅
    rw [hc.closure_eq]
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨y, hy⟩ := (hB.1 V hV).2
    have hsub : interior (T N V) ×ˢ V ⊆ closure N := fun p hp ↦
      mem_iInter₂.mp (interior_subset hp.1) p.2 hp.2
    have : (x, y) ∈ interior (closure N) :=
      interior_maximal hsub (isOpen_interior.prod (hB.1 V hV).1) ⟨hx, hy⟩
    rwa [show interior (closure N) = ∅ from hS N hN] at this
  obtain ⟨x, hx⟩ : ∃ x, ∀ N ∈ S, ∀ V ∈ B, x ∉ T N V := by
    by_contra! hcon
    refine hX (isMeagre_iff_eq_countable_union_isNowhereDense.mpr
      ⟨image2 T S B, forall_mem_image2.mpr hT, hSc.image2 hBc T, ?_⟩)
    refine (eq_univ_of_forall fun x ↦ ?_).symm
    obtain ⟨N, hN, V, hV, hxN⟩ := hcon x
    exact ⟨_, mem_image2_of_mem hN hV, hxN⟩
  refine isMeagre_iff_eq_countable_union_isNowhereDense.mpr
    ⟨(fun N ↦ {y | (x, y) ∈ closure N}) '' S, forall_mem_image.mpr fun N hN ↦ ?_,
      hSc.image _, (eq_univ_of_forall fun y ↦ ?_).symm⟩
  · have hc : IsClosed {y | (x, y) ∈ closure N} :=
      isClosed_closure.preimage (Continuous.prodMk_right x)
    change interior (closure _) = ∅
    rw [hc.closure_eq]
    by_contra hne
    obtain ⟨V, hV, hVs⟩ := hB.2 _ isOpen_interior (ne_empty_iff_nonempty.mp hne)
    refine hx N hN V hV (mem_iInter₂.mpr fun y hy ↦ ?_)
    have : y ∈ {y | (x, y) ∈ closure N} := interior_subset (hVs hy)
    exact this
  · obtain ⟨N, hN, h⟩ := mem_sUnion.mp (hSU ▸ mem_univ (x, y))
    exact ⟨_, mem_image_of_mem _ hN, subset_closure h⟩

/-! ### Uniform-height cones -/

/-- A uniform-height cone over a countably tight space is countably tight. -/
theorem countablyTightSpace_uniformCone [CountablyTightSpace X] :
    CountablyTightSpace (UniformCone X) := by
  have hP : CountablyTightSpace (X × ConeHeight) := countablyTightSpace_prod
  refine ⟨fun A z hz ↦ ?_⟩
  cases z with
  | none =>
    by_cases hA : UniformCone.apex ∈ A
    · exact ⟨{UniformCone.apex}, singleton_subset_iff.mpr hA, countable_singleton _,
        subset_closure rfl⟩
    have h : ∀ n : ℕ, ∃ a ∈ A, UniformCone.height a < 1 / ((n : ℝ) + 1) := fun n ↦ by
      obtain ⟨a, ha, haA⟩ := mem_closure_iff_nhds.mp hz _
        (UniformCone.strip_mem_nhds (Nat.one_div_pos_of_nat (n := n)))
      exact ⟨a, haA, ha⟩
    choose a haA ha using h
    refine ⟨range a, range_subset_iff.mpr haA, countable_range a,
      mem_closure_iff_nhds.mpr fun t ht ↦ ?_⟩
    obtain ⟨ε, hε, h⟩ := UniformCone.exists_strip_subset ht
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact ⟨a n, h ((ha n).trans hn), mem_range_self n⟩
  | some p =>
    have ho := UniformCone.isOpenEmbedding_of (X := X)
    have hp : p ∈ closure (UniformCone.of ⁻¹' A) := by
      rw [← ho.isOpenMap.preimage_closure_eq_closure_preimage ho.continuous]
      exact hz
    obtain ⟨C, hCA, hCc, hC⟩ := hP.out _ _ hp
    exact ⟨UniformCone.of '' C, image_subset_iff.mpr hCA, hCc.image _,
      image_closure_subset_closure_image ho.continuous ⟨p, hC, rfl⟩⟩

end TopologyByExample.ProductFactors
