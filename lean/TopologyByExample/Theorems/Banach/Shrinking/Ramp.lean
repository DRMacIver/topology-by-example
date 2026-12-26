/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.FamilyInverse
public import Mathlib.Tactic.Linarith

/-!
# Strictly increasing radial changes

Adding a small multiple of the identity makes an increasing function
strictly increasing. Estimates in both directions will give continuity
at the centres of the disks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable (A : Type*) [TopologicalSpace A]

/-- A continuous family of nondecreasing functions, zero on the
first half of the interval and equal to one at the top. -/
structure Ramp where
  /-- Height at a given parameter and radius. -/
  u : A × I → ℝ
  cont : Continuous u
  mono : ∀ a, Monotone fun t ↦ u (a, t)
  zero : ∀ a (t : I), (t : ℝ) ≤ 1 / 2 → u (a, t) = 0
  one : ∀ a, u (a, 1) = 1

namespace Ramp

variable {A} (r : Ramp A) {α : A → ℝ}

theorem mem (a : A) (t : I) : r.u (a, t) ∈ I := by
  have hz := r.zero a 0 (by change (0 : ℝ) ≤ 1 / 2; norm_num)
  exact ⟨hz.ge.trans (r.mono a (unitInterval.nonneg' (t := t))),
    (r.mono a (show t ≤ 1 from t.property.2)).trans_eq (r.one a)⟩

theorem le_double (a : A) (t : I) : r.u (a, t) ≤ 2 * t := by
  rcases le_or_gt (t : ℝ) (1 / 2) with h | h
  · rw [r.zero a t h]
    linarith [t.property.1]
  linarith [(r.mem a t).2]

/-- Mix in the identity, with a coefficient depending on the parameter. -/
def blend (hα : ∀ a, 0 < α a ∧ α a ≤ 1) (p : A × I) : I :=
  ⟨α p.1 * p.2 + (1 - α p.1) * r.u p,
    let ha := (hα p.1).1.le
    let hb := sub_nonneg.mpr (hα p.1).2
    ⟨add_nonneg (mul_nonneg ha p.2.property.1) (mul_nonneg hb (r.mem p.1 p.2).1), by
      linarith [mul_le_of_le_one_right ha p.2.property.2,
        mul_le_of_le_one_right hb (r.mem p.1 p.2).2]⟩⟩

variable (hα : ∀ a, 0 < α a ∧ α a ≤ 1)

theorem continuous_blend (hc : Continuous α) : Continuous (r.blend hα) := by
  have := r.cont
  unfold blend
  fun_prop

theorem strictMono_blend (a : A) : StrictMono fun t ↦ r.blend hα (a, t) := by
  intro s t h
  exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left (show (s : ℝ) < t from h) (hα a).1)
    (mul_le_mul_of_nonneg_left (r.mono a h.le) (sub_nonneg.mpr (hα a).2))

theorem blend_zero (a : A) : r.blend hα (a, 0) = 0 := by
  apply Subtype.ext
  change α a * 0 + (1 - α a) * r.u (a, 0) = 0
  rw [r.zero a 0 (by change (0 : ℝ) ≤ 1 / 2; norm_num), mul_zero, mul_zero, add_zero]

theorem blend_one (a : A) : r.blend hα (a, 1) = 1 := by
  apply Subtype.ext
  change α a * 1 + (1 - α a) * r.u (a, 1) = 1
  rw [r.one, mul_one, mul_one, add_sub_cancel]

theorem bounds (a : A) (t : I) :
    α a * (t : ℝ) ≤ r.blend hα (a, t) ∧ (r.blend hα (a, t) : ℝ) ≤ 2 * t := by
  have ha := (hα a).1.le
  have hb := sub_nonneg.mpr (hα a).2
  refine ⟨le_add_of_nonneg_right (mul_nonneg hb (r.mem a t).1), ?_⟩
  change α a * t + (1 - α a) * r.u (a, t) ≤ _
  nlinarith [mul_le_mul_of_nonneg_left (r.le_double a t) hb, mul_nonneg ha t.property.1]

end Ramp

end TopologyByExample.Banach.Shrinking
