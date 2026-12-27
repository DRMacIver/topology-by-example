/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestBasis

/-!
# Cover refinements by prescribed finite tests

One identifying patch at each tip and the remaining row singletons
suffice. We allow an arbitrary lower bound on the tests used at each tip.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

theorem refine_cover {U : Set (Set D.Space)} (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    (g : D.Y → Finset D.I) :
    ∃ h : D.Y → Finset D.I, ∃ k : D.Y → ℕ, ∀ y,
      g y ⊆ h y ∧ D.Identifies y (h y) ∧ ∃ u ∈ U, D.patch y (h y) (k y) ⊆ u := by
  classical
  have h (y : D.Y) : ∃ J n, g y ⊆ J ∧ D.Identifies y J ∧ ∃ u ∈ U, D.patch y J n ⊆ u := by
    obtain ⟨u, hu, hy⟩ := mem_sUnion.mp (hc.symm.subset (mem_univ (tip y)))
    obtain ⟨J, n, hj, hs⟩ := D.refine (ho u hu) hy
    refine ⟨g y ∪ J, n, Finset.subset_union_left, fun z hz ↦ ?_, u, hu,
      (D.patch_mono y Finset.subset_union_right le_rfl).trans hs⟩
    obtain ⟨i, hi, hne⟩ := hj z hz
    exact ⟨i, Finset.mem_union_right _ hi, hne⟩
  choose f k hf using h
  exact ⟨f, k, hf⟩

/-- Fill in the isolated rows outside the chosen patches. -/
def fill (P : D.Y → Set D.Space) : Set (Set D.Space) :=
  range P ∪ (fun x ↦ ({x} : Set D.Space)) '' (⋃ y, P y)ᶜ

theorem fill_cover {U : Set (Set D.Space)} (hc : ⋃₀ U = univ)
    {P : D.Y → Set D.Space} (ho : ∀ y, IsOpen (P y)) (ht : ∀ y, tip y ∈ P y)
    (hp : ∀ y, ∃ u ∈ U, P y ⊆ u) :
    (∀ v ∈ D.fill P, IsOpen v) ∧ ⋃₀ D.fill P = univ ∧
      ∀ v ∈ D.fill P, ∃ u ∈ U, v ⊆ u := by
  refine ⟨?_, ?_, ?_⟩
  · rintro _ (⟨y, rfl⟩ | ⟨y | r, hm, rfl⟩)
    · exact ho y
    · exact (hm (mem_iUnion.mpr ⟨y, ht y⟩)).elim
    exact D.row_open r
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ ⋃ y, P y
    · obtain ⟨y, hy⟩ := mem_iUnion.mp hx
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self y), hy⟩
    exact mem_sUnion.mpr ⟨{x}, Or.inr ⟨x, hx, rfl⟩, mem_singleton x⟩
  rintro _ (⟨y, rfl⟩ | ⟨x, _, rfl⟩)
  · exact hp y
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc.symm.subset (mem_univ x))
  exact ⟨u, hu, singleton_subset_iff.mpr hx⟩

end TopologyByExample.FiniteTests.Data
