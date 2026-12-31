/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Collar

/-!
# A negative fixed set followed by a constant fixed point

Parametrize the open edge by the interval from zero to one. The negative
model runs along a path whose endpoints straddle a shorter interval.
The next positive model is the constant point q, which may be the right
endpoint itself. Interpolate from zero before the first crossing, between
the two crossings, and back to zero after q.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- Parameters of two successive crossings on an edge. -/
structure Crossing where
  /-- Path supporting the negative model. -/
  path : C(I, ℝ)
  /-- The path stays in the open edge. -/
  inside : ∀ u, path u ∈ Ioo (0 : ℝ) 1
  /-- Left endpoint of the shorter interval. -/
  l : ℝ
  /-- Right endpoint of that interval. -/
  r : ℝ
  /-- Position of the positive crossing. -/
  q : ℝ
  /-- Right end of the constant part. -/
  s : ℝ
  /-- Right end of the final interpolation. -/
  c : ℝ
  /-- The interval begins to the right of the path's initial value. -/
  left : path 0 < l
  /-- The interval has positive length. -/
  width : l < r
  /-- It ends to the left of the final value. -/
  right : r < path 1
  /-- The second crossing lies farther to the right. -/
  next : path 1 < q
  /-- The second crossing is in the closed edge. -/
  last : q ≤ 1
  /-- The constant part continues past q. -/
  flat : q < s
  /-- The final interpolation has positive length. -/
  tail : s < c

namespace Crossing

variable (A : Crossing)

theorem pos : 0 < A.path 0 := (A.inside _).1
theorem ordered : A.path 0 < A.path 1 := A.left.trans (A.width.trans A.right)
theorem qpos : 0 < A.q := (A.inside 1).1.trans A.next

/-- Open interval occupied by this crossing. -/
def zone : Set ℝ := Ioo (A.path 0) A.c

theorem mem_zone : A.q ∈ A.zone := ⟨A.ordered.trans A.next, A.flat.trans A.tail⟩

/-- Affine coordinate on the shorter interval. -/
def coord : C(ℝ, ℝ) := ⟨fun t ↦ (t - A.l) / (A.r - A.l), by fun_prop⟩

/-- The negative model. -/
def model : IntervalModel ℝ where
  path := A.path
  scalar := A.coord.comp A.path
  ends := Or.inr ⟨div_neg_of_neg_of_pos (sub_neg.mpr A.left) (sub_pos.mpr A.width),
    (one_lt_div (sub_pos.mpr A.width)).mpr (sub_lt_sub_right A.right _)⟩

theorem compatible : A.model.Compatible A.coord := fun _ ↦ rfl

theorem weight : A.model.weight = -1 := by
  have he : A.model.scalar 0 < 0 :=
    div_neg_of_neg_of_pos (sub_neg.mpr A.left) (sub_pos.mpr A.width)
  exact ite_eq_left he

theorem locus_subset : A.model.locus ⊆ Ioo A.l A.r := by
  intro x hx
  have h := A.compatible.mem hx
  have h' := sub_pos.mpr A.width
  exact ⟨sub_pos.mp ((div_pos_iff_of_pos_right h').mp h.1),
    (sub_lt_sub_iff_right _).mp ((div_lt_one h').mp h.2)⟩

theorem locus_zone : A.model.locus ⊆ A.zone := by
  intro x hx
  have h := A.locus_subset hx
  exact ⟨A.left.trans h.1, h.2.trans (A.right.trans (A.next.trans (A.flat.trans A.tail)))⟩

theorem before {x : ℝ} (hx : x ∈ A.model.locus) : x < A.q :=
  (A.locus_subset hx).2.trans (A.right.trans A.next)

/-- Start at zero, follow the path, then interpolate to the constant q. -/
def rise : C(ℝ, ℝ) :=
  ⟨fun t ↦ (1 - (ramp A.r (A.path 1) t : ℝ)) *
      ((ramp (A.path 0) A.l t : ℝ) * A.path (ramp A.l A.r t)) +
      (ramp A.r (A.path 1) t : ℝ) * A.q, by fun_prop⟩

/-- Both crossings, with the final return to zero. -/
def profile : C(ℝ, ℝ) :=
  ⟨fun t ↦ (1 - (ramp A.s A.c t : ℝ)) * A.rise t, by fun_prop⟩

theorem rise_end {t : ℝ} (ht : A.path 1 ≤ t) : A.rise t = A.q := by
  simp [rise, ramp_one A.right ht]

theorem profile_start {t : ℝ} (ht : t ≤ A.s) : A.profile t = A.rise t := by
  simp [profile, ramp_zero A.tail ht]

theorem profile_off {t : ℝ} (ht : t ∉ A.zone) : A.profile t = 0 := by
  by_cases h : t ≤ A.path 0
  · have hs := h.trans (A.ordered.trans (A.next.trans A.flat)).le
    rw [A.profile_start hs]
    simp [rise, ramp_zero A.left h, ramp_zero A.right (h.trans (A.left.trans A.width).le)]
  have hc : A.c ≤ t := le_of_not_gt fun hc ↦ ht ⟨lt_of_not_ge h, hc⟩
  simp [profile, ramp_one A.tail hc]

theorem profile_flat : ∀ᶠ t in 𝓝 A.q, A.profile t = A.q := by
  filter_upwards [lt_mem_nhds A.next, gt_mem_nhds A.flat] with t ht ht'
  exact (A.profile_start (le_of_lt ht')).trans (A.rise_end (le_of_lt ht))

end Crossing

end TopologyByExample.FixedPointIndex
