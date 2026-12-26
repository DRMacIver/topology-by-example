/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RowIncidenceBasic
import TopologyByExample.Theorems.CompactOpenBases
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Sobriety of row incidence spaces with tests of finite character

In an irreducible closed set meeting the tests, every finite subset of the
union of its tests occurs in a single test of the closed set. If validity
has finite character, this union gives a generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RowIncidence.Family

open Point

variable {I D : Type} (P : Family I D)

private theorem finite_subset {F : Set (Point P)} (hi : IsIrreducible F)
    (ht : ∃ t, test t ∈ F) {s : Set (I × D)} (hs : s.Finite)
    (h : s ⊆ ⋃ t : P.Test, ⋃ (_ : test t ∈ F), t.val) :
    ∃ t : P.Test, test t ∈ F ∧ s ⊆ t.val := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    obtain ⟨t, h⟩ := ht
    exact ⟨t, h, empty_subset _⟩
  | @insert x s _ hs ih =>
    obtain ⟨t, ht, hx⟩ := mem_iUnion₂.mp (h (mem_insert _ _))
    obtain ⟨u, hu, hsu⟩ := ih ((subset_insert _ _).trans h)
    obtain ⟨z, hz, hz₁, hz₂⟩ := hi.2 _ _ (P.open_cone (finite_singleton x)) (P.open_cone hs)
      ⟨test t, ht, singleton_subset_iff.mpr hx⟩ ⟨test u, hu, hsu⟩
    cases z with
    | foot _ => exact False.elim hz₁
    | test v => exact ⟨v, hz, insert_subset (singleton_subset_iff.mp hz₁) hz₂⟩

private theorem generic {F : Set (Point P)} (hi : IsIrreducible F) (hc : IsClosed F)
    {p : Point P} (hp : p ∈ F) {V : Set (Point P)} (hv : IsOpen V) (hpv : p ∈ V)
    (h : ∀ x ∈ F, x ∈ V → SpecLE x p) : IsGenericPoint p F := by
  refine subset_antisymm (closure_minimal (singleton_subset_iff.mpr hp) hc) ?_
  intro y hy
  apply specLE_iff_forall_isOpen.mpr
  intro U ho hu
  obtain ⟨z, hz, hzu, hzv⟩ := hi.2 U V ho hv ⟨y, hy, hu⟩ ⟨p, hp, hpv⟩
  exact specLE_iff_forall_isOpen.mp (h z hz hzv) U ho hzu

private theorem sober_of_finite_character
    (h : ∀ s, (∀ t ⊆ s, t.Finite → P.valid t) → P.valid s) :
    SoberSpace (Point P) where
  toT0Space := inferInstance
  sober := by
    intro F hi hc
    by_cases ht : ∃ t, test t ∈ F
    · let s := ⋃ t : P.Test, ⋃ (_ : test t ∈ F), t.val
      have hs : P.valid s := by
        apply h
        intro u hu hf
        obtain ⟨t, _, hsub⟩ := P.finite_subset hi ht hf hu
        exact P.mono hsub t.property
      let t : P.Test := ⟨s, hs⟩
      have hm : test t ∈ F := by
        by_contra hn
        obtain ⟨u, hf, hu, hsub⟩ := hc.isOpen_compl.2 t hn
        obtain ⟨v, hv, huv⟩ := P.finite_subset hi ht hf hu
        exact hsub (P.test_mem_cone.mpr huv) hv
      refine ⟨test t, P.generic hi hc hm (P.open_cone finite_empty) (empty_subset _) ?_⟩
      rintro (i | u) hx hx'
      · exact False.elim hx'
      · apply P.spec_test_iff.mpr
        change u.val ⊆ ⋃ v : P.Test, ⋃ (_ : test v ∈ F), v.val
        exact fun _ hy ↦ mem_iUnion₂.mpr ⟨u, hx, hy⟩
    · obtain ⟨x, hx⟩ := hi.1
      cases x with
      | test t => exact (ht ⟨_, hx⟩).elim
      | foot i =>
        refine ⟨foot i, P.generic hi hc hx (P.open_branch i finite_empty) (Or.inl rfl) ?_⟩
        rintro (j | t) hj hv
        · obtain rfl := P.foot_mem_branch.mp hv
          exact specLE_refl _
        · exact (ht ⟨t, hj⟩).elim

/-- When admissibility has finite character, row incidence spaces are sober and coherent. -/
theorem finite_character (h : ∀ s, (∀ t ⊆ s, t.Finite → P.valid t) → P.valid s) :
    SoberSpace (Point P) ∧ CoherentSpace (Point P) := by
  have := P.sober_of_finite_character h
  have := P.prespectral
  have := P.quasiSeparated
  have := wellFilteredSpace_of_soberSpace (X := Point P)
  exact ⟨inferInstance, CoherentSpace.of_prespectral⟩

end TopologyByExample.RowIncidence.Family
