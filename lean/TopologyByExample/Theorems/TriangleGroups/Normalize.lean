/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Representation
public import TopologyByExample.Theorems.TriangleGroups.Plane
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Normalization and perturbation on the upper sheet

A ray in the positive cone meets the upper sheet at a unique point.
Small perturbations of that point followed by normalization suffice
to avoid any given wall.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real Filter Topology

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

@[fun_prop] theorem continuous_act (w : t.W) : Continuous (t.act w) := by
  induction w using t.matrix.toCoxeterSystem.simple_induction_left with
  | one => rw [map_one]; exact continuous_id
  | mul_simple_left w i ih =>
    change Continuous (t.act (t.s i * w))
    rw [map_mul, act_s]
    have hc : Continuous (t.ref i) := by
      change Continuous (fun x ↦ t.ref i x)
      simp_rw [ref_eq]
      fun_prop
    exact hc.comp ih

/-- Scale a positive vector to have square one. -/
@[expose] def unit (x : Coord) := (√(t.form x x))⁻¹ • x

theorem unit_mem {x : Coord} (h : 0 < t.form x x) (k : 0 < t.height 0 x) :
    t.unit x ∈ t.sheet := by
  constructor
  · rw [unit, form_smul, form_smul', ← mul_assoc, ← mul_inv, ← sq, sq_sqrt h.le,
      inv_mul_cancel₀ h.ne']
  rw [unit, height_smul]
  exact mul_pos (inv_pos.mpr (sqrt_pos.mpr h)) k

theorem unit_eq {x : Coord} (h : x ∈ t.sheet) : t.unit x = x := by simp [unit, h.1]

theorem unit_apply (x : Coord) (i) : t.unit x i = (√(t.form x x))⁻¹ * x i := rfl

theorem act_unit (w : t.W) (x : Coord) : t.act w (t.unit x) = t.unit (t.act w x) := by
  rw [unit, unit, invariant, map_smul]

theorem continuousAt_unit {x} (h : 0 < t.form x x) : ContinuousAt t.unit x :=
  (t.continuous_quad.continuousAt.sqrt.inv₀ (sqrt_pos.mpr h).ne').smul continuousAt_id

/-- Any open patch of the sheet contains a point off the inverse image
of a prescribed wall. -/
theorem off_wall {U : Set Coord} (ho : IsOpen U) (h : (U ∩ t.sheet).Nonempty)
    (w : t.W) (i : Fin 3) :
    ∃ x ∈ U ∩ t.sheet, t.act w x i ≠ 0 := by
  obtain ⟨x, hU, hx⟩ := h
  by_cases he : t.act w x i = 0
  · let y (r : ℝ) := x + r • t.act w⁻¹ (axis i)
    have hy : Tendsto y (𝓝[>] 0) (𝓝 x) := by
      have hc : Continuous y := by unfold y; fun_prop
      simpa [y] using (hc.continuousWithinAt (x := 0) (s := Ioi 0)).tendsto
    have hu := (t.continuousAt_unit (pos_of_mem hx)).tendsto.comp hy
    rw [t.unit_eq hx] at hu
    have ha := ((t.continuous_quad.tendsto _).comp hy).eventually
      (lt_mem_nhds (pos_of_mem hx))
    have hb := (((t.continuous_height 0).tendsto _).comp hy).eventually (lt_mem_nhds hx.2)
    obtain ⟨r, hr, ha, hb, hr'⟩ := ((hu.eventually (ho.mem_nhds hU)).and
      (ha.and (hb.and (self_mem_nhdsWithin (a := 0) (s := Ioi (0 : ℝ)))))).exists
    refine ⟨_, ⟨hr, t.unit_mem (x := y r) ha hb⟩, ?_⟩
    change 0 < r at hr'
    change t.act w (t.unit (y r)) i ≠ 0
    rw [unit, map_smul, Pi.smul_apply, smul_eq_mul]
    apply mul_ne_zero (inv_ne_zero (sqrt_pos.mpr ha).ne')
    simp [y, he, hr'.ne']
  exact ⟨x, ⟨hU, hx⟩, he⟩

end Signature

end TopologyByExample.TriangleGroups
