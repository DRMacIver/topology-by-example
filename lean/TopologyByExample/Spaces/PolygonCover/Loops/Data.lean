/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Loops.Words
public import TopologyByExample.Spaces.PolygonCover.Loops.Supports
public import TopologyByExample.Spaces.PolygonCover.Edges.Criterion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The trace criterion on the small cover

All nonedges supply lifts. The disconnected heptagon support supplies
three further lifts with the same orientation character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

theorem parity_singleton (i : V) : parity {i} = fun g ↦ read g i := by
  funext g
  simp [parity]

theorem pair_lifts (i j : V) (hi : i ≠ j) (hj : ¬graph i j) :
    Lifts (fun g ↦ read g i + read g j) (fun g ↦ read g i) := by
  have h : Separated {i} {j} := by simpa [Separated] using And.intro hi hj
  have e := h.lifts
  rw [parity_singleton, parity_singleton] at e
  exact e

theorem common_heptagon (g : Loops base) :
    common (read g) = read g 5 + read g 7 + read g 8 + read g 10 := by
  have e := (colour_solve (read_zero g)).2.1
  grind

theorem first_lifts : Lifts (common ∘ read) (fun g ↦ read g 5) := by
  have h : Separated {5} {7, 8, 10} := by unfold Separated; decide +kernel
  have e : parity {5} + parity {7, 8, 10} = common ∘ read := by
    funext g
    rw [Function.comp_apply, common_heptagon]
    simp [parity, add_assoc]
  have t := h.lifts
  rw [e, parity_singleton] at t
  exact t

theorem last_lifts : Lifts (common ∘ read) (fun g ↦ read g 10) := by
  have h : Separated {10} {5, 7, 8} := by unfold Separated; decide +kernel
  have e : parity {10} + parity {5, 7, 8} = common ∘ read := by
    funext g
    rw [Function.comp_apply, common_heptagon]
    simp [parity, add_comm, add_assoc]
  have t := h.lifts
  rw [e, parity_singleton] at t
  exact t

theorem both_lifts : Lifts (common ∘ read) (fun g ↦ read g 5 + read g 10) := by
  have h : Separated {5, 10} {7, 8} := by unfold Separated; decide +kernel
  have e : parity {5, 10} + parity {7, 8} = common ∘ read := by
    funext g
    rw [Function.comp_apply, common_heptagon]
    simp [parity, add_comm, add_left_comm, add_assoc]
  have t := h.lifts
  rw [e, show parity {5, 10} = fun g ↦ read g 5 + read g 10 by funext g; simp [parity]] at t
  exact t

/-- Edge and sign data on the fundamental group of the small cover. -/
def action : Action (Loops base) :=
  ⟨edgeSystem, read, read_char, read_zero, read_step, pair_lifts, first_lifts, last_lifts,
    both_lifts⟩

theorem criterion : Nonempty (Criterion (Loops base)) := action.criterion

assert_standard_axioms criterion

end TopologyByExample.PolygonCover
