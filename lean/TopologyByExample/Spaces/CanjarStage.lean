/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarTests

/-!
# Choosing a compact piece for an array of covers

The closed sets in a row are complements, in the sense of bit reversal,
of points missed by increasing open sets. A new compact piece either
certifies that a row is not a cover or gives a selection that will still
be successful in every ultrafilter containing the piece.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open Cardinal CardinalCharacteristics

/-- Arrays of decreasing sequences of closed subsets of Cantor space. -/
abbrev Screens := {V : ℕ → ℕ → Set Bits // ∀ i, (∀ n, IsClosed (V i n)) ∧ Antitone (V i)}

/-- The piece either contributes a point missed by an entire row or contains
the bitwise complements of all points missed by the selection. -/
def Resolves (V : Screens) (K : Set Bits) : Prop :=
  (∃ x ∈ K, ∃ i, ∀ j, opposite x ∈ V.val i j) ∨
    ∃ g : ℕ → ℕ, (⋂ i, V.val i (g i)) ⊆ K

private theorem members_of_opposite_not_mem {p : Ultrafilter ℕ} {y : Bits}
    (h : opposite y ∉ members p) : y ∈ members p := by
  rcases p.mem_or_compl_mem (ones y) with hy | hy
  · exact hy
  · exfalso
    apply h
    change ones (opposite y) ∈ p
    have he : ones (opposite y) = (ones y)ᶜ := by
      ext i
      simp [ones, opposite]
    exact he ▸ hy

private theorem diagonal {C : Set (Set Bits)} {p : Ultrafilter ℕ}
    (hC : #C < dominatingNumber) (hc : ∀ K ∈ C, IsClosed K)
    (hp : p.toFilter ≤ cofinite) (hpc : ⋃₀ C ⊆ members p)
    (V : Screens) (hv : ∀ i, (⋂ j, V.val i j) ⊆ members p) :
    ∃ g : ℕ → ℕ, Centered (⋃₀ C ∪ ⋂ i, V.val i (g i)) := by
  have ht (q : Requests C) (i : ℕ) :
      ∃ j, Test (fun a ↦ (q.1.2 a).val) (Fin q.2.1) q.2.2 (V.val i j) :=
    threshold hp (fun a ↦ (q.1.2 a).val) (fun a ↦ hc _ (q.1.2 a).property)
      (fun a _ hx ↦ hpc ⟨_, (q.1.2 a).property, hx⟩)
      _ (V.property i).1 (V.property i).2 (hv i) _ _
  choose f hf using ht
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt
    ((mk_range_le (f := f)).trans_lt (mk_requests_lt hC))
  refine ⟨g, centered_of_tests fun q ↦ ?_⟩
  have hex : ∃ i, f q i ≤ g i := by
    by_contra! hall
    exact hg _ (mem_range_self q) (Eventually.of_forall fun i ↦ (hall i).le)
  obtain ⟨i, hi⟩ := hex
  exact (hf q i).mono ((iInter_subset _ i).trans ((V.property i).2 hi))

/-- One compact piece suffices to settle a given array, provided the old
family of pieces is smaller than the dominating number. -/
theorem extend {C : Set (Set Bits)} (hC : #C < dominatingNumber)
    (hc : ∀ K ∈ C, IsClosed K) (h : Centered (⋃₀ C)) (V : Screens) :
    ∃ K, IsClosed K ∧ Centered (⋃₀ C ∪ K) ∧ Resolves V K := by
  obtain ⟨p, hp, hpc⟩ := h
  by_cases he : ∃ x ∈ members p, ∃ i, ∀ j, opposite x ∈ V.val i j
  · obtain ⟨x, hx, hi⟩ := he
    exact ⟨{x}, isClosed_singleton, ⟨p, hp, union_subset hpc (singleton_subset_iff.mpr hx)⟩,
      Or.inl ⟨x, rfl, hi⟩⟩
  have hv (i) : (⋂ j, V.val i j) ⊆ members p := by
    intro y hy
    apply members_of_opposite_not_mem
    intro hx
    refine he ⟨_, hx, i, fun j ↦ ?_⟩
    have hid : opposite (opposite y) = y := funext fun n ↦ by simp [opposite]
    rw [hid]
    exact mem_iInter.mp hy j
  obtain ⟨g, hg⟩ := diagonal hC hc hp hpc V hv
  exact ⟨_, isClosed_iInter fun i ↦ (V.property i).1 (g i), hg, Or.inr ⟨g, Subset.rfl⟩⟩

end TopologyByExample.Canjar
