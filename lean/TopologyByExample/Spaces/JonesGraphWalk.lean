/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphLoop

/-!
# Solving a cycle by cutting at its first edge

The connectors and the remaining edges prescribe a transformation
from the first input to its required image. Agreement there suffices
for all the equations of a loop.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.JonesGraph

open Arrows

namespace Loop

variable {n : ℕ} {F : Type} [Arrows F] (c : Loop n F)

/-- Transport from the exit of the first edge to the exit of edge i. -/
def walk (i : Edge n) : F :=
  Fin.induction (motive := fun _ ↦ F) Arrows.unit
    (fun j t ↦ Arrows.seq (Arrows.seq t (c.join j.succ))
      (travel (c.sign j.succ) (c.edge j.succ))) i

theorem walk_zero : c.walk 0 = Arrows.unit := rfl

theorem walk_succ (i : Fin n) :
    c.walk i.succ = Arrows.seq (Arrows.seq (c.walk i.castSucc) (c.join i.succ))
      (travel (c.sign i.succ) (c.edge i.succ)) := by
  simp only [walk, Fin.induction_succ]

/-- Return from the first exit to the first entry. -/
def back : F := Arrows.seq (c.walk (Fin.last n)) (c.join 0)

/-- Required image at the first input. -/
def required : F := if c.sign 0 then rev c.back else c.back

theorem required_iff {t y : ℝ} : y = run c.required t ↔
    run c.back (exit (c.sign 0) t y) = entry (c.sign 0) t y := by
  rw [required]
  cases c.sign 0
  · exact eq_comm
  change y = run (rev c.back) t ↔ run c.back y = t
  rw [← (Arrows.injective c.back).eq_iff, right]

variable {c} {u z : Edge n → ℝ}

theorem Fits.walk (h : c.Fits z) (i) : run (c.walk i) (z 0) = z i := by
  induction i using Fin.induction with
  | zero => rw [walk_zero, unit_run]
  | succ i ih =>
    rw [walk_succ, seq_run, seq_run, ih]
    simpa only [incoming, prev_succ] using fits_iff.mp h i.succ

theorem Fits.back (h : c.Fits z) : run c.back (z 0) = c.incoming z 0 := by
  rw [Loop.back, seq_run, h.walk, incoming, prev_zero]

theorem Joined.root (h : c.Joined u) : run (c.edge 0) (u 0) = run c.required (u 0) :=
  c.required_iff.mpr ((h.fits.back).trans (h 0))

theorem of_root {t : ℝ} (h : run (c.edge 0) t = run c.required t) :
    ∃ z, c.Fits z ∧ c.input z 0 = t := by
  let x := exit (c.sign 0) t (run (c.edge 0) t)
  let z (i) := run (c.walk i) x
  have hz : z 0 = x := unit_run _
  have hi : c.incoming z 0 = entry (c.sign 0) t (run (c.edge 0) t) := by
    rw [incoming, prev_zero]
    simpa only [back, seq_run] using c.required_iff.mp h
  have ht : c.input z 0 = t := by rw [input, hi, hz]; exact entry_exit _ _ _
  refine ⟨z, ?_, ht⟩
  intro i
  cases i using Fin.cases with
  | zero =>
    rw [ht, output, hi, hz]
    exact (exit_entry _ _ _).symm
  | succ i =>
    apply (travel_iff _ _ _ _).mp
    simp only [incoming, prev_succ, z, walk_succ, seq_run]

end Loop

end TopologyByExample.JonesGraph
