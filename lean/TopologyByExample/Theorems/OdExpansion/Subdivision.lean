/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OdExpansion.Segment

/-!
# Iterating the marked subdivision

Give each old vertex the colour zero and keep the old radial parameter
at each outer endpoint. The labels of the intermediate peaks encode the
old arm. Together these assignments give the expansion of a connected
diagram.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

open WordThree

variable {n : ℕ}

/-- Internal radial parameters belong to the unit interval. -/
theorem peak_valid (i : Fin (n + 1)) : 0 ≤ peak i ∧ peak i ≤ 1 := by
  have hl : (0 : ℝ) ≤ i.val / (n : ℝ) := by positivity
  have hr : (i.val : ℝ) / n ≤ 1 := by
    by_cases h : n = 0
    · simp [h]
    exact (div_le_one (by positivity : (0 : ℝ) < n)).mpr
      (by exact_mod_cast (show i.val ≤ n by omega))
  unfold peak
  constructor <;> linarith

namespace Diagram

variable (G : Diagram n)

/-- Marks in a subdivided diagram. -/
def newMark : G.Nodes → Mark
  | Sum.inl x => some (0, G.folded x)
  | Sum.inr (e, k) =>
    if k.val % 2 = 0 then some (k.val / 2, peak (G.arm e)) else none

theorem newMark_valid (x : G.Nodes) (i : ℕ) (t : ℝ) (h : G.newMark x = some (i, t)) :
    0 ≤ t ∧ t ≤ 1 := by
  obtain x | ⟨e, k⟩ := x
  · have ht := (Prod.mk.inj (Option.some.inj h)).2
    rw [← ht]
    unfold folded
    cases hx : G.mark x with
    | none => exact ⟨zero_le_one, le_rfl⟩
    | some p => exact G.valid _ _ _ hx
  rw [newMark] at h
  split at h
  · rw [← (Prod.mk.inj (Option.some.inj h)).2]
    exact peak_valid _
  contradiction

theorem mark_odd (e) (j) (hj : j ≤ n) : G.newMark (G.node e (2 * j + 1)) = none := by
  rw [node_inside _ _ ⟨by omega, by omega⟩, newMark]
  exact ite_eq_right (by change (2 * j + 1) % 2 ≠ 0; omega)

theorem mark_even (e) (j) (hp : 0 < j) (hj : j ≤ n) :
    G.newMark (G.node e (2 * j)) = some (j, peak (G.arm e)) := by
  rw [node_inside _ _ ⟨by omega, by omega⟩, newMark]
  simp

theorem mark_start (e) (s : Segment n) : G.newMark (G.node e s.start) = none := by
  cases s with
  | first => exact G.mark_odd e 0 (by omega)
  | up q => exact G.mark_odd e q.val (by omega)
  | down q =>
    rw [Segment.start, show 2 * q.val + 3 = 2 * (q.val + 1) + 1 by omega]
    exact G.mark_odd e _ (by omega)
  | last => exact G.mark_odd e n le_rfl

theorem mark_finish (e) (s : Segment n) :
    G.newMark (G.node e s.finish) = some (s.arm.val, s.radius (G.arm e) (G.radius e)) := by
  cases s with
  | first => simp [Segment.finish, newMark, folded, G.lower, Segment.arm, Segment.radius]
  | up q => exact G.mark_even e (q.val + 1) (by omega) (by omega)
  | down q => exact G.mark_even e (q.val + 1) (by omega) (by omega)
  | last => simp [Segment.finish, newMark, folded, G.upper, Segment.arm, Segment.radius]

/-- Replace every radial traversal by one full word. -/
def subdivide : Diagram n where
  V := G.Nodes
  E := G.E × Segment n
  lo p := G.node p.1 p.2.start
  hi p := G.node p.1 p.2.finish
  mark := G.newMark
  arm p := p.2.arm
  radius p := p.2.radius (G.arm p.1) (G.radius p.1)
  lower _ := G.mark_start _ _
  upper _ := G.mark_finish _ _
  valid := G.newMark_valid
  connected := G.connected_nodes

/-- The subdivision has the prescribed word on each edge. -/
def expansion : Expansion G G.subdivide where
  old := Sum.inl
  word := G.node
  first := G.node_zero
  last := G.node_last
  kept _ := rfl
  step := G.link_step
  odd := G.mark_odd
  even := G.mark_even

end Diagram

end TopologyByExample.OdExpansion
