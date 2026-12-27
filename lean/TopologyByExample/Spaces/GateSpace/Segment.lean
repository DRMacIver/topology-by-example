/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Motion
import Mathlib.Analysis.Convex.Basic
import Mathlib.Tactic.Ring

/-!
# Segments towards a common height

Interpolate radius and height, holding the base fixed. At intermediate
centre height interpolate the labels as well. All positive labels were
positive at the starting point and one maximal label persists. At an
endpoint height the labels can instead stay fixed until they disappear.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace.Motion

open Gate

/-- Straight interpolation of two real coordinates. -/
def mix (a b : ℝ) (t : I) : ℝ := (1 - t) * a + t * b

theorem mix_mem {a b : ℝ} (ha : a ∈ Icc 0 1) (hb : b ∈ Icc 0 1) (t : I) :
    mix a b t ∈ Icc 0 1 :=
  convex_Icc _ _ ha hb (sub_nonneg.mpr t.property.2) t.property.1 (sub_add_cancel 1 (t : ℝ))

theorem mix_zero (a b : ℝ) : mix a b 0 = a := by simp [mix]

theorem mix_one (a b : ℝ) : mix a b 1 = b := by simp [mix]

theorem mix_self (a : ℝ) (t : I) : mix a a t = a := by simp [mix, ← add_mul]

theorem mix_le {a b : ℝ} (h : b ≤ a) (t : I) : mix a b t ≤ a := by
  calc
    _ ≤ mix a a t := add_le_add_right (mul_le_mul_of_nonneg_left h t.property.1) _
    _ = a := mix_self _ _

theorem mix_pos {a b : ℝ} (ha : 0 ≤ a) (h : 0 < b → 0 < a) {t : I}
    (ht : 0 < mix a b t) : 0 < a := by
  by_contra! h'
  exact ht.not_ge ((mix_le ((not_lt.mp (mt h h'.not_gt)).trans ha) t).trans h')

theorem mix_lt {a b : ℝ} (ha : a ≤ 1) (hb : b ≤ 1) (h : b < 1 → a < 1) {t : I}
    (ht : mix a b t < 1) : a < 1 := by
  by_contra! h'
  have he := le_antisymm ha h'
  have he' := le_antisymm hb (not_lt.mp (mt h h'.not_gt))
  rw [he, he', mix_self] at ht
  exact ht.false

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  [Nonempty B] {π : C(B, Parameters)} {x y : X π} {u : I}

/-- Label interpolation, suppressed when the final height is an endpoint. -/
def labels (x y : X π) (t : I) (i : ℕ) : ℝ :=
  if 0 < height x ∧ height x < 1 then mix ((raw y).w i) ((raw x).w i) t else (raw y).w i

omit [Nonempty B] in
theorem labels_mem (x y : X π) (t : I) (i : ℕ) : labels x y t i ∈ Icc 0 1 := by
  unfold labels
  split
  · exact mix_mem ((raw y).wt i) ((raw x).wt i) _
  exact (raw y).wt _

namespace Eligible

variable (e : Eligible x u y) {t : I}

include e in
theorem labels_pos {i : ℕ} (hi : 0 < labels x y t i) : 0 < (raw y).w i := by
  unfold labels at hi
  split at hi
  next h => exact mix_pos ((raw y).wt i).1 (e.support h.1 h.2 i) hi
  exact hi

include e in
theorem labels_max {i : ℕ} (hi : (raw y).w i = 1) : labels x y t i = 1 := by
  unfold labels
  split
  next h => rw [hi, e.maximal h.1 h.2 i hi, mix_self]
  exact hi

include e in
theorem source_pos (h : 0 < mix (height y) (height x) t) : 0 < height y :=
  mix_pos (height_mem y).1 e.pos h

include e in
theorem source_lt (h : mix (height y) (height x) t < 1) : height y < 1 :=
  mix_lt (height_mem y).2 (height_mem x).2 e.below h

/-- Raw coordinates during the move. -/
def segment (t : I) : Raw π where
  r := mix (radius y) (radius x * u) t
  h := mix (height y) (height x) t
  b := base y
  w := labels x y t
  rad := mix_mem (radius_mem y) ((raw x).scale u).rad t
  ht := mix_mem (height_mem y) (height_mem x) t
  wt := labels_mem x y t
  bound h := (mix_le e.lower _).trans (radius_bound y (e.source_lt h))
  full h h' := by
    obtain ⟨i, hi⟩ := (raw y).full (e.source_pos h) (e.source_lt h')
    exact ⟨i, e.labels_max hi⟩
  large h h' i hi := by
    obtain ⟨h₀, h₁⟩ := (raw y).large (e.source_pos h) (e.source_lt h') i (e.labels_pos hi)
    exact ⟨h₀, (mix_le e.lower _).trans h₁⟩
  pair h h' i j hij hi hj := (raw y).pair (e.source_pos h) (e.source_lt h') i j hij
    (e.labels_pos hi) (e.labels_pos hj)

theorem segment_zero : place (e.segment 0) = y := by
  refine Subtype.ext (Eq.trans ?_ (encode_raw y))
  change (e.segment 0).encode = (raw y).encode
  simp only [Raw.encode, segment, mix_zero, labels, ite_self]
  rfl

theorem segment_self (e : Eligible x u x) (t : I) :
    place (e.segment t) =
      scale x ⟨mix 1 u t, mix_mem (right_mem_Icc.mpr zero_le_one) u.property t⟩ := by
  have he : mix (radius x) (radius x * u) t = radius x * mix 1 u t := by
    unfold mix
    ring
  apply Subtype.ext
  simp only [place, Raw.encode, segment, he, mix_self, labels, ite_self, scale, Raw.scale]
  rfl

end Eligible

end TopologyByExample.GateSpace.Motion
