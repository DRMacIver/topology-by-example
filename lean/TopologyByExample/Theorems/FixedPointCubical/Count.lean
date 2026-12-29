/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Sharing
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Local weights and the Euler characteristic

Count vertices, edges and faces by their positive corners.
The total local weight is eight times the alternating count.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Layout

open Function Steps

variable {α : Type*} {m : Mesh α} {s : Steps α} {r : Figures α}
  {i j k : Axis} {x y : α} {d e : Dir}

variable [Fintype α]

theorem count_sub (p : α → Prop) :
    (Nat.card {x // p x} : ℤ) = ∑ x, ind (p x) := by
  classical
  simp only [Nat.card_eq_fintype_card, Fintype.card_subtype, ind, Finset.sum_boole]

theorem count_selected (q : Marks α) :
    (Nat.card (Chosen q) : ℤ) = ∑ i, ∑ x, ind (q i x) := by
  rw [count_sub (fun e : Entry α ↦ q e.1 e.2), Fintype.sum_prod_type]

theorem count (h : Layout m s r) :
    s.euler (marks r) =
      (∑ x, ind (r x center)) - (∑ i, ∑ x, ind (r x (ray i true))) +
        ∑ i, ∑ x, ind (r x (plane i)) := by
  unfold Steps.euler
  rw [count_sub (s.node (marks r)), count_selected, count_selected]
  simp only [h.node_iff, h.edge_iff, marks]

theorem sum_mass (h : Layout m s r) : (∑ x, mass (r x)) = 8 * s.euler (marks r) := by
  let n : Dir → ℤ := fun d ↦ ∑ x, ind (r x d)
  have hh (d : Dir) (i : Axis) (hi : d i = some true) :
      n (update d i (some false)) = n d := by
    symm
    exact Fintype.sum_equiv (s i) _ _ fun _ ↦ congrArg ind (propext (h.positive hi))
  have ht : n (full plus) = 0 := Finset.sum_eq_zero fun _ _ ↦ ind_false (h.no_full _ _)
  unfold mass
  rw [Finset.sum_comm, h.count]
  simp only [← Finset.sum_mul]
  exact expansion n hh ht

theorem closed_euler (h : Layout m s r) (hc : Closed r)
    (hj : s.FaceJoined (marks r)) [Nonempty (Chosen (marks r))] :
    (∑ x, mass (r x)) ≤ 16 ∧ ((∑ x, mass (r x)) = 16 ↔ s.Simple (marks r)) := by
  have ⟨ha, hb⟩ := s.closed h.genuine hj (h.paired hc)
  rw [h.sum_mass, ← hb]
  omega

theorem boundary_euler (h : Layout m s r) (hl : s.Lone (marks r))
    (hj : s.FaceJoined (marks r)) [Nonempty (Chosen (marks r))] :
    (∑ x, mass (r x)) ≤ 8 ∧ ((∑ x, mass (r x)) = 8 ↔ s.Simple (marks r)) := by
  have ⟨ha, hb⟩ := s.with_boundary h.genuine hj h.thin hl
  rw [h.sum_mass, ← hb]
  omega

assert_standard_axioms closed_euler
assert_standard_axioms boundary_euler

end TopologyByExample.FixedPointIndex.Cubical.Layout
