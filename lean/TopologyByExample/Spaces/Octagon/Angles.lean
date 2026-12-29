/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.EdgeMaps
public import Mathlib.Topology.Covering.AddCircle

/-!
# Angular coordinates on the two-edge circle

Measure angles in turns, with one vertex at zero and the other at half
a turn. The two edges travel from the first vertex to the second in
opposite directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Parallel Bridge

/-- Angles modulo a full turn. -/
abbrev Turn := AddCircle (1 : ℝ)

/-- Wrap the real line around the circle. -/
def wrap : C(ℝ, Turn) := ⟨(↑), AddCircle.continuous_mk' _⟩

@[simp] theorem wrap_zero : wrap 0 = 0 := AddCircle.coe_zero 1
@[simp] theorem wrap_one : wrap 1 = 0 := AddCircle.coe_period _
theorem wrap_add (x y : ℝ) : wrap (x + y) = wrap x + wrap y := AddCircle.coe_add 1 x y
theorem wrap_sub (x y : ℝ) : wrap (x - y) = wrap x - wrap y := AddCircle.coe_sub 1 x y
@[simp] theorem wrap_neg (x : ℝ) : wrap (-x) = -wrap x := AddCircle.coe_neg 1

@[simp]
theorem wrap_int (n : ℤ) : wrap n = 0 :=
  (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨n, by simp⟩

@[simp]
theorem wrap_nat (n : ℕ) : wrap n = 0 :=
  (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨n, by simp⟩

theorem wrap_inj {x y : ℝ} (hx : x ∈ Ico 0 1) (hy : y ∈ Ico 0 1)
    (h : wrap x = wrap y) : x = y :=
  AddCircle.injOn_coe_Ico (1 : ℝ) 0 (by simpa using hx) (by simpa using hy) h

theorem wrap_surj (x : Turn) : ∃ t ∈ Ico (0 : ℝ) 1, wrap t = x :=
  AddCircle.eq_coe_Ico x

/-- Half a turn. -/
def half : Turn := wrap (1 / 2)

@[simp]
theorem neg_half : -half = half := by
  rw [half, ← wrap_neg, show -(1 / 2 : ℝ) = 1 / 2 - 1 by norm_num, wrap_sub, wrap_one, sub_zero]

theorem half_ne_zero : half ≠ 0 := by
  intro h
  have := wrap_inj (x := 1 / 2) (y := 0) (by norm_num) (by norm_num)
    (h.trans wrap_zero.symm)
  norm_num at this

/-- Counterclockwise semicircle. -/
def positive : Path (0 : Turn) half where
  toFun t := wrap (t.val / 2)
  continuous_toFun := by fun_prop
  source' := by simp
  target' := rfl

/-- Clockwise semicircle. -/
def negative : Path (0 : Turn) half where
  toFun t := -wrap (t.val / 2)
  continuous_toFun := by fun_prop
  source' := by simp
  target' := neg_half

/-- Angular coordinate on the graph with two edges. -/
def angleMap : C(Loop, Turn) := pair positive negative

theorem angle_false (t : I) : angleMap (edge Bool false t) = wrap (t.val / 2) :=
  pair_false _ _ _

theorem angle_true (t : I) : angleMap (edge Bool true t) = -wrap (t.val / 2) :=
  pair_true _ _ _

theorem half_injective {t s : I} (h : wrap (t.val / 2) = wrap (s.val / 2)) : t = s := by
  have mem (u : I) : u.val / 2 ∈ Ico (0 : ℝ) 1 := by
    constructor <;> linarith [u.property.1, u.property.2]
  exact Subtype.ext (by linarith [wrap_inj (mem t) (mem s) h])

theorem opposite {t s : I} (h : wrap (t.val / 2) = -wrap (s.val / 2)) :
    edge Bool false t = edge Bool true s := by
  have hs : wrap (t.val / 2 + s.val / 2) = 0 := by rw [wrap_add, h, neg_add_cancel]
  have h₀ := t.property.1
  have h₁ := t.property.2
  have h₂ := s.property.1
  have h₃ := s.property.2
  by_cases hu : t.val / 2 + s.val / 2 < 1
  · have hz := wrap_inj ⟨by linarith, hu⟩ (show (0 : ℝ) ∈ Ico 0 1 by simp)
      (hs.trans wrap_zero.symm)
    have ht : t = 0 := Subtype.ext (show t.val = 0 by linarith)
    have hv : s = 0 := Subtype.ext (show s.val = 0 by linarith)
    rw [ht, hv, edge_zero, edge_zero]
  have ht : t = 1 := Subtype.ext (show t.val = 1 by linarith)
  have hv : s = 1 := Subtype.ext (show s.val = 1 by linarith)
  rw [ht, hv, edge_one, edge_one]

theorem angle_bijective : Bijective angleMap := by
  constructor
  · intro x y h
    obtain ⟨i, t, rfl⟩ := cases_edge Bool x
    obtain ⟨j, s, rfl⟩ := cases_edge Bool y
    cases i <;> cases j
    · rw [angle_false, angle_false] at h
      rw [half_injective h]
    · rw [angle_false, angle_true] at h
      exact opposite h
    · rw [angle_true, angle_false] at h
      exact (opposite h.symm).symm
    rw [angle_true, angle_true, neg_inj] at h
    rw [half_injective h]
  intro x
  obtain ⟨t, ⟨h₀, h₁⟩, rfl⟩ := wrap_surj x
  by_cases ht : t ≤ 1 / 2
  · let s : I := ⟨2 * t, by constructor <;> linarith⟩
    exact ⟨edge Bool false s, (angle_false s).trans (congrArg wrap (show 2 * t / 2 = t by ring))⟩
  let s : I := ⟨2 * (1 - t), by constructor <;> linarith⟩
  refine ⟨edge Bool true s, ?_⟩
  rw [angle_true, show s.val / 2 = 1 - t by change 2 * _ / 2 = _; ring,
    wrap_sub, wrap_one, zero_sub, neg_neg]

/-- Identify the two-edge circle with real angles modulo one turn. -/
def angle : Loop ≃ₜ Turn :=
  (Equiv.ofBijective angleMap angle_bijective).toHomeomorphOfContinuousClosed
    angleMap.continuous angleMap.continuous.isClosedMap

@[simp] theorem angle_first : angle (left ()) = 0 := rfl
@[simp] theorem angle_last : angle (right ()) = half := rfl

@[simp]
theorem angle_edge_false (t : I) : angle (edge Bool false t) = wrap (t.val / 2) := angle_false t

@[simp]
theorem angle_edge_true (t : I) : angle (edge Bool true t) = -wrap (t.val / 2) := angle_true t

end TopologyByExample.CWOctagon
