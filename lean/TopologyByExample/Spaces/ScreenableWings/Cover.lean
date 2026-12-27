/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScreenableWings.Countable

/-!
# Three disjoint families giving a locally countable refinement

Choose the wings separately on the two sides and add the uncovered isolated
points as singletons. The same open refinement witnesses both covering
properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.ScreenableWings

open Space

variable {A : Set (Set Space)}

namespace Chosen

variable (C : Chosen)

/-- The uncovered links, as singletons. -/
def leftover : Set (Set Space) :=
  {V | ∃ e, (∀ s x, link e ∉ C.W s x) ∧ V = {link e}}

theorem leftover_pairwise : C.leftover.PairwiseDisjoint id := by
  rintro _ ⟨e, _, rfl⟩ _ ⟨d, _, rfl⟩ hne
  apply disjoint_left.mpr
  intro p hp hq
  exact hne (congrArg singleton ((mem_singleton_iff.mp hp).symm.trans (mem_singleton_iff.mp hq)))

theorem leftover_local : Local C.leftover := by
  rintro (⟨s, x⟩ | e)
  · refine ⟨_, C.opened s x, C.mem s x, (countable_empty : (∅ : Set (Set Space)).Countable).mono ?_⟩
    rintro _ ⟨⟨e, hu, rfl⟩, p, hp, hq⟩
    exact (hu s x ((mem_singleton_iff.mp hq) ▸ hp)).elim
  exact local_link C.leftover_pairwise e

/-- Both layers of chosen wings and the remaining isolated singletons. -/
def all := range (C.W false) ∪ range (C.W true) ∪ C.leftover

/-- A sequence of disjoint families, empty from stage three onwards. -/
def layers : ℕ → Set (Set Space)
  | 0 => range (C.W false)
  | 1 => range (C.W true)
  | 2 => C.leftover
  | _ + 3 => ∅

theorem layers_pairwise (n : ℕ) : (C.layers n).PairwiseDisjoint id := by
  match n with
  | 0 => exact C.pairwise _
  | 1 => exact C.pairwise _
  | 2 => exact C.leftover_pairwise
  | n + 3 => exact fun _ h ↦ h.elim

theorem layers_eq : ⋃ n, C.layers n = C.all := by
  refine Subset.antisymm (iUnion_subset fun n ↦ ?_) ?_
  · match n with
    | 0 => exact fun _ h ↦ Or.inl (Or.inl h)
    | 1 => exact fun _ h ↦ Or.inl (Or.inr h)
    | 2 => exact fun _ h ↦ Or.inr h
    | n + 3 => exact empty_subset _
  rintro V ((h | h) | h)
  · exact mem_iUnion.mpr ⟨0, h⟩
  · exact mem_iUnion.mpr ⟨1, h⟩
  exact mem_iUnion.mpr ⟨2, h⟩

private theorem wing_mem (s x) : C.W s x ∈ C.all := by
  cases s
  · exact Or.inl (Or.inl (mem_range_self _))
  exact Or.inl (Or.inr (mem_range_self _))

theorem cover : ⋃₀ C.all = univ := by
  apply eq_univ_of_forall
  rintro (⟨s, x⟩ | e)
  · exact mem_sUnion.mpr ⟨_, C.wing_mem s x, C.mem s x⟩
  by_cases h : ∀ s x, link e ∉ C.W s x
  · exact mem_sUnion.mpr ⟨{link e}, Or.inr ⟨e, h, rfl⟩, rfl⟩
  push Not at h
  obtain ⟨s, x, hx⟩ := h
  exact mem_sUnion.mpr ⟨_, C.wing_mem s x, hx⟩

theorem local_all : Local C.all :=
  ((C.locally_countable false).union (C.locally_countable true)).union C.leftover_local

theorem refines (hc : ⋃₀ A = univ) (hw : ∀ s x, ∃ U ∈ A, C.W s x ⊆ U) :
    ∀ V ∈ C.all, IsOpen V ∧ ∃ U ∈ A, V ⊆ U := by
  rintro V ((⟨x, rfl⟩ | ⟨x, rfl⟩) | ⟨e, _, rfl⟩)
  · exact ⟨C.opened _ _, hw _ _⟩
  · exact ⟨C.opened _ _, hw _ _⟩
  obtain ⟨U, hu, he⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (link e))
  exact ⟨open_link e, U, hu, singleton_subset_iff.mpr he⟩

end Chosen

theorem screenable (A : Set (Set Space)) (ho : ∀ U ∈ A, IsOpen U) (hc : ⋃₀ A = univ) :
    ∃ G : ℕ → Set (Set Space),
      (∀ n, (∀ V ∈ G n, IsOpen V ∧ ∃ U ∈ A, V ⊆ U) ∧ (G n).PairwiseDisjoint id) ∧
      ⋃ n, ⋃₀ G n = univ := by
  obtain ⟨C, hw⟩ := select ho hc
  refine ⟨C.layers, fun n ↦ ⟨fun V hv ↦ C.refines hc hw V ?_, C.layers_pairwise n⟩, ?_⟩
  · rw [← C.layers_eq]
    exact mem_iUnion_of_mem n hv
  rw [← sUnion_iUnion, C.layers_eq, C.cover]

theorem para_lindelof (A : Set (Set Space)) (ho : ∀ U ∈ A, IsOpen U) (hc : ⋃₀ A = univ) :
    ∃ T : Set (Set Space), Local T ∧
      (∀ V ∈ T, IsOpen V ∧ ∃ U ∈ A, V ⊆ U) ∧ ⋃₀ T = univ := by
  obtain ⟨C, hw⟩ := select ho hc
  exact ⟨C.all, C.local_all, C.refines hc hw, C.cover⟩

end TopologyByExample.ScreenableWings
