/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Conj5PerfectCoreMap
public import Mathlib.Data.Set.Card

/-!
# Disjoint countable and perfect dispersion cores after two punctures

After deleting at most two points, every hypothetical nontrivial Polish
biconnected space without a dispersion point has a dense countable dispersion
set disjoint from a closed nowhere dense perfect totally disconnected
dispersion set. Every nontrivial connected subset meets the perfect set
uncountably.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.Conj5Restoration

namespace TopologyByExample.Conj5PerfectCore

/-- The countable and perfect cores, with the uncountable connected-trace property. -/
@[expose] def HasPerfectCoreData (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ D P : Set X, D.Countable ∧ Dense D ∧ IsTotallyDisconnected Dᶜ ∧
    Disjoint D P ∧ Perfect P ∧ IsClosed P ∧ IsNowhereDense P ∧
    IsTotallyDisconnected P ∧ IsTotallyDisconnected Pᶜ ∧
    (∀ C : Set X, IsPreconnected C → C.Nontrivial → (C ∩ D).Infinite) ∧
    ∀ C : Set X, IsPreconnected C → C.Nontrivial → ¬(C ∩ P).Countable

variable {X : Type*} [TopologicalSpace X]

/-- The perfect-core reduction for a hypothetical Polish counterexample, with the
number of punctures bounded by two. -/
theorem exists_perfect_core_after_two_punctures [PolishSpace X] [BiconnectedSpace X]
    [Nontrivial X] (hnd : ¬HasDispersionPoint X) :
    ∃ F : Set X, F.Finite ∧ F.ncard ≤ 2 ∧ PolishSpace ↥Fᶜ ∧ Nontrivial ↥Fᶜ ∧
      BiconnectedSpace ↥Fᶜ ∧ ¬HasDispersionPoint ↥Fᶜ ∧ HasPerfectCoreData ↥Fᶜ := by
  classical
  obtain ⟨D₀, hD₀, hD₀t⟩ := exists_countable_dispersion_set_of_polishSpace_biconnected (X := X)
  obtain ⟨E, hEc, hEd⟩ := exists_countable_dense X
  let D := D₀ ∪ E
  have hDc : D.Countable := hD₀.union hEc
  have hDd : Dense D := hEd.mono subset_union_right
  have hDt : IsTotallyDisconnected Dᶜ := totallyDisconnected_mono hD₀t
    (fun _ hx hd ↦ hx (Or.inl hd))
  obtain ⟨F₀, hF₀, htrace⟩ := exists_one_puncture_infinite_traces hDt
  have hX : Good (univ : Set X) := by
    refine ⟨IsGδ.univ, isPreconnected_univ, ?_⟩
    rintro ⟨H, hH, ht⟩
    exact not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
      hnd hH (by simpa only [← compl_eq_univ_sdiff] using ht)
  have hY₀ : Good F₀ᶜ := by
    simpa only [← compl_eq_univ_sdiff] using hX.diff_finite hF₀.finite
  obtain ⟨K, hKc, hKt, hKD, hKtrace⟩ :=
    exists_closed_transversal_uncountable_traces hY₀.2.1 hY₀.nontrivial hDc htrace
  let F := F₀ ∪ (K ∩ D)
  have hF : F.Finite := hF₀.finite.union hKD.finite
  have hFn : F.ncard ≤ 2 := by
    have h0 : F₀.ncard ≤ 1 := (ncard_le_one hF₀.finite).mpr fun _ hx _ hy ↦ hF₀ hx hy
    have h1 : (K ∩ D).ncard ≤ 1 := (ncard_le_one hKD.finite).mpr fun _ hx _ hy ↦ hKD hx hy
    exact (ncard_union_le _ _).trans (by omega)
  have hY : Good Fᶜ := by simpa only [← compl_eq_univ_sdiff] using hX.diff_finite hF
  let : PolishSpace ↥Fᶜ := hY.1.polishSpace
  let : Nontrivial ↥Fᶜ := hY.nontrivial.coe_sort
  let : BiconnectedSpace ↥Fᶜ := biconnectedSpace_of_isPreconnected hY.2.1
  refine ⟨F, hF, hFn, inferInstance, inferInstance, inferInstance,
    hY.not_hasDispersionPoint, ?_⟩
  let D' : Set ↥Fᶜ := Subtype.val ⁻¹' D
  let K' : Set ↥Fᶜ := Subtype.val ⁻¹' K
  have hD'c : D'.Countable := hDc.preimage Subtype.val_injective
  have hD'd : Dense D' := hDd.preimage hF.isClosed.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap
  have hD't : IsTotallyDisconnected D'ᶜ := by
    apply IsEmbedding.subtypeVal.isTotallyDisconnected_image.mp
    apply totallyDisconnected_mono hDt
    rintro x ⟨y, hy, rfl⟩
    exact hy
  have hK'c : IsClosed K' := hKc.preimage continuous_subtypeVal
  have hK't : IsTotallyDisconnected K' := by
    apply IsEmbedding.subtypeVal.isTotallyDisconnected_image.mp
    apply totallyDisconnected_mono hKt
    rintro x ⟨y, hy, rfl⟩
    exact ⟨fun hf ↦ y.property (Or.inl hf), hy⟩
  have hK'D' : Disjoint K' D' := disjoint_left.mpr fun z hzK hzD ↦
    z.property (Or.inr ⟨hzK, hzD⟩)
  have hD'trace (C : Set ↥Fᶜ) (hCc : IsPreconnected C) (hCn : C.Nontrivial) :
      (C ∩ D').Infinite := by
    intro hfin
    have hCY : Subtype.val '' C ⊆ F₀ᶜ := by
      rintro x ⟨y, _, rfl⟩ hf
      exact y.property (Or.inl hf)
    apply htrace (Subtype.val '' C) hCY
      (hCc.image _ continuous_subtypeVal.continuousOn) (hCn.image Subtype.val_injective)
    apply (hfin.image Subtype.val).subset
    rintro x ⟨⟨y, hy, rfl⟩, hyD⟩
    exact ⟨y, ⟨hy, hyD⟩, rfl⟩
  have hK'trace (C : Set ↥Fᶜ) (hCc : IsPreconnected C) (hCn : C.Nontrivial) :
      ¬(C ∩ K').Countable := by
    intro hcount
    have hCY : Subtype.val '' C ⊆ F₀ᶜ := by
      rintro x ⟨y, _, rfl⟩ hf
      exact y.property (Or.inl hf)
    apply hKtrace (Subtype.val '' C) hCY
      (hCc.image _ continuous_subtypeVal.continuousOn) (hCn.image Subtype.val_injective)
    apply (hcount.image Subtype.val).mono
    rintro x ⟨⟨y, hy, rfl⟩, hyK⟩
    exact ⟨y, ⟨hy, hyK⟩, rfl⟩
  obtain ⟨P, hP, hPc, hPn, hPt, hPdisp, hPD, hPtrace⟩ :=
    exists_perfect_dispersion_kernel hD'd hK'c hK't hK'D' hK'trace
  exact ⟨D', P, hD'c, hD'd, hD't, hPD.symm, hP, hPc, hPn, hPt, hPdisp, hD'trace, hPtrace⟩

/-- The complement of the perfect core is open, dense, totally disconnected, and Polish,
and contains the dense countable dispersion set. -/
theorem perfect_core_complement_profile [PolishSpace X] {D P : Set X}
    (hPc : IsClosed P) (hPn : IsNowhereDense P) (hPt : IsTotallyDisconnected Pᶜ)
    (hDP : Disjoint D P) :
    IsOpen Pᶜ ∧ Dense Pᶜ ∧ PolishSpace ↥Pᶜ ∧ IsTotallyDisconnected Pᶜ ∧ D ⊆ Pᶜ := by
  refine ⟨hPc.isOpen_compl, ?_, hPc.isOpen_compl.isGδ.polishSpace, hPt, disjoint_left.mp hDP⟩
  rw [← interior_eq_empty_iff_dense_compl]
  change interior (closure P) = ∅ at hPn
  simpa only [hPc.closure_eq] using hPn

end TopologyByExample.Conj5PerfectCore
