/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin021`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BanachCategory
section _Consolidated_001

/-!
# The Banach category theorem and homogeneous second-category spaces

We prove the **Banach category theorem** (Banach 1930): in any topological space, an arbitrary
union of open meagre sets is meagre.

As an immediate consequence, every homogeneous topological space of the second category
(`¬ IsMeagre (Set.univ : Set X)`) is a Baire space (`BaireSpace X`): if `BaireSpace X` failed,
there would exist a nonempty open meagre subset `U`, and by homogeneity the union of all open
meagre subsets is all of `X`, contradicting `¬ IsMeagre Set.univ`.

## References

* S. Banach, *Théorème sur les ensembles de première catégorie*, Fund. Math. **16** (1930),
  395–398.
* J. C. Oxtoby, *Measure and Category*, Theorem 16.1.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

private theorem isNowhereDense_of_subset {X : Type*} [TopologicalSpace X] {A B : Set X}
    (hB : IsNowhereDense B) (hAB : A ⊆ B) : IsNowhereDense A :=
  subset_empty_iff.1 ((interior_mono (closure_mono hAB)).trans (subset_empty_iff.2 hB))

private theorem isMeagre_iff_exists_countable_nowhereDense {X : Type*} [TopologicalSpace X]
    {S : Set X} :
    IsMeagre S ↔ ∃ F : ℕ → Set X, (∀ n, IsNowhereDense (F n)) ∧ S ⊆ ⋃ n, F n := by
  constructor
  · intro hS
    obtain ⟨𝒯, h𝒯nwd, h𝒯cnt, hScov⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hS
    by_cases hne : 𝒯.Nonempty
    · obtain ⟨F, hFrange⟩ := h𝒯cnt.exists_eq_range hne
      refine ⟨F, fun n ↦ h𝒯nwd (F n) (hFrange ▸ mem_range_self n), ?_⟩
      simpa only [hFrange, sUnion_range] using hScov
    · rw [not_nonempty_iff_eq_empty] at hne
      refine ⟨fun _ ↦ ∅, fun _ ↦ isNowhereDense_empty, ?_⟩
      simpa only [iUnion_empty, subset_empty_iff, hne, sUnion_empty] using hScov
  · rintro ⟨F, hF, hS⟩
    exact (isMeagre_iUnion fun n ↦ (hF n).isMeagre).mono hS

/-- **Banach category theorem:** in any topological space, the union of an arbitrary family of
open meagre sets is meagre. -/
theorem isMeagre_sUnion_open {X : Type*} [TopologicalSpace X] (𝒰 : Set (Set X))
    (hOpen : ∀ U ∈ 𝒰, IsOpen U) (hMeagre : ∀ U ∈ 𝒰, IsMeagre U) :
    IsMeagre (⋃₀ 𝒰) := by
  -- Consider pairwise disjoint families `ℱ` of nonempty open sets, each contained in some `U ∈ 𝒰`.
  let P : Set (Set X) → Prop := fun ℱ ↦
    (∀ V ∈ ℱ, IsOpen V ∧ V.Nonempty ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ℱ.PairwiseDisjoint id
  have hchain : ∀ c : Set (Set (Set X)), IsChain (· ⊆ ·) c → (∀ ℱ ∈ c, P ℱ) →
      ∃ ub, P ub ∧ ∀ ℱ ∈ c, ℱ ⊆ ub := by
    intro c hc hP
    refine ⟨⋃₀ c, ⟨fun V ⟨ℱ, hℱc, hVℱ⟩ ↦ (hP ℱ hℱc).1 V hVℱ, ?_⟩,
      fun ℱ hℱc ↦ subset_sUnion_of_mem hℱc⟩
    rintro V₁ ⟨ℱ₁, h1, hV1⟩ V₂ ⟨ℱ₂, h2, hV2⟩ hne
    rcases hc.total h1 h2 with h12 | h21
    · exact (hP ℱ₂ h2).2 (h12 hV1) hV2 hne
    · exact (hP ℱ₁ h1).2 hV1 (h21 hV2) hne
  obtain ⟨ℱ, -, hℱmax⟩ := zorn_subset_nonempty {ℱ | P ℱ}
    (fun c hc hchain_c _ ↦ hchain c hchain_c hc) ∅
    ⟨fun _ h ↦ h.elim, pairwiseDisjoint_empty⟩
  have hℱP : P ℱ := hℱmax.prop
  let G : Set X := ⋃₀ ℱ
  have hG_open : IsOpen G := isOpen_sUnion fun V hV ↦ (hℱP.1 V hV).1
  -- `⋃₀ 𝒰 \ G` is nowhere dense: its interior is empty by maximality of `ℱ`.
  have hrem_nwd : IsNowhereDense (⋃₀ 𝒰 \ G) := by
    rw [IsNowhereDense, eq_empty_iff_forall_notMem]
    intro x hx
    set W : Set X := interior (closure (⋃₀ 𝒰 \ G))
    have hW_open : IsOpen W := isOpen_interior
    have hxW : x ∈ W := hx
    -- `W` meets `⋃₀ 𝒰 \ G`, so `W` meets some `U ∈ 𝒰`.
    have hW_meet : (W ∩ (⋃₀ 𝒰 \ G)).Nonempty := by
      have : x ∈ closure (⋃₀ 𝒰 \ G) := interior_subset hxW
      exact (mem_closure_iff.1 this) W hW_open hxW
    obtain ⟨y, hyW, ⟨U, hU𝒰, hyU⟩, hyG⟩ := hW_meet
    -- Also `W` is disjoint from `G` (since `G` is open and disjoint from `⋃₀ 𝒰 \ G`).
    have hWG : Disjoint W G := by
      refine Set.disjoint_left.2 fun z hzW hzG ↦ ?_
      have hz_cl : z ∈ closure (⋃₀ 𝒰 \ G) := interior_subset hzW
      obtain ⟨w, hwG, _, hw_notG⟩ := (mem_closure_iff.1 hz_cl) G hG_open hzG
      exact hw_notG hwG
    -- Then `V := W ∩ U` is nonempty, open, contained in `U`, and disjoint from every member of `ℱ`.
    let V : Set X := W ∩ U
    have hV_notMem : V ∉ ℱ := fun hVℱ ↦
      Set.disjoint_left.1 hWG hyW (mem_sUnion.2 ⟨V, hVℱ, hyW, hyU⟩)
    have hP_ins : P (insert V ℱ) := by
      refine ⟨fun A hA ↦ ?_, ?_⟩
      · rcases mem_insert_iff.1 hA with rfl | hAℱ
        · exact ⟨hW_open.inter (hOpen U hU𝒰), ⟨y, hyW, hyU⟩, U, hU𝒰, inter_subset_right⟩
        · exact hℱP.1 A hAℱ
      · refine hℱP.2.insert fun A hAℱ _ ↦ ?_
        exact (hWG.mono_left inter_subset_left).mono_right (subset_sUnion_of_mem hAℱ)
    have hEq := hℱmax.eq_of_subset hP_ins (subset_insert V ℱ)
    exact hV_notMem (hEq ▸ mem_insert V ℱ)
  -- For each `V ∈ ℱ`, pick a countable nowhere-dense cover `F V n` of `V`.
  have hcovV : ∀ V : ℱ, ∃ F : ℕ → Set X, (∀ n, IsNowhereDense (F n)) ∧ (V : Set X) ⊆ ⋃ n, F n :=
    fun V ↦ by
      obtain ⟨U, hU𝒰, hVU⟩ := (hℱP.1 V.val V.property).2.2
      obtain ⟨F, hFn, hUcov⟩ := isMeagre_iff_exists_countable_nowhereDense.1 (hMeagre U hU𝒰)
      exact ⟨F, hFn, hVU.trans hUcov⟩
  choose F hFn hVcov using hcovV
  -- For each `n`, `E n := ⋃ V : ℱ, (V.val ∩ F V n)` is nowhere dense.
  let E : ℕ → Set X := fun n ↦ ⋃ V : ℱ, (V.val ∩ F V n)
  have hE_nwd : ∀ n, IsNowhereDense (E n) := by
    intro n
    rw [IsNowhereDense, eq_empty_iff_forall_notMem]
    intro x hx
    set O : Set X := interior (closure (E n))
    have hO_open : IsOpen O := isOpen_interior
    obtain ⟨y, hyO, hyE⟩ := (mem_closure_iff.1 (interior_subset hx)) O hO_open hx
    obtain ⟨V, hyV, _⟩ := mem_iUnion.1 hyE
    have hOV_open : IsOpen (O ∩ V.val) := hO_open.inter (hℱP.1 V.val V.property).1
    have hOV_ne : (O ∩ V.val).Nonempty := ⟨y, hyO, hyV⟩
    -- Since `F V n` is nowhere dense, `(O ∩ V.val) \ closure (F V n)` is nonempty and open.
    have hnot_sub : ¬ (O ∩ V.val ⊆ closure (F V n)) := fun hsub ↦ by
      have hsub' : O ∩ V.val ⊆ interior (closure (F V n)) := interior_maximal hsub hOV_open
      rw [hFn V n] at hsub'
      exact hsub' ⟨hyO, hyV⟩
    obtain ⟨z, ⟨hzO, hzV⟩, hz_notcl⟩ := Set.not_subset.1 hnot_sub
    let O' : Set X := (O ∩ V.val) \ closure (F V n)
    have hO'_open : IsOpen O' := hOV_open.sdiff isClosed_closure
    have hzO' : z ∈ O' := ⟨⟨hzO, hzV⟩, hz_notcl⟩
    -- Yet `z ∈ O ⊆ closure (E n)`, so `O'` must meet `E n` at some `w ∈ W.val ∩ F W n`.
    obtain ⟨w, ⟨⟨_, hwV⟩, hw_notF⟩, hwE⟩ :=
      (mem_closure_iff.1 (interior_subset hzO)) O' hO'_open hzO'
    obtain ⟨W, hwW, hwFW⟩ := mem_iUnion.1 hwE
    have hVW : V = W := by
      by_contra hne
      have hne' : V.val ≠ W.val := fun h ↦ hne (Subtype.ext h)
      exact Set.disjoint_left.1 (hℱP.2 V.property W.property hne') hwV hwW
    subst hVW
    exact hw_notF (subset_closure hwFW)
  -- Finally, `⋃₀ 𝒰 ⊆ (⋃₀ 𝒰 \ G) ∪ ⋃ n, E n`, which is a countable union of nowhere-dense sets.
  rw [isMeagre_iff_exists_countable_nowhereDense]
  refine ⟨fun k ↦ match k with | 0 => ⋃₀ 𝒰 \ G | n + 1 => E n, ?_, ?_⟩
  · rintro (_ | n)
    · exact hrem_nwd
    · exact hE_nwd n
  · intro x hx
    by_cases hxG : x ∈ G
    · obtain ⟨V, hVℱ, hxV⟩ := mem_sUnion.1 hxG
      obtain ⟨n, hxn⟩ := mem_iUnion.1 (hVcov ⟨V, hVℱ⟩ hxV)
      exact mem_iUnion.2 ⟨n + 1, mem_iUnion.2 ⟨⟨V, hVℱ⟩, hxV, hxn⟩⟩
    · exact mem_iUnion.2 ⟨0, hx, hxG⟩

/-- Every homogeneous topological space of the second category (`¬ IsMeagre Set.univ`) is a
Baire space. -/
theorem homogeneous_not_isMeagre_univ_baireSpace {X : Type*} [TopologicalSpace X]
    [hHom : HomogeneousSpace X] (hSec : ¬ IsMeagre (univ : Set X)) : BaireSpace X := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  by_contra hnot_dense
  rw [dense_iff_inter_open] at hnot_dense
  push Not at hnot_dense
  obtain ⟨U, hU_open, hU_ne, hU_disj⟩ := hnot_dense
  have hU_meagre : IsMeagre U := by
    rw [isMeagre_iff_exists_countable_nowhereDense]
    refine ⟨fun n ↦ (f n)ᶜ, fun n ↦ ?_, fun x hxU ↦ ?_⟩
    · rw [IsNowhereDense, (hfo n).isClosed_compl.closure_eq, interior_compl, (hfd n).closure_eq,
        compl_univ]
    · by_contra hnot
      simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hnot
      have hmem : x ∈ U ∩ ⋂ n, f n := ⟨hxU, mem_iInter.2 hnot⟩
      rw [hU_disj] at hmem
      exact hmem
  -- By the Banach category theorem, the union `M` of all open meagre sets is meagre.
  let 𝒰 : Set (Set X) := {W : Set X | IsOpen W ∧ IsMeagre W}
  have hM_meagre : IsMeagre (⋃₀ 𝒰) :=
    isMeagre_sUnion_open 𝒰 (fun _ h ↦ h.1) (fun _ h ↦ h.2)
  -- By homogeneity, `⋃₀ 𝒰 = univ`.
  have hM_univ : ⋃₀ 𝒰 = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, hxU⟩ := hU_ne
    obtain ⟨h, hhx⟩ := hHom.out x y
    have hImg_open : IsOpen (h '' U) := h.isOpenMap U hU_open
    have hImg_meagre : IsMeagre (h '' U) := by
      rw [isMeagre_iff_exists_countable_nowhereDense] at hU_meagre ⊢
      obtain ⟨F, hFn, hUcov⟩ := hU_meagre
      refine ⟨fun n ↦ h '' F n, fun n ↦ ?_, ?_⟩
      · rw [IsNowhereDense, ← h.image_closure, ← h.image_interior, hFn n, image_empty]
      · rw [← image_iUnion]
        exact image_mono hUcov
    exact mem_sUnion.2 ⟨h '' U, ⟨hImg_open, hImg_meagre⟩, hhx ▸ mem_image_of_mem h hxU⟩
  rw [hM_univ] at hM_meagre
  exact hSec hM_meagre

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactGroupCcc
section _Consolidated_002

/-!
# Compact topological groups satisfy the countable chain condition

Every compact space admitting a compatible topological group structure has a finite Haar measure
that is strictly positive on every nonempty open set, and therefore satisfies the countable chain
condition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample

/-- Every compact space admitting a compatible topological group structure satisfies the countable
chain condition. -/
theorem compact_admitsGroup_implies_ccc {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [hG : AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hS hdisj
  rcases isEmpty_or_nonempty X with hEmpty | hNonempty
  · have hSe : S = ∅ := eq_empty_iff_forall_notMem.mpr fun s hs =>
      let ⟨x, _⟩ := (hS s hs).2; hEmpty.false x
    rw [hSe]
    exact countable_empty
  · obtain ⟨grp, htop⟩ := hG.out
    let : Group X := grp
    have : IsTopologicalGroup X := htop
    borelize X
    let K₀ : TopologicalSpace.PositiveCompacts X := ⟨⟨univ, isCompact_univ⟩, by simp⟩
    let μ : Measure X := Measure.haarMeasure K₀
    have hprob : IsProbabilityMeasure μ := ⟨Measure.haarMeasure_self (K₀ := K₀)⟩
    have hpos : ∀ s ∈ S, 0 < μ s := fun s hs => (hS s hs).1.measure_pos μ (hS s hs).2
    -- Decompose `S` into layers `S_n = {s ∈ S | (n + 1)⁻¹ ≤ μ s}`, each of which is finite.
    let layer (n : ℕ) : Set (Set X) := {s ∈ S | ((n + 1 : ℕ) : ENNReal)⁻¹ ≤ μ s}
    have hcov : S ⊆ ⋃ n : ℕ, layer n := by
      intro s hs
      have h0 : μ s ≠ 0 := (hpos s hs).ne'
      obtain ⟨n, hn⟩ := ENNReal.exists_inv_nat_lt h0
      exact mem_iUnion.mpr ⟨n, hs, le_of_lt (lt_of_le_of_lt
        (ENNReal.inv_le_inv.mpr (by exact_mod_cast Nat.le_succ n)) hn)⟩
    refine (countable_iUnion fun n => ?_).mono hcov
    refine Set.Finite.countable ?_
    by_contra hinf
    have hinf' : Infinite (layer n) := Set.infinite_coe_iff.mpr hinf
    let f := Infinite.natEmbedding (layer n)
    have hf_inj : Function.Injective f := f.injective
    let F : Finset ℕ := Finset.range (n + 2)
    have hdisjF : (F : Set ℕ).PairwiseDisjoint (fun k => (f k).val) := fun i _ j _ hij =>
      hdisj (f i).property.1 (f j).property.1 (fun h => hij (hf_inj (Subtype.ext h)))
    have hmeasF : ∀ k ∈ F, MeasurableSet (f k).val := fun k _ =>
      (hS (f k).val (f k).property.1).1.measurableSet
    have hsum : ∑ k ∈ F, μ (f k).val ≤ 1 := by
      rw [← measure_biUnion_finset hdisjF hmeasF]
      calc μ (⋃ k ∈ F, (f k).val) ≤ μ univ := measure_mono (subset_univ _)
        _ = 1 := hprob.measure_univ
    have hlow : ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹ ≤ ∑ k ∈ F, μ (f k).val := by
      calc ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹
          = ∑ _k ∈ F, ((n + 1 : ℕ) : ENNReal)⁻¹ := by simp only [Nat.cast_add, Nat.cast_ofNat,
              Nat.cast_one, Finset.sum_const, Finset.card_range, nsmul_eq_mul, F]
        _ ≤ ∑ k ∈ F, μ (f k).val := Finset.sum_le_sum fun k _ => (f k).property.2
    have hle : ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹ ≤ 1 := hlow.trans hsum
    have hne0 : ((n + 1 : ℕ) : ENNReal) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero n)
    have hnetop : ((n + 1 : ℕ) : ENNReal) ≠ ⊤ := ENNReal.natCast_ne_top (n + 1)
    have hmul : ((n + 2 : ℕ) : ENNReal) ≤ ((n + 1 : ℕ) : ENNReal) := by
      calc ((n + 2 : ℕ) : ENNReal)
          = ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹ * ((n + 1 : ℕ) : ENNReal) := by
            rw [mul_assoc, ENNReal.inv_mul_cancel hne0 hnetop, mul_one]
        _ ≤ 1 * ((n + 1 : ℕ) : ENNReal) := mul_le_mul_left hle _
        _ = ((n + 1 : ℕ) : ENNReal) := one_mul _
    have hnat : n + 2 ≤ n + 1 := Nat.cast_le.mp hmul
    omega

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompatibleGroupSeparation
section _Consolidated_003

/-!
# Complete regularity of spaces supporting a topological group structure

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- A compatible group structure supplies a compatible right uniformity. -/
theorem completelyRegularSpace_of_admitsGroup {X : Type*} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] : CompletelyRegularSpace X := by
  obtain ⟨g, h⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  let := IsTopologicalGroup.rightUniformSpace X
  exact UniformSpace.toCompletelyRegularSpace

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.HomogeneousNoetherian
section _Consolidated_004

/-!
# Homogeneous Noetherian spaces are extremally disconnected

Every homogeneous Noetherian topological space is extremally disconnected:

1. A Noetherian space has finitely many irreducible components, each closed.
2. Autohomeomorphisms permute the irreducible components.
3. If two distinct irreducible components met at a point `p`, homogeneity would place every point
   of the space in at least two distinct irreducible components; then any irreducible component `C`
   would be covered by the finitely many other closed irreducible components, forcing `C` to be
   contained in one of them, a contradiction.
4. Hence the finitely many irreducible components are pairwise disjoint, so each is clopen.
5. For any open set `U`, `closure U` is the union of those irreducible components meeting `U`,
   hence open.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

private theorem homeomorph_image_mem_irreducibleComponents {X : Type*} [TopologicalSpace X]
    (h : X ≃ₜ X) {C : Set X} (hC : C ∈ irreducibleComponents X) :
    h '' C ∈ irreducibleComponents X := by
  refine ⟨hC.1.image h h.continuous.continuousOn, fun D hD hsub ↦ ?_⟩
  have hpre : C ⊆ h.symm '' D := by
    intro x hx
    exact ⟨h x, hsub (mem_image_of_mem h hx), h.symm_apply_apply x⟩
  have hEq := hC.2 (hD.image h.symm h.symm.continuous.continuousOn) hpre
  intro y hyD
  have hyC : h.symm y ∈ C := hEq (mem_image_of_mem h.symm hyD)
  exact ⟨h.symm y, hyC, h.apply_symm_apply y⟩

/-- Every homogeneous Noetherian topological space is extremally disconnected. -/
theorem homogeneous_noetherian_extremallyDisconnected {X : Type*} [TopologicalSpace X]
    [hHom : HomogeneousSpace X] [NoetherianSpace X] : ExtremallyDisconnected X := by
  have hfin : (irreducibleComponents X).Finite := NoetherianSpace.finite_irreducibleComponents
  -- Step 1: distinct irreducible components are pairwise disjoint.
  have hdisj : ∀ C₁ ∈ irreducibleComponents X, ∀ C₂ ∈ irreducibleComponents X,
      C₁ ≠ C₂ → Disjoint C₁ C₂ := by
    intro C₁ hC₁ C₂ hC₂ hne
    by_contra hnot
    rw [Set.not_disjoint_iff] at hnot
    obtain ⟨p, hp1, hp2⟩ := hnot
    -- By homogeneity, every point of `C₁` lies in some other irreducible component `D ≠ C₁`.
    have hcov : C₁ ⊆ ⋃ D ∈ (irreducibleComponents X \ {C₁}), D := by
      intro x _
      obtain ⟨h, hhp⟩ := hHom.out p x
      have h1 : h '' C₁ ∈ irreducibleComponents X :=
        homeomorph_image_mem_irreducibleComponents h hC₁
      have h2 : h '' C₂ ∈ irreducibleComponents X :=
        homeomorph_image_mem_irreducibleComponents h hC₂
      have hne' : h '' C₁ ≠ h '' C₂ := fun heq ↦
        hne (h.injective.image_injective heq)
      have hx1 : x ∈ h '' C₁ := hhp ▸ mem_image_of_mem h hp1
      have hx2 : x ∈ h '' C₂ := hhp ▸ mem_image_of_mem h hp2
      by_cases hEq1 : h '' C₁ = C₁
      · exact mem_iUnion₂.2 ⟨h '' C₂, ⟨h2, fun hEq2 ↦ hne' (hEq1.trans hEq2.symm)⟩, hx2⟩
      · exact mem_iUnion₂.2 ⟨h '' C₁, ⟨h1, hEq1⟩, hx1⟩
    have hfin' : (irreducibleComponents X \ {C₁}).Finite := hfin.sdiff
    -- An irreducible set covered by finitely many closed sets is contained in one of them.
    have hsub_fin : ∀ (S : Finset (Set X)), (∀ K ∈ S, IsClosed K) →
        C₁ ⊆ ⋃ K ∈ S, K → ∃ K ∈ S, C₁ ⊆ K := by
      intro S
      induction S using Finset.induction_on with
      | empty =>
        intro _ hcov0
        obtain ⟨x, hx⟩ := hC₁.1.1
        have := hcov0 hx
        simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, mem_empty_iff_false] at this
      | @insert A T hAT ih =>
        intro hcl hcovA
        have hcov' : C₁ ⊆ A ∪ ⋃ K ∈ T, K := fun x hx ↦ by
          obtain ⟨K, hK, hxK⟩ := mem_iUnion₂.1 (hcovA hx)
          rcases Finset.mem_insert.1 hK with rfl | hKT
          · exact Or.inl hxK
          · exact Or.inr (mem_iUnion₂.2 ⟨K, hKT, hxK⟩)
        have hT_closed : IsClosed (⋃ K ∈ T, K) :=
          T.finite_toSet.isClosed_biUnion fun K hKT ↦ hcl K (Finset.mem_insert_of_mem hKT)
        have hsplit : C₁ ⊆ A ∨ C₁ ⊆ ⋃ K ∈ T, K := by
          by_contra h
          obtain ⟨hA, hT⟩ := not_or.1 h
          obtain ⟨x, hxC, hxA⟩ := Set.not_subset.1 hA
          obtain ⟨y, hyC, hyT⟩ := Set.not_subset.1 hT
          obtain ⟨z, hzC, hzA, hzT⟩ := hC₁.1.2 Aᶜ (⋃ K ∈ T, K)ᶜ
            (hcl A (Finset.mem_insert_self A T)).isOpen_compl hT_closed.isOpen_compl
            ⟨x, hxC, hxA⟩ ⟨y, hyC, hyT⟩
          rcases hcov' hzC with hA | hT
          · exact hzA hA
          · exact hzT hT
        rcases hsplit with hA | hT
        · exact ⟨A, Finset.mem_insert_self A T, hA⟩
        · obtain ⟨K, hKT, hCK⟩ := ih (fun K hKT ↦ hcl K (Finset.mem_insert_of_mem hKT)) hT
          exact ⟨K, Finset.mem_insert_of_mem hKT, hCK⟩
    obtain ⟨D, hDmem, hC1D⟩ := hsub_fin hfin'.toFinset
      (fun K hK ↦ isClosed_of_mem_irreducibleComponents K (hfin'.mem_toFinset.1 hK).1)
      (by simpa [hfin'.mem_toFinset] using hcov)
    obtain ⟨hD, hDne⟩ := hfin'.mem_toFinset.1 hDmem
    exact hDne (Subset.antisymm (hC₁.2 hD.1 hC1D) hC1D)
  -- Step 2: every irreducible component is open (complement of the finite union of the others).
  have hopen_comp : ∀ C ∈ irreducibleComponents X, IsOpen C := by
    intro C hC
    have hEq : C = (⋃ D ∈ (irreducibleComponents X \ {C}), D)ᶜ := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, exists_prop, not_exists, not_and]
      constructor
      · intro hxC D ⟨hD, hDne⟩ hxD
        have hne : C ≠ D := fun h ↦ hDne (by simp [h])
        exact Set.disjoint_left.1 (hdisj C hC D hD hne) hxC hxD
      · intro hnot
        have hmem : x ∈ irreducibleComponent x := mem_irreducibleComponent
        have hcomp : irreducibleComponent x ∈ irreducibleComponents X :=
          irreducibleComponent_mem_irreducibleComponents x
        by_contra hxC
        exact hnot (irreducibleComponent x) ⟨hcomp, fun hEq ↦ hxC (hEq ▸ hmem)⟩ hmem
    rw [hEq]
    exact ((hfin.sdiff).isClosed_biUnion fun D hD ↦
      isClosed_of_mem_irreducibleComponents D hD.1).isOpen_compl
  -- Step 3: for any open `U`, `closure U` is the union of all irreducible components meeting `U`.
  refine ⟨fun U hU ↦ ?_⟩
  let S : Set (Set X) := {C ∈ irreducibleComponents X | (C ∩ U).Nonempty}
  have hS_sub : S ⊆ irreducibleComponents X := fun _ h ↦ h.1
  have hcl_eq : closure U = ⋃ C ∈ S, C := by
    apply Subset.antisymm
    · refine closure_minimal (fun x hxU ↦ ?_) ?_
      · exact mem_iUnion₂.2 ⟨irreducibleComponent x,
          ⟨irreducibleComponent_mem_irreducibleComponents x, x, mem_irreducibleComponent, hxU⟩,
          mem_irreducibleComponent⟩
      · exact (hfin.subset hS_sub).isClosed_biUnion fun C hC ↦
          isClosed_of_mem_irreducibleComponents C hC.1
    · refine iUnion₂_subset fun C ⟨hC, y, hyC, hyU⟩ x hxC ↦ ?_
      rw [mem_closure_iff]
      intro V hV hxV
      obtain ⟨z, _, hzV, hzU⟩ := hC.1.2 V U hV hU ⟨x, hxC, hxV⟩ ⟨y, hyC, hyU⟩
      exact ⟨z, hzV, hzU⟩
  rw [hcl_eq]
  exact isOpen_biUnion fun C hC ↦ hopen_comp C hC.1

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.PolishSpacesUniformCDH
section _Consolidated_005

/-!
# Countable dense homogeneity by uniformly continuous extensions

A complete metric space is countable dense homogeneous if a homeomorphism and
its inverse can be perturbed uniformly by arbitrarily small amounts, keeping
finitely many matches fixed and sending one further point into any dense set.
The proof alternates between the two countable dense sets and takes uniform
limits of the successive homeomorphisms and their inverses.

The back-and-forth proof was written by Gemini (Google DeepMind's AI model, via
Antigravity) under the direction of Lucas Wiman (lucaswiman), and generalized
by Codex (OpenAI's AI model) under his direction.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolishSpaces

open Set Filter Topology Function

/-- The extension property for an autohomeomorphism with uniformly continuous
forward and inverse maps. -/
def UniformCDHExtensions (X : Type*) [MetricSpace X] : Prop :=
  ∀ (H : X ≃ₜ X), UniformContinuous H → UniformContinuous H.symm →
    ∀ (A : Finset X) {D : Set X}, Dense D →
      ∀ {a : X}, a ∉ A → ∀ {ε : ℝ}, 0 < ε →
        ∃ (H' : X ≃ₜ X) (b : X), UniformContinuous H' ∧ UniformContinuous H'.symm ∧
          b ∈ D ∧ H' a = b ∧ (∀ x ∈ A, H' x = H x) ∧
          (∀ x, dist (H' x) (H x) < ε) ∧ (∀ y, dist (H'.symm y) (H.symm y) < ε)

variable {X : Type*} [MetricSpace X]

/-- State carried through the uniformly continuous back-and-forth construction. -/
private structure UCDHState (X : Type*) [MetricSpace X] (D₁ D₂ : Set X) where
  H : X ≃ₜ X
  hH : UniformContinuous H
  hHinv : UniformContinuous H.symm
  A : Finset X
  B : Finset X
  hAD₁ : ∀ x ∈ A, x ∈ D₁
  hBD₂ : ∀ y ∈ B, y ∈ D₂
  hmap : ∀ x, x ∈ A ↔ H x ∈ B

private theorem ucdh_step_even {D₁ D₂ : Set X}
    (hExtend : UniformCDHExtensions X) (hD₂d : Dense D₂)
    (s : UCDHState X D₁ D₂) {a : X} (haD₁ : a ∈ D₁) (k : ℕ) :
    ∃ s' : UCDHState X D₁ D₂,
      a ∈ s'.A ∧
      (∀ x ∈ s.A, x ∈ s'.A ∧ s'.H x = s.H x) ∧
      (∀ y ∈ s.B, y ∈ s'.B ∧ s'.H.symm y = s.H.symm y) ∧
      (∀ x, dist (s'.H x) (s.H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist (s'.H.symm y) (s.H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
  classical
  by_cases hmem : a ∈ s.A
  · exact ⟨s, hmem, fun _ hx ↦ ⟨hx, rfl⟩, fun _ hy ↦ ⟨hy, rfl⟩,
      fun _ ↦ by simp, fun _ ↦ by simp⟩
  · obtain ⟨H', b, hH', hH'inv, hbD₂, hHa, hfix, hd1, hd2⟩ :=
      hExtend s.H s.hH s.hHinv s.A hD₂d hmem (by positivity : (0 : ℝ) < (1 / 2 : ℝ) ^ k)
    refine ⟨⟨H', hH', hH'inv, insert a s.A, insert b s.B,
      fun x hx ↦ (Finset.mem_insert.1 hx).elim (· ▸ haD₁) (s.hAD₁ x),
      fun y hy ↦ (Finset.mem_insert.1 hy).elim (· ▸ hbD₂) (s.hBD₂ y),
      fun x ↦ ?_⟩, Finset.mem_insert_self a s.A, ?_, ?_, fun x ↦ (hd1 x).le, fun y ↦ (hd2 y).le⟩
    · simp only [Finset.mem_insert]
      constructor
      · rintro (rfl | hxA)
        · exact Or.inl hHa
        · exact Or.inr (by rw [hfix x hxA]; exact (s.hmap x).1 hxA)
      · rintro (hHb | hHB)
        · exact Or.inl (H'.injective (hHb.trans hHa.symm))
        · right
          have hpre : s.H.symm (H' x) ∈ s.A :=
            (s.hmap _).2 (by simpa using hHB)
          have h3 := hfix (s.H.symm (H' x)) hpre
          simp only [Homeomorph.apply_symm_apply] at h3
          exact H'.injective h3.symm ▸ hpre
    · intro x hxA
      exact ⟨Finset.mem_insert_of_mem hxA, hfix x hxA⟩
    · intro y hyB
      refine ⟨Finset.mem_insert_of_mem hyB, ?_⟩
      have hxA : s.H.symm y ∈ s.A := (s.hmap _).2 (by simpa using hyB)
      have h1 := hfix (s.H.symm y) hxA
      simp only [Homeomorph.apply_symm_apply] at h1
      exact H'.injective (by simpa using h1.symm)

private theorem ucdh_step_odd {D₁ D₂ : Set X}
    (hExtend : UniformCDHExtensions X) (hD₁d : Dense D₁)
    (s : UCDHState X D₁ D₂) {b : X} (hbD₂ : b ∈ D₂) (k : ℕ) :
    ∃ s' : UCDHState X D₁ D₂,
      b ∈ s'.B ∧
      (∀ x ∈ s.A, x ∈ s'.A ∧ s'.H x = s.H x) ∧
      (∀ y ∈ s.B, y ∈ s'.B ∧ s'.H.symm y = s.H.symm y) ∧
      (∀ x, dist (s'.H x) (s.H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist (s'.H.symm y) (s.H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
  let sFlip : UCDHState X D₂ D₁ :=
    ⟨s.H.symm, s.hHinv, s.hH, s.B, s.A, s.hBD₂, s.hAD₁,
      fun y ↦ by
        have := (s.hmap (s.H.symm y)).symm
        simpa using this⟩
  obtain ⟨t, hbA, hfixA, hfixB, hd1, hd2⟩ := ucdh_step_even hExtend hD₁d sFlip hbD₂ k
  refine ⟨⟨t.H.symm, t.hHinv, t.hH, t.B, t.A, t.hBD₂, t.hAD₁,
    fun x ↦ by
      have := (t.hmap (t.H.symm x)).symm
      simpa using this⟩, hbA, hfixB, hfixA, hd2, hd1⟩

private theorem dist_le_two_mul_half_pow {f : ℕ → X → X}
    (hstep : ∀ n x, dist (f (n + 1) x) (f n x) ≤ (1 / 2 : ℝ) ^ n) :
    ∀ m d x, dist (f m x) (f (m + d) x) ≤ 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ d) := by
  intro m d
  induction d with
  | zero => intro x; simp only [add_zero, dist_self, one_div, inv_pow, pow_zero, sub_self,
      mul_zero, Std.le_refl]
  | succ d ih =>
    intro x
    have h1 := ih x
    have h2 : dist (f (m + d) x) (f (m + d + 1) x) ≤ (1 / 2 : ℝ) ^ (m + d) := by
      rw [dist_comm]; exact hstep (m + d) x
    calc dist (f m x) (f (m + (d + 1)) x)
        ≤ dist (f m x) (f (m + d) x) + dist (f (m + d) x) (f (m + d + 1) x) :=
          dist_triangle _ _ _
      _ ≤ 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ d) + (1 / 2 : ℝ) ^ (m + d) :=
          add_le_add h1 h2
      _ = 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ (d + 1)) := by
          rw [pow_add, pow_succ]; ring

private theorem exists_uniform_limit [CompleteSpace X] {f : ℕ → X → X}
    (hcont : ∀ n, Continuous (f n))
    (hstep : ∀ n x, dist (f (n + 1) x) (f n x) ≤ (1 / 2 : ℝ) ^ n) :
    ∃ g : X → X, Continuous g ∧
      (∀ x, Tendsto (fun n ↦ f n x) atTop (𝓝 (g x))) ∧
      (∀ m x, dist (f m x) (g x) ≤ 2 * (1 / 2 : ℝ) ^ m) := by
  have hbound : ∀ m n x, m ≤ n → dist (f m x) (f n x) ≤ 2 * (1 / 2 : ℝ) ^ m := by
    intro m n x hmn
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hmn
    have h := dist_le_two_mul_half_pow hstep m d x
    have hpos : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ d := by positivity
    have hmpos : (0 : ℝ) ≤ 2 * (1 / 2 : ℝ) ^ m := by positivity
    nlinarith
  have htend0 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
      (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
  have hcauchy : ∀ x, CauchySeq (fun n ↦ f n x) := fun x ↦ by
    rw [Metric.cauchySeq_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    refine ⟨N, fun m hm n hn ↦ ?_⟩
    have hNlt : 2 * (1 / 2 : ℝ) ^ N < ε / 2 := by
      have := hN N le_rfl
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    calc dist (f m x) (f n x) ≤ dist (f N x) (f m x) + dist (f N x) (f n x) := by
          rw [dist_comm (f N x) (f m x)]; exact dist_triangle _ _ _
      _ ≤ 2 * (1 / 2 : ℝ) ^ N + 2 * (1 / 2 : ℝ) ^ N :=
          add_le_add (hbound N m x hm) (hbound N n x hn)
      _ < ε / 2 + ε / 2 := add_lt_add hNlt hNlt
      _ = ε := add_halves ε
  choose g hg using fun x ↦ cauchySeq_tendsto_of_complete (hcauchy x)
  have hlim_bound : ∀ m x, dist (f m x) (g x) ≤ 2 * (1 / 2 : ℝ) ^ m := fun m x ↦
    le_of_tendsto (tendsto_const_nhds.dist (hg x))
      (eventually_atTop.2 ⟨m, fun n hn ↦ hbound m n x hn⟩)
  have hg_cont : Continuous g := by
    rw [Metric.continuous_iff]
    intro x ε hε
    obtain ⟨m, hm⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 3) (by linarith)
    have hmlt : 2 * (1 / 2 : ℝ) ^ m < ε / 3 := by
      have := hm m le_rfl
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    obtain ⟨δ, hδpos, hδ⟩ := (Metric.continuous_iff.1 (hcont m)) x (ε / 3) (by linarith)
    refine ⟨δ, hδpos, fun y hy ↦ ?_⟩
    have h1 : dist (g y) (f m y) ≤ 2 * (1 / 2 : ℝ) ^ m := by
      rw [dist_comm]; exact hlim_bound m y
    calc dist (g y) (g x) ≤ dist (g y) (f m y) + dist (f m y) (g x) := dist_triangle _ _ _
      _ ≤ dist (g y) (f m y) + (dist (f m y) (f m x) + dist (f m x) (g x)) :=
          add_le_add le_rfl (dist_triangle _ _ _)
      _ < ε := by linarith [hδ y hy, hlim_bound m x]
  exact ⟨g, hg_cont, hg, hlim_bound⟩

/-- Uniformly continuous extensions on finite matched sets give countable dense homogeneity
in a complete metric space. -/
theorem cdh_of_uniformExtensions [CompleteSpace X] [Nonempty X]
    (hExtend : UniformCDHExtensions X) : CountableDenseHomogeneousSpace X := by
  refine ⟨fun D₁ D₂ hD₁c hD₁d hD₂c hD₂d ↦ ?_⟩
  have hD₁ne : D₁.Nonempty := hD₁d.nonempty_iff.2 ‹Nonempty X›
  have hD₂ne : D₂.Nonempty := hD₂d.nonempty_iff.2 ‹Nonempty X›
  have _ : Countable D₁ := hD₁c.to_subtype
  have _ : Nonempty D₁ := hD₁ne.to_subtype
  have _ : Countable D₂ := hD₂c.to_subtype
  have _ : Nonempty D₂ := hD₂ne.to_subtype
  obtain ⟨e₁, he₁⟩ := exists_surjective_nat D₁
  obtain ⟨e₂, he₂⟩ := exists_surjective_nat D₂
  let init : UCDHState X D₁ D₂ :=
    ⟨Homeomorph.refl _, uniformContinuous_id, uniformContinuous_id, ∅, ∅,
      fun _ h ↦ (Finset.notMem_empty _ h).elim,
      fun _ h ↦ (Finset.notMem_empty _ h).elim, fun _ ↦ Iff.rfl⟩
  let step : ℕ → UCDHState X D₁ D₂ → UCDHState X D₁ D₂ := fun k s ↦
    if k % 2 = 0 then
      (ucdh_step_even hExtend hD₂d s (e₁ (k / 2)).property k).choose
    else
      (ucdh_step_odd hExtend hD₁d s (e₂ (k / 2)).property k).choose
  let S : ℕ → UCDHState X D₁ D₂ := Nat.rec init step
  have hstep_props : ∀ k,
      (∀ x ∈ (S k).A, x ∈ (S (k + 1)).A ∧ (S (k + 1)).H x = (S k).H x) ∧
      (∀ y ∈ (S k).B, y ∈ (S (k + 1)).B ∧ (S (k + 1)).H.symm y = (S k).H.symm y) ∧
      (∀ x, dist ((S (k + 1)).H x) ((S k).H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist ((S (k + 1)).H.symm y) ((S k).H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
    intro k
    by_cases hk : k % 2 = 0
    · have hspec := (ucdh_step_even hExtend hD₂d (S k) (e₁ (k / 2)).property k).choose_spec
      simpa only [S, step, hk, ↓reduceIte] using hspec.2
    · have hspec := (ucdh_step_odd hExtend hD₁d (S k) (e₂ (k / 2)).property k).choose_spec
      simpa only [S, step, hk, ↓reduceIte] using hspec.2
  have hA_mono : ∀ {m n x}, m ≤ n → x ∈ (S m).A → x ∈ (S n).A ∧ (S n).H x = (S m).H x := by
    intro m n x hmn hx
    induction n, hmn using Nat.le_induction with
    | base => exact ⟨hx, rfl⟩
    | succ k _ ih =>
      obtain ⟨hxk, hHk⟩ := ih
      obtain ⟨hxk1, hHk1⟩ := (hstep_props k).1 x hxk
      exact ⟨hxk1, hHk1.trans hHk⟩
  have hB_mono : ∀ {m n y}, m ≤ n → y ∈ (S m).B →
      y ∈ (S n).B ∧ (S n).H.symm y = (S m).H.symm y := by
    intro m n y hmn hy
    induction n, hmn using Nat.le_induction with
    | base => exact ⟨hy, rfl⟩
    | succ k _ ih =>
      obtain ⟨hyk, hHk⟩ := ih
      obtain ⟨hyk1, hHk1⟩ := (hstep_props k).2.1 y hyk
      exact ⟨hyk1, hHk1.trans hHk⟩
  obtain ⟨f, hf_cont, hf_lim, hf_bd⟩ := exists_uniform_limit
    (fun k ↦ (S k).H.continuous) (fun k x ↦ (hstep_props k).2.2.1 x)
  obtain ⟨g, hg_cont, hg_lim, hg_bd⟩ := exists_uniform_limit
    (fun k ↦ (S k).H.symm.continuous) (fun k y ↦ (hstep_props k).2.2.2 y)
  have hgf : LeftInverse g f := fun x ↦ by
    apply eq_of_forall_dist_le
    intro ε hε
    have htend0 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
        (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
    obtain ⟨M₁, hM₁⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    obtain ⟨M₂, hM₂⟩ := (Metric.tendsto_atTop.1 (hg_cont.continuousAt.tendsto.comp (hf_lim x)))
      (ε / 2) (half_pos hε)
    let m := max M₁ M₂
    have h1 : dist (g (f x)) (g ((S m).H x)) < ε / 2 := by
      rw [dist_comm]
      exact hM₂ m (le_max_right _ _)
    have h2 : dist (g ((S m).H x)) x ≤ 2 * (1 / 2 : ℝ) ^ m := by
      have := hg_bd m ((S m).H x)
      simpa only [dist_comm, one_div, inv_pow, ge_iff_le, Homeomorph.symm_apply_apply] using this
    have h3 : 2 * (1 / 2 : ℝ) ^ m < ε / 2 := by
      have := hM₁ m (le_max_left _ _)
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    calc dist (g (f x)) x ≤ dist (g (f x)) (g ((S m).H x)) + dist (g ((S m).H x)) x :=
          dist_triangle _ _ _
      _ ≤ ε / 2 + ε / 2 := add_le_add h1.le (h2.trans h3.le)
      _ = ε := add_halves ε
  have hfg : RightInverse g f := fun y ↦ by
    apply eq_of_forall_dist_le
    intro ε hε
    have htend0 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
        (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
    obtain ⟨M₁, hM₁⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    obtain ⟨M₂, hM₂⟩ := (Metric.tendsto_atTop.1 (hf_cont.continuousAt.tendsto.comp (hg_lim y)))
      (ε / 2) (half_pos hε)
    let m := max M₁ M₂
    have h1 : dist (f (g y)) (f ((S m).H.symm y)) < ε / 2 := by
      rw [dist_comm]
      exact hM₂ m (le_max_right _ _)
    have h2 : dist (f ((S m).H.symm y)) y ≤ 2 * (1 / 2 : ℝ) ^ m := by
      have := hf_bd m ((S m).H.symm y)
      simpa only [dist_comm, one_div, inv_pow, ge_iff_le, Homeomorph.apply_symm_apply] using this
    have h3 : 2 * (1 / 2 : ℝ) ^ m < ε / 2 := by
      have := hM₁ m (le_max_left _ _)
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    calc dist (f (g y)) y ≤ dist (f (g y)) (f ((S m).H.symm y)) + dist (f ((S m).H.symm y)) y :=
          dist_triangle _ _ _
      _ ≤ ε / 2 + ε / 2 := add_le_add h1.le (h2.trans h3.le)
      _ = ε := add_halves ε
  let H : X ≃ₜ X :=
    { toFun := f, invFun := g, left_inv := hgf, right_inv := hfg,
      continuous_toFun := hf_cont, continuous_invFun := hg_cont }
  refine ⟨H, ?_⟩
  ext y
  simp only [mem_image]
  constructor
  · rintro ⟨x, hxD₁, rfl⟩
    obtain ⟨j, hj⟩ := he₁ ⟨x, hxD₁⟩
    have hmem : x ∈ (S (2 * j + 1)).A := by
      have hspec := (ucdh_step_even hExtend hD₂d (S (2 * j)) (e₁ j).property (2 * j)).choose_spec.1
      have hmod : (2 * j) % 2 = 0 := by omega
      have hdiv : (2 * j) / 2 = j := by omega
      have hval : (e₁ j).val = x := congrArg Subtype.val hj
      rw [← hval]
      simpa [S, step, hmod, hdiv] using hspec
    have hconst : ∀ n ≥ 2 * j + 1, (S n).H x = (S (2 * j + 1)).H x :=
      fun n hn ↦ (hA_mono hn hmem).2
    have hfx : f x = (S (2 * j + 1)).H x :=
      tendsto_nhds_unique (hf_lim x) (tendsto_atTop_of_eventually_const hconst)
    change f x ∈ D₂
    rw [hfx]
    exact (S (2 * j + 1)).hBD₂ _ (((S (2 * j + 1)).hmap x).1 hmem)
  · intro hyD₂
    obtain ⟨j, hj⟩ := he₂ ⟨y, hyD₂⟩
    have hmem : y ∈ (S (2 * j + 2)).B := by
      have hspec :=
        (ucdh_step_odd hExtend hD₁d (S (2 * j + 1)) (e₂ j).property (2 * j + 1)).choose_spec.1
      have hmod : (2 * j + 1) % 2 ≠ 0 := by omega
      have hdiv : (2 * j + 1) / 2 = j := by omega
      have hval : (e₂ j).val = y := congrArg Subtype.val hj
      rw [← hval]
      simpa [S, step, hmod, hdiv] using hspec
    have hconst : ∀ n ≥ 2 * j + 2, (S n).H.symm y = (S (2 * j + 2)).H.symm y :=
      fun n hn ↦ (hB_mono hn hmem).2
    have hgy : g y = (S (2 * j + 2)).H.symm y :=
      tendsto_nhds_unique (hg_lim y) (tendsto_atTop_of_eventually_const hconst)
    refine ⟨g y, ?_, hfg y⟩
    rw [hgy]
    exact (S (2 * j + 2)).hAD₁ _
      (((S (2 * j + 2)).hmap _).2 (by simpa using hmem))

end TopologyByExample.PolishSpaces

end
end _Consolidated_005
