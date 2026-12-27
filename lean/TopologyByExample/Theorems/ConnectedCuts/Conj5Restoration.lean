/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5RestorationSplitting

/-!
# Two countable cores or an exact free restoration ultrafilter

A hypothetical nontrivial Polish biconnected space without a dispersion point
has one of two forms. A connected Polish dispersion-free subspace has two
disjoint countable dispersion sets, or deleting at most one point gives an
exact free-ultrafilter description of all restorations of a countable core.
The second form controls arbitrary connected subsets, not just Polish ones.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Restoration

variable {X : Type*} [TopologicalSpace X]

/-- The exact free-ultrafilter normal form on a countable dispersion set. -/
@[expose] def NormalForm (Y D : Set X) (U : Ultrafilter D) : Prop :=
  D.Countable ∧ D ⊆ Y ∧ (U : Filter D) ≤ Filter.cofinite ∧
    (∀ A : Set D, A ∈ U ↔ ¬Small (restore Y D A)) ∧
    ∀ A : Set D, IsTotallyDisconnected (restore Y D A) ↔ A ∉ U

omit [TopologicalSpace X] in
/-- Every member of a free ultrafilter is infinite. -/
theorem infinite_of_mem_free {D : Set X} {U : Ultrafilter D}
    (hfree : (U : Filter D) ≤ Filter.cofinite) {A : Set D} (hA : A ∈ U) : A.Infinite := by
  intro hf
  exact (Ultrafilter.compl_mem_iff_notMem.mp (hfree hf.compl_mem_cofinite)) hA

/-- A large restoration contains a nontrivial connected Polish dispersion-free subspace. -/
theorem NormalForm.large_component [PolishSpace X] [BiconnectedSpace X]
    {Y D : Set X} {U : Ultrafilter D} (hN : NormalForm Y D U) (hY : IsGδ Y)
    {A : Set D} (hA : A ∈ U) : ∃ C : Set X, C ⊆ restore Y D A ∧ Good C :=
  exists_good_component (isGδ_restore hY hN.1 hN.2.1 A) ((hN.2.2.2.1 A).mp hA)

/-- A large restoration has a nontrivial connected Polish component without a dispersion point. -/
theorem NormalForm.large_connectedComponentIn [PolishSpace X] [BiconnectedSpace X]
    {Y D : Set X} {U : Ultrafilter D} (hN : NormalForm Y D U) (hY : IsGδ Y)
    {A : Set D} (hA : A ∈ U) :
    ∃ x ∈ restore Y D A, Good (connectedComponentIn (restore Y D A) x) :=
  exists_good_connectedComponentIn (isGδ_restore hY hN.1 hN.2.1 A) ((hN.2.2.2.1 A).mp hA)

omit [TopologicalSpace X] in
/-- Restoring the complementary support deletes exactly the original support. -/
theorem restore_compl_eq {Y D : Set X} (hDY : D ⊆ Y) (A : Set D) :
    restore Y D Aᶜ = Y \ Subtype.val '' A := by
  ext x
  constructor
  · rintro (hx | ⟨d, hd, rfl⟩)
    · exact ⟨hx.1, fun ⟨d, _, he⟩ ↦ hx.2 (he ▸ d.property)⟩
    · refine ⟨hDY d.property, ?_⟩
      rintro ⟨e, he, hed⟩
      exact hd (Subtype.val_injective hed ▸ he)
  · rintro ⟨hx, hn⟩
    by_cases hd : x ∈ D
    · exact Or.inr ⟨⟨x, hd⟩, fun ha ↦ hn ⟨⟨x, hd⟩, ha, rfl⟩, rfl⟩
    · exact Or.inl ⟨hx, hd⟩

/-- Exactly the ultrafilter members disperse the normalized ambient subspace. -/
theorem NormalForm.dispersion_iff {Y D : Set X} {U : Ultrafilter D}
    (hN : NormalForm Y D U) (A : Set D) :
    IsTotallyDisconnected (Y \ Subtype.val '' A) ↔ A ∈ U := by
  rw [← restore_compl_eq hN.2.1, hN.2.2.2.2, Ultrafilter.compl_mem_iff_notMem, not_not]

/-- Every nontrivial connected subset has an ultrafilter-large trace on the core. -/
theorem NormalForm.trace_mem {Y D C : Set X} {U : Ultrafilter D}
    (hN : NormalForm Y D U) (hCY : C ⊆ Y) (hCc : IsPreconnected C) (hCn : C.Nontrivial) :
    (Subtype.val ⁻¹' C : Set D) ∈ U := by
  by_contra hn
  have ht := (hN.2.2.2.2 _).mpr hn
  apply hCn.not_subsingleton
  apply ht C _ hCc
  intro x hx
  by_cases hd : x ∈ D
  · exact Or.inr ⟨⟨x, hd⟩, hx, rfl⟩
  · exact Or.inl ⟨hCY hx, hd⟩

/-- A finite family of nontrivial connected subsets has infinite common core trace. -/
theorem NormalForm.infinite_common_trace {Y D : Set X} {U : Ultrafilter D}
    (hN : NormalForm Y D U) {S : Set (Set X)} (hS : S.Finite)
    (hSC : ∀ C ∈ S, C ⊆ Y ∧ IsPreconnected C ∧ C.Nontrivial) :
    (⋂ C ∈ S, (Subtype.val ⁻¹' C : Set D)).Infinite := by
  apply infinite_of_mem_free hN.2.2.1
  apply (Filter.biInter_mem hS).mpr
  intro C hCS
  exact hN.trace_mem (hSC C hCS).1 (hSC C hCS).2.1 (hSC C hCS).2.2

/-- Every nontrivial connected subset contains a countable dispersion set for the
ambient subspace. -/
theorem NormalForm.contains_countable_dispersion {Y D C : Set X} {U : Ultrafilter D}
    (hN : NormalForm Y D U) (hCY : C ⊆ Y) (hCc : IsPreconnected C) (hCn : C.Nontrivial) :
    ∃ E : Set X, E.Countable ∧ E ⊆ C ∧ IsTotallyDisconnected (Y \ E) := by
  let A : Set D := Subtype.val ⁻¹' C
  have hE : Subtype.val '' A ⊆ D := fun x ⟨d, _, he⟩ ↦ he ▸ d.property
  refine ⟨Subtype.val '' A, hN.1.mono hE, ?_, (hN.dispersion_iff A).mpr
    (hN.trace_mem hCY hCc hCn)⟩
  rintro x ⟨d, hd, rfl⟩
  exact hd

/-- The normalized space has no nontrivial connected subspace with a dispersion point. -/
theorem NormalForm.no_connected_dispersion_subspace [T1Space X]
    {Y D C : Set X} {U : Ultrafilter D} (hN : NormalForm Y D U)
    (hCY : C ⊆ Y) (hCc : IsPreconnected C) (hCn : C.Nontrivial) : ¬HasDispersionPoint C := by
  intro hCd
  obtain ⟨p, _, A, B, hAC, hBC, hAn, hBn, hAc, hBc, hAB⟩ :=
    exists_preconnected_pair_in_of_hasDispersionPoint hCc hCn hCd
  have hA := hN.trace_mem (hAC.trans hCY) hAc hAn
  have hB := hN.trace_mem (hBC.trans hCY) hBc hBn
  have hi := infinite_of_mem_free hN.2.2.1 (Filter.inter_mem hA hB)
  rw [← preimage_inter, hAB] at hi
  exact hi ((finite_singleton p).preimage Subtype.val_injective.injOn)

/-- A good subspace is explicitly a nontrivial connected Polish space without a dispersion point. -/
theorem Good.profile [PolishSpace X] {C : Set X} (hC : Good C) :
    PolishSpace C ∧ IsConnected C ∧ C.Nontrivial ∧ ¬HasDispersionPoint C :=
  ⟨hC.1.polishSpace, ⟨hC.nontrivial.nonempty, hC.2.1⟩, hC.nontrivial,
    hC.not_hasDispersionPoint⟩

/-- The two-countable-cores/free-ultrafilter restoration dichotomy for a hypothetical
nontrivial Polish biconnected space without a dispersion point. -/
theorem two_cores_or_free_ultrafilter [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) :
    TwoCores (X := X) ∨ ∃ F : Set X, F.Subsingleton ∧ Good Fᶜ ∧
      ∃ D : Set X, ∃ U : Ultrafilter D, NormalForm Fᶜ D U := by
  classical
  by_cases htwo : TwoCores (X := X)
  · exact Or.inl htwo
  right
  have hX : Good (univ : Set X) := by
    refine ⟨IsGδ.univ, isPreconnected_univ, ?_⟩
    rintro ⟨F, hF, ht⟩
    exact not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
      hnd hF (by simpa only [← compl_eq_univ_sdiff] using ht)
  obtain ⟨D, hD, ht⟩ := exists_countable_dispersion_set_of_polishSpace_biconnected (X := X)
  obtain ⟨F, _, hF, hGF, U, hfree, hlarge, hexact⟩ :=
    exists_exact_restoration_ultrafilter htwo hX hD (subset_univ D)
      (by simpa only [← compl_eq_univ_sdiff] using ht)
  refine ⟨F, hF, by simpa only [← compl_eq_univ_sdiff] using hGF, D \ F, U, hD.mono sdiff_subset,
    fun _ hx ↦ hx.2, hfree, ?_, ?_⟩
  · simpa only [← compl_eq_univ_sdiff] using hlarge
  · simpa only [← compl_eq_univ_sdiff] using hexact

end TopologyByExample.Conj5Restoration
