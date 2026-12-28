/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.JournalFollowUps
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.GenericCube
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.SparseTwin088

/-!
# Countable tightness in a group and its square under CH

Use the construction of `GenericCube` with two generators at each countable ordinal.
As in `HfdGroup`, the generators have no common zero beyond this ordinal. On the
initial segment let them agree, realising every prescription on a countable initial
segment. The pairs have zero in their closure, whereas no countable set of them does.

The same subgroup and a translate enlarged by a subset of the subgroup
give normal countably compact spaces whose product is not countably compact.

The construction of the subgroup is adapted from Webster's `HfdGroup`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TailPairs

open FinallyDense GenericCube

private theorem not_tight (G : AddSubgroup Cube)
    (hp : ∀ β : OmegaOne, ∃ x y : G, (∀ ν ≤ β, x.val ν = 0 ∧ y.val ν = 0) ∧
      ∃ ξ : OmegaOne, ∀ ν > ξ, x.val ν = 1 ∨ y.val ν = 1) :
    ¬ CountablyTightSpace (G × G) := by
  let A := {p : G × G | ∃ ξ : OmegaOne, ∀ ν > ξ, p.1.val ν = 1 ∨ p.2.val ν = 1}
  have hA : (0 : G × G) ∈ closure A := by
    refine mem_closure_iff.mpr fun U hU hu ↦ ?_
    obtain ⟨V, hv, W, hw, hsub⟩ := mem_nhds_prod_iff.mp (hU.mem_nhds hu)
    obtain ⟨V', hv', hV⟩ := (mem_nhds_subtype _ _ _).mp hv
    obtain ⟨W', hw', hW⟩ := (mem_nhds_subtype _ _ _).mp hw
    obtain ⟨a, ha⟩ := exists_cyl hv'
    obtain ⟨b, hb⟩ := exists_cyl hw'
    obtain ⟨β, hβ⟩ := (a.finite_toSet.union b.finite_toSet).bddAbove
    obtain ⟨x, y, hxy, htail⟩ := hp β
    exact ⟨(x, y), hsub ⟨hV (ha fun ν hν ↦ (hxy ν (hβ (Or.inl hν))).1),
      hW (hb fun ν hν ↦ (hxy ν (hβ (Or.inr hν))).2)⟩, htail⟩
  intro ht
  obtain ⟨B, hB, hbc, h0⟩ := ht.out A 0 hA
  have : Countable B := hbc.to_subtype
  choose bound hbound using fun p : B ↦ hB p.property
  obtain ⟨ξ, hξ⟩ := OmegaOne.bddAbove_of_countable (countable_range bound)
  obtain ⟨ν, hν⟩ := exists_gt ξ
  have he : Continuous (fun x : G ↦ x.val ν) :=
    (continuous_apply ν).comp continuous_subtypeVal
  have ho : IsOpen {p : G × G | p.1.val ν = 0 ∧ p.2.val ν = 0} :=
    ((isOpen_discrete ({0} : Set (ZMod 2))).preimage
      (he.comp (continuous_fst (Y := G)))).inter
    ((isOpen_discrete ({0} : Set (ZMod 2))).preimage
      (he.comp (continuous_snd (X := G))))
  obtain ⟨p, ⟨hp₁, hp₂⟩, hpB⟩ := mem_closure_iff.mp h0 _ ho ⟨rfl, rfl⟩
  rcases hbound ⟨p, hpB⟩ ν ((hξ (mem_range_self _)).trans_lt hν) with h | h
  · exact zero_ne_one (hp₁.symm.trans h)
  exact zero_ne_one (hp₂.symm.trans h)

private theorem exists_subgroup (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ G : AddSubgroup Cube, HFD (G : Set Cube) ∧
      (∀ β : OmegaOne, ∀ u : Cube, ∃ x ∈ G, ∀ ν < β, x ν = u ν) ∧
      ¬ CountablyTightSpace (G × G) := by
  have ha : Ample {v : Bool → ZMod 2 | v false = 1 ∨ v true = 1} := by
    refine ⟨⟨1, Or.inl rfl⟩, ?_⟩
    simp only [mem_ofPred_eq]
    decide
  obtain ⟨y, hy⟩ := exists_book hCH
  obtain ⟨x, hinit, htail, hgen⟩ := exists_generic hCH ha.splits (fun ξ ν _ ↦ y ξ ν)
  let G := (totalHom x).range
  let r (ξ : OmegaOne) (i : Bool) : G :=
    ⟨_, Finsupp.single ξ (Pi.single i 1), rfl⟩
  have hr (ξ : OmegaOne) (i : Bool) (ν : OmegaOne) : (r ξ i).val ν = x ξ ν i :=
    total_single x ξ i ν
  have hfd : HFD (G : Set Cube) := hfd_range fun w hw ↦ hgen 1 w ⟨rfl, hw⟩
  refine ⟨G, hfd, ?_, not_tight G ?_⟩
  · intro β u
    obtain ⟨ξ, hβ, he⟩ := hy β u
    refine ⟨(r ξ true).val, (r ξ true).property, fun ν hν ↦ ?_⟩
    rw [hr, hinit ξ ν (hν.le.trans hβ), he ν hν]
  intro β
  obtain ⟨δ, hδ⟩ := exists_gt β
  obtain ⟨ξ, hξ, he⟩ := hy δ 0
  refine ⟨r ξ false, r ξ true, fun ν hν ↦ ?_, ξ, fun ν hν ↦ ?_⟩
  · have h := hν.trans_lt hδ
    rw [hr, hr, hinit ξ ν (h.le.trans hξ), he ν h]
    exact ⟨rfl, rfl⟩
  rw [hr, hr]
  exact htail ξ ν hν

private theorem exists_group (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ CountablyCompactSpace G ∧
        CountablyTightSpace G ∧ ¬ CountablyTightSpace (G × G) := by
  obtain ⟨G, hfd, hp, hn⟩ := exists_subgroup hCH
  have : HereditarilySeparableSpace G := hfd.hereditarilySeparable
  exact ⟨Multiplicative G, inferInstance, inferInstance, inferInstance, inferInstance,
    hfd.countablyCompact hp, CompactHausdorff.hereditarilySeparable_countablyTight (X := G), hn⟩

open ArhangelskiiTkachenkoGroups2

/-- TBE-OP-0869. The two groups can be taken equal and countably compact under CH. -/
public theorem pseudocompact (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TwoPseudocompactCountablyTightGroupsUncountableTightnessProduct := by
  obtain ⟨G, _, _, hg, h₂, _, ht, hn⟩ := exists_group hCH
  exact ⟨G, G, inferInstance, inferInstance, inferInstance, inferInstance,
    hg, h₂, inferInstance, ht, hg, h₂, inferInstance, ht, hn⟩

/-- TBE-OP-11239. Under CH a countably tight countably compact group can have a square
of uncountable tightness. -/
public theorem square (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ JournalFollowUps.CountablyCompactCountablyTightGroupSquare := by
  obtain ⟨G, _, _, hg, h₂, hcc, _, hn⟩ := exists_group hCH
  intro h
  have ht : topTightness G ≤ ℵ₀ :=
    csInf_le (OrderBot.bddBelow _) Sapirovskii.isTightnessLE_aleph0
  have hs := h G hg h₂ hcc ht
  refine hn ⟨fun A x hx ↦ ?_⟩
  obtain ⟨B, hB, hc, hBx⟩ := Sapirovskii.isTightnessLE_topTightness A x hx
  exact ⟨B, hB, le_aleph0_iff_set_countable.mp (hc.trans hs), hBx⟩

private theorem hfd_shift {G D : Set Cube} (hG : HFD G) (hD : D ⊆ G) (t : Cube) :
    HFD (D ∪ {x | x - t ∈ G}) := by
  intro S hs hi
  by_cases h : (S ∩ D).Infinite
  · obtain ⟨β, hβ⟩ := hG (S ∩ D) (inter_subset_right.trans hD) h
    refine ⟨β, fun b hb e ↦ ?_⟩
    have hs' : (S ∩ D) ∩ cyl b e ⊆ S ∩ cyl b e := fun _ hx ↦ ⟨hx.1.1, hx.2⟩
    exact (hβ b hb e).mono hs'
  have hi' : (S \ D).Infinite := by
    refine (hi.sdiff (not_infinite.mp h)).mono ?_
    exact fun _ hx ↦ ⟨hx.1, fun hd ↦ hx.2 ⟨hx.1, hd⟩⟩
  have hx : (fun x ↦ x - t) '' (S \ D) ⊆ G := by
    rintro _ ⟨x, hx, rfl⟩
    exact (hs hx.1).resolve_left hx.2
  obtain ⟨β, hβ⟩ := hG _ hx (hi'.image sub_left_injective.injOn)
  refine ⟨β, fun b hb e ↦ ((hβ b hb (e - t)).image (add_left_injective t).injOn).mono ?_⟩
  rintro _ ⟨_, ⟨⟨x, hx, rfl⟩, he⟩, rfl⟩
  dsimp only
  rw [sub_add_cancel]
  refine ⟨hx.1, fun ν hν ↦ ?_⟩
  exact sub_left_injective (show x ν - t ν = e ν - t ν from he ν hν)

/-- TBE-OP-0970. Under CH two completely normal countably compact Hausdorff spaces
can have a product that is not countably compact. -/
public theorem normal_product (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings2.RudinB15TwoNormalCountablyCompactNonCCProductZfc := by
  obtain ⟨G, hfd, hp, _⟩ := exists_subgroup hCH
  obtain ⟨t, ht⟩ : ∃ t : Cube, t ∉ G := by
    by_contra! h
    refine hfd.not_compact hp (isCompact_iff_compactSpace.mp ?_)
    rw [eq_univ_of_forall h]
    exact isCompact_univ
  let e := Infinite.natEmbedding OmegaOne
  let D : Set Cube := {x | x ∈ G ∧ ∃ n, x (e n) ≠ 0}
  have hD : ¬ IsCountablyCompact D := by
    intro hc
    let U (n : ℕ) := {x : Cube | x (e n) ≠ 0}
    have ho (n : ℕ) : IsOpen (U n) :=
      isClosed_singleton.isOpen_compl.preimage (continuous_apply _)
    obtain ⟨F, hf⟩ := hc.elim_finite_subcover ho (fun _ hx ↦ mem_iUnion.mpr hx.2)
    obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset F
    obtain ⟨β, _, hβ⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ e
    obtain ⟨x, hx, he⟩ := hp β (Pi.single (e n) 1)
    have hn' : x (e n) ≠ 0 := by rw [he _ (hβ n), Pi.single_eq_same]; exact one_ne_zero
    obtain ⟨m, hm, hm'⟩ := mem_iUnion₂.mp (hf (show x ∈ D from ⟨hx, n, hn'⟩))
    exact hm' ((he _ (hβ m)).trans (Pi.single_eq_of_ne
      (e.injective.ne (show m ≠ n from fun h ↦ hn (h ▸ hm))) _))
  let Y : Set Cube := D ∪ {x | x - t ∈ G}
  have hy : HFD Y := hfd_shift (D := D) hfd (fun _ hx ↦ hx.1) t
  have hc : CountablyCompactSpace Y := by
    refine hy.countablyCompact fun β u ↦ ?_
    obtain ⟨x, hx, he⟩ := hp β (u - t)
    exact ⟨x + t, Or.inr (show x + t - t ∈ G by rwa [add_sub_cancel_right]),
      fun ν hν ↦ by rw [Pi.add_apply, he ν hν, Pi.sub_apply, sub_add_cancel]⟩
  have : CompletelyNormalSpace G := hfd.completelyNormal
  have : CompletelyNormalSpace Y := hy.completelyNormal
  refine ⟨G, Y, inferInstance, inferInstance, inferInstance, inferInstance,
    hfd.countablyCompact hp, inferInstance, inferInstance, hc, fun h ↦ hD ?_⟩
  let f (p : G × Y) := p.1.val
  let g (p : G × Y) := p.2.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_fst
  have hg : Continuous g := continuous_subtypeVal.comp continuous_snd
  have hd : f '' {p | f p = g p} = D := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩
      have hm : f p ∈ Y := (show f p = g p from hp).symm ▸ p.2.property
      exact hm.resolve_right fun he ↦ ht (by
        have := G.sub_mem (show f p ∈ G from p.1.property) (show f p - t ∈ G from he)
        rwa [sub_sub_cancel] at this)
    intro hx
    exact ⟨(⟨x, hx.1⟩, ⟨x, Or.inl hx⟩), rfl, rfl⟩
  rw [← hd]
  exact (isClosed_eq hf hg).isCountablyCompact.image hf

end TopologyByExample.OpenProblems.Resolved.TailPairs
