/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Cuts
import Mathlib.Tactic.Linarith

/-!
# Incidence of elementary rectangles

An elementary rectangle whose interior meets an aligned face lies
entirely in it. Two distinct elementary rectangles that are
comparable by inclusion agree on the active axes of the smaller.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Cuts

variable {m : ℕ} {F : Cuts} {A B C : Panel m} {x : V m}

theorem touch (ha : F.Elementary A) (hb : F.Aligned B) (hx : x ∈ A.core)
    (hy : x ∈ B.region) : A.region ⊆ B.region := by
  apply Panel.sub_iff.mpr
  constructor
  · intro i
    by_cases hi : i ∈ A.axes
    · exact (ha.2 i _ (hb i).1).resolve_right
        ((hx.2 i hi).2.not_ge ∘ fun h ↦ le_trans h (hy.1 i))
    · exact (hy.1 i).trans_eq (Panel.pinned hx.1 hi)
  · intro i
    by_cases hi : i ∈ A.axes
    · exact (ha.2 i _ (hb i).2).resolve_left
        ((hx.2 i hi).1.not_ge ∘ fun h ↦ le_trans (hy.2 i) h)
    · rw [← Panel.eq_of_inactive hi, ← Panel.pinned hx.1 hi]
      exact hy.2 i

theorem inside (ha : F.Elementary A) (hx : x ∈ A.core)
    (h : x ∈ cube m) : A.region ⊆ cube m := by
  let B : Panel m := ⟨fun _ ↦ -(1 / 4), fun _ ↦ 1 / 4, fun _ ↦ by norm_num⟩
  have hb : F.Aligned B := fun _ ↦ ⟨F.left, F.right⟩
  have hi := touch ha hb hx (show x ∈ B.region from
    ⟨fun i ↦ (mem_cube.mp h i).1, fun i ↦ (mem_cube.mp h i).2⟩)
  exact fun _ hy ↦ mem_cube.mpr fun i ↦ ⟨(hi hy).1 i, (hi hy).2 i⟩

theorem agree (ha : F.Aligned A) (hb : F.Elementary B)
    (hs : A.region ⊆ B.region) {i} (hi : i ∈ A.axes) :
    A.lo i = B.lo i ∧ A.hi i = B.hi i := by
  obtain ⟨hl, hu⟩ := Panel.sub_iff.mp hs
  have h := Panel.mem_axes.mp hi
  exact ⟨le_antisymm ((hb.2 i _ (ha i).1).resolve_right (h.trans_le (hu i)).not_ge) (hl i),
    le_antisymm (hu i) ((hb.2 i _ (ha i).2).resolve_left ((hl i).trans_lt h).not_ge)⟩

/-- Unrefined decomposition at the given cuts. -/
def tiling (F : Cuts) (m : ℕ) : Tiling m where
  faces := {A | F.Elementary A ∧ A.region ⊆ cube m}
  finite := (F.finite_aligned m).subset fun _ h ↦ h.1.1
  bound := fun {_} h ↦ h.2
  cover x hx := by
    obtain ⟨A, ha, hy⟩ := F.cover hx
    exact ⟨A, ⟨ha, inside ha hy hx⟩, hy⟩
  touch := fun {_ _} ha hb {_} hx hy ↦ touch ha.1 hb.1.1 hx hy

end Cuts

end TopologyByExample.FixedPointIndex.Sweep
