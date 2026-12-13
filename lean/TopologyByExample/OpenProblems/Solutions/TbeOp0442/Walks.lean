/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Partition

/-!
# Labels along minimal walks

The walk is the one used for the Dowker space of size ℵ₂. In place of counting
its steps we collect the labels of its vertices, omitting the final vertex.
For a finite block of starting points there is a common cutoff for factoring
the walks through a given point of cofinality ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo MooreLSpace

noncomputable section

/-- The finite collection of labels on the walk from the second argument down
to the first, excluding the endpoint. -/
def labels (h : Omega2 → Ω) (x : Omega2) : Omega2 → Finset Ω :=
  wellFounded_lt.fix fun y rec ↦
    if lt : x < y then insert (h y) (rec (nxt x y) (nxt_lt lt)) else ∅

variable (h : Omega2 → Ω)

private theorem labels_step {x y : Omega2} (lt : x < y) :
    labels h x y = insert (h y) (labels h x (nxt x y)) := by
  rw [labels, WellFounded.fix_eq, dite_eq_left lt]

/-- Every nontrivial walk records its initial label. -/
theorem label_start {x y : Omega2} (lt : x < y) : h y ∈ labels h x y := by
  rw [labels_step h lt]
  exact Finset.mem_insert_self _ _

private theorem labels_factor {δ : Omega2} (hδ : δ ∈ E) (y : Omega2) (hy : δ ≤ y) :
    ∃ γ < δ, ∀ x, γ < x → x < δ →
      labels h x y = labels h x δ ∪ labels h δ y := by
  induction y using WellFoundedLT.induction with
  | _ y ih =>
  rcases hy.eq_or_lt with rfl | lt
  · obtain ⟨γ, hγ⟩ := exists_lt_of_mem_E hδ
    have he : labels h δ δ = ∅ := by
      rw [labels, WellFounded.fix_eq, dite_eq_right (lt_irrefl _)]
    exact ⟨γ, hγ, fun x _ _ ↦ by rw [he, Finset.union_empty]⟩
  obtain ⟨s, hs, hs'⟩ := nxt_stable hδ lt
  obtain ⟨t, ht, ht'⟩ := ih _ (nxt_lt lt) (le_nxt lt)
  refine ⟨max s t, max_lt hs ht, fun x hx hx' ↦ ?_⟩
  rw [labels_step h (hx'.trans lt), labels_step h lt,
    hs' x ((le_max_left _ _).trans_lt hx) hx'.le, ht' x ((le_max_right _ _).trans_lt hx) hx']
  ext
  simp

/-- Split every walk from a finite block at a common point of uncountable
cofinality, for all endpoints sufficiently close to it from below. -/
theorem labels_cutoff {δ : Omega2} (hδ : δ ∈ E) (B : Finset Omega2)
    (hb : ∀ y ∈ B, δ < y) :
    ∃ θ < δ, ∀ x, θ < x → x < δ → ∀ y ∈ B,
      labels h x y = labels h x δ ∪ labels h δ y := by
  choose f hf hf' using fun y : B ↦ labels_factor h hδ y.val (hb _ y.property).le
  obtain ⟨θ, ht, ht'⟩ := exists_bound_of_mem_E hδ (countable_range f)
    (by rintro _ ⟨y, rfl⟩; exact hf y)
  refine ⟨θ, ht, fun x hx hx' y hy ↦ ?_⟩
  exact hf' ⟨y, hy⟩ x ((ht' _ (mem_range_self _)).trans hx) hx'

/-- The union of the labels for each choice of lower and upper endpoint. -/
def blockLabels (A B : Finset Omega2) : Finset Ω :=
  A.biUnion fun x ↦ B.biUnion (labels h x)

/-- Every walk between the given blocks contributes all its labels. -/
theorem labels_sub {A B : Finset Omega2} {x y} (hx : x ∈ A) (hy : y ∈ B) :
    labels h x y ⊆ blockLabels h A B :=
  fun _ hz ↦ Finset.mem_biUnion.mpr ⟨x, hx, Finset.mem_biUnion.mpr ⟨y, hy, hz⟩⟩

end
end TopologyByExample.OpenProblems.Solutions.TbeOp0442
