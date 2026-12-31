/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Boundary.Dual
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Clearing both sides of the disk

A first panel clears the forward images. A small extra
disjunction allows a second panel for the inverse map without
undoing the first separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Tent

open Crossing

variable {X : Type} [MetricSpace X] {e : Space → X} {f g : X ≃ₜ X}
  {a b : ℝ} {l : ℝ → ℝ} {O : Set X}

theorem loop_in (T : Tent f e O a b l) :
    loop e a b l ⊆ source e ∪ edge e a b l := by
  apply union_subset_union _ Subset.rfl
  rintro _ ⟨s, hs, rfl⟩
  exact ⟨s, ⟨T.left.le.trans hs.1, hs.2.trans T.right.le⟩, rfl⟩

/-- Change the map away from the marked fixed points. The new map
agrees on the entire original axis, and each return to the disk
has both its source and its target off the boundary. -/
theorem clear_both [CompactSpace X] (T : Tent f e O a b l) (h : Patch f e O)
    (hi : MapsTo f.symm O O) (hfast : Fast f e a b)
    (hs : Disjoint (f '' loop e a b l) (loop e a b l)) :
    ∃ g, Change f g O ∧ EqOn g f (source e) ∧
      Disjoint (g '' loop e a b l) (disk e a b l) ∧
      Disjoint (g '' disk e a b l) (loop e a b l) := by
  obtain ⟨g, hg, h₁, hd⟩ := T.clear_forward h hfast hs
  obtain ⟨k, hk, h₂, hd'⟩ := (T.of_agree h₁).clear_second (h.change hg)
    (hfast.of_agree T.left.le h₁) hd
  have hEq : EqOn k f (source e) := (h₂.mono subset_union_left).trans h₁
  have hdK : Disjoint (k '' loop e a b l) (disk e a b l) := by
    rwa [image_congr (h₂.mono T.loop_in)]
  have hc := hg.trans hk
  obtain ⟨m, hm, h₃, hgap⟩ := (T.of_agree hEq).clear_backward (h.change hc)
    (hc.backward hi) (hfast.of_agree T.left.le hEq) hdK hd'
  refine ⟨m, hc.trans hm, (h₃.mono subset_union_left).trans hEq, ?_, disjoint_left.mpr ?_⟩
  · rwa [image_congr (h₃.mono T.loop_in)]
  rintro _ ⟨x, hx, rfl⟩ hy
  exact disjoint_left.mp hgap ⟨_, hy, m.symm_apply_apply x⟩ hx

assert_standard_axioms clear_both

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
