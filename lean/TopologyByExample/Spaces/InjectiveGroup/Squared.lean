/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Cylinder
import Mathlib.Tactic.Linarith

/-!
# The squared loss on cylinders

Averaging the elementary midpoint identity yields the required improvement,
since the average of a square dominates the square of the average.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section
namespace Cylinder

variable {B : Base}

/-- Mean square difference. -/
def loss (f g : Cylinder B) : ℝ := B.total (fun x ↦ (f.val x - g.val x) ^ 2)

theorem loss_self (f : Cylinder B) : f.loss f = 0 := by simp [loss]

theorem loss_comm (f g : Cylinder B) : f.loss g = g.loss f :=
  B.total.congr fun _ ↦ (sub_sq_comm _ _)

theorem dist_sq_le_loss (f g : Cylinder B) : dist f g ^ 2 ≤ f.loss g := by
  let a := dist f g
  have ha : a ∈ Icc 0 1 := ⟨dist_nonneg, dist_bound _ _⟩
  have he (x : B.X × Stream) :
      (|f.val x - g.val x| - a) ^ 2 =
        (f.val x - g.val x) ^ 2 + a ^ 2 - (2 * a) * |f.val x - g.val x| := by
    rw [sub_sq, sq_abs]
    ring
  have h := (B.total.bounds (fun x ↦ (|f.val x - g.val x| - a) ^ 2) 0 1
    fun x ↦ sq_diff_mem ⟨abs_nonneg _, abs_le_one (f.mem x) (g.mem x)⟩ ha).1
  simp only [he, B.total.sub, B.total.add, B.total.const, B.total.scale] at h
  change 0 ≤ f.loss g + a ^ 2 - (2 * a) * a at h
  change a ^ 2 ≤ _
  linarith only [h]

theorem loss_le_dist (f g : Cylinder B) : f.loss g ≤ dist f g :=
  B.total.mono (a := 0) (b := 1) (fun _ ↦ sq_nonneg _)
    (fun _ ↦ abs_le_one (f.mem _) (g.mem _)) fun _ ↦ sq_abs_le (f.mem _) (g.mem _)

theorem loss_change (f g h : Cylinder B) : f.loss h ≤ g.loss h + 2 * dist f g := by
  rw [loss, loss, dist_eq, ← B.total.scale, ← B.total.add]
  refine B.total.mono (a := 0) (b := 3) (fun _ ↦ sq_nonneg _) ?_ ?_
  · intro x
    linarith only [(sq_diff_mem (g.mem x) (h.mem x)).2, abs_le_one (f.mem x) (g.mem x)]
  · intro x
    have hf := f.mem x
    have hg := g.mem x
    have hh := h.mem x
    rcases le_total (g.val x) (f.val x) with he | he
    · rw [abs_of_nonneg (sub_nonneg.mpr he)]
      nlinarith [hf.2, hg.2, hh.1]
    · rw [abs_of_nonpos (sub_nonpos.mpr he)]
      nlinarith [hf.1, hg.1, hh.2]

/-- Pointwise arithmetic midpoint. -/
def mid (f g : Cylinder B) : Cylinder B where
  val x := (f.val x + g.val x) / 2
  length := max f.length g.length
  finite u := ((f.finite u).mono (le_max_left _ _)).map₂
    ((g.finite u).mono (le_max_right _ _)) (fun x y ↦ (x + y) / 2)
  mem x := by
    constructor <;> linarith [(f.mem x).1, (f.mem x).2, (g.mem x).1, (g.mem x).2]

theorem mid_loss (f g h : Cylinder B) :
    (f.mid g).loss h = (f.loss h + g.loss h) / 2 - f.loss g / 4 := by
  have he (x : B.X × Stream) :
      ((f.mid g).val x - h.val x) ^ 2 =
        (1 / 2) * ((f.val x - h.val x) ^ 2 + (g.val x - h.val x) ^ 2) -
        (1 / 4) * (f.val x - g.val x) ^ 2 := by
    simp only [mid]
    ring
  simp only [loss, he, B.total.sub, B.total.scale, B.total.add]
  ring

theorem mid_change (f g h k : Cylinder B) :
    dist (f.mid g) (h.mid k) ≤ dist f h + dist g k := by
  rw [dist_eq, dist_eq, dist_eq, ← B.total.add]
  refine B.total.mono (a := 0) (b := 1 + 1) (fun _ ↦ abs_nonneg _) (fun x ↦
    add_le_add (abs_le_one (f.mem x) (h.mem x)) (abs_le_one (g.mem x) (k.mem x))) ?_
  intro x
  simp only [mid, abs_le]
  constructor <;> linarith [le_abs_self (f.val x - h.val x), neg_le_abs (f.val x - h.val x),
    le_abs_self (g.val x - k.val x), neg_le_abs (g.val x - k.val x)]

end Cylinder
end
end TopologyByExample.InjectiveGroup
