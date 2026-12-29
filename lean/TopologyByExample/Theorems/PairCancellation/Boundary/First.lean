/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Boundary.Basic
public import TopologyByExample.Theorems.PairCancellation.Boundary.Turn
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving the image of a tent boundary off its disk

Acceleration sends the whole lower edge to the far tail.
Use a panel in the opposite direction, in the image chart,
to move the image of the other edge away from the disk.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Tent

open Crossing PanelContact Boundary

variable {X : Type} [MetricSpace X] [CompactSpace X] {e : Space → X}
  {f : X ≃ₜ X} {a b : ℝ} {l : ℝ → ℝ} {O : Set X}

/-- Preserve all axis values and move both arcs of the boundary
off the entire disk. Only forward invariance is needed here. -/
theorem clear_forward (T : Tent f e O a b l) (h : Patch f e O)
    (hfast : Fast f e a b) (hs : Disjoint (f '' loop e a b l) (loop e a b l)) :
    ∃ g, Change f g O ∧ EqOn g f (source e) ∧
      Disjoint (g '' loop e a b l) (disk e a b l) := by
  have hv : Axes (∅ : Set X) := by
    obtain ⟨j, hj, -⟩ := edge_axis h.chart T.heights
    exact .of_axis isCompact_empty ⟨j, hj, empty_subset _⟩
  have hi : MapsTo f (disk (turn e l) a b l) (offEnds e O) := by
    rw [turn_disk]
    exact h.off.mono_left (T.disk_offEnds h.chart)
  have ht : edge (turn e l) 0 1 l ⊆
      edge (turn e l) a b l ∪ f '' edge (turn e l) 0 1 l := by
    rw [turn_top, turn_top]
    exact T.tails_forward h
  have hd : Disjoint (f '' edge (turn e l) a b l) (disk (turn e l) a b l) := by
    rw [turn_top, turn_disk]
    exact T.fast_forward h.chart hfast
  obtain ⟨P, Q, hP, hQ, hfix, heq, hdis⟩ := off_disk (turn_chart h.chart T.cont)
    T.lt T.cont T.heights T.pos (open_offEnds e h.region) h.free hi ht
    (by simpa only [turn_loop, union_empty] using hs) hd hv (by simp)
  rw [turn_top, union_empty] at heq
  rw [turn_loop, turn_disk] at hdis
  exact ⟨_, h.pair hP hQ hfix, heq, hdis⟩

assert_standard_axioms clear_forward

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
