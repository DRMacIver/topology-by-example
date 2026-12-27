/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionBasic
import all TopologyByExample.Theorems.Consolidated.Sweep30Part02

/-!
# Functions supported in vertical sectors

A continuous function of the slope, vanishing outside a bounded
interval, gives a continuous function that vanishes on every other
boundary component.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open OpenProblems.Solutions.Sweep30E1 PruferHalf

/-- The tent map of height one supported on [-1,1]. -/
def tent (s : ℝ) := max 0 (1 - |s|)

private theorem continuous_tent : Continuous tent :=
  continuous_const.max (continuous_const.sub continuous_id.abs)

/-- The tent map of the slope at one centre in the full Prüfer plane. -/
def cone (a : ℝ) : PruferHalf → ℝ
  | .upper x t _ => tent ((x - a) / t)
  | .bdy b s => if b = a then tent s else 0

private theorem cone_center (a : ℝ) :
    cone a ∘ chart a = fun p : Pruefer.Half ↦ tent p.1 := by
  funext p
  by_cases h : 0 < p.2.val
  · simp [chart, h, cone, h.ne']
  simp [chart, h, cone]

private theorem cone_zero {a b : ℝ} (hb : b ≠ a) {p : Pruefer.Half}
    (h : p.2.val < |b + p.1 * p.2.val - a|) : cone a (chart b p) = 0 := by
  by_cases hp : 0 < p.2.val
  · simp only [chart, dite_eq_left hp, cone, tent, abs_div, abs_of_pos hp]
    exact max_eq_left (sub_nonpos.mpr ((one_le_div hp).mpr h.le))
  simp [chart, hp, cone, hb]

private theorem cone_other {a b : ℝ} (hb : b ≠ a) :
    Continuous (cone a ∘ chart b) := by
  let y (p : Pruefer.Half) := p.2.val
  let d (p : Pruefer.Half) := b + p.1 * y p - a
  have hy : Continuous y := continuous_subtypeVal.comp continuous_snd
  have hd : Continuous d :=
    (continuous_const.add (continuous_fst.mul hy)).sub continuous_const
  apply continuous_iff_continuousAt.mpr
  intro p
  by_cases h : 0 < y p
  · have hc := continuous_tent.continuousAt.comp (hd.continuousAt.div hy.continuousAt h.ne')
    refine hc.congr_of_eventuallyEq ?_
    filter_upwards [hy.continuousAt.eventually_const_lt h] with z hz
    simp only [Function.comp_apply, chart, show 0 < z.2.val from hz, ↓reduceDIte, cone]
    rfl
  have he : y p = 0 := le_antisymm (not_lt.mp h) p.2.property
  have hl : y p < |d p| := by
    simp only [d, he, mul_zero, add_zero]
    exact abs_pos.mpr (sub_ne_zero.mpr hb)
  refine (continuousAt_const (y := (0 : ℝ))).congr_of_eventuallyEq ?_
  filter_upwards [hy.continuousAt.eventually_lt hd.abs.continuousAt hl] with z hz
  exact cone_zero hb hz

theorem continuous_cone (a : ℝ) : Continuous (cone a) := by
  apply continuous_def.mpr
  intro U hu b
  change IsOpen ((cone a ∘ chart b) ⁻¹' U)
  by_cases hb : b = a
  · rw [hb, cone_center]
    exact hu.preimage (continuous_tent.comp continuous_fst)
  exact hu.preimage (cone_other hb)

/-- At centre a, the function peaks at slope zero and vanishes
outside the sector of slopes between -1 and 1. -/
def peak (A : Set ℝ) (a : ℝ) : Space A :=
  ⟨⟨cone a ∘ Subtype.val, (continuous_cone a).comp continuous_subtypeVal⟩⟩

theorem peak_edge {A : Set ℝ} (a : ℝ) (b : A) :
    (peak A a).toFun (Pruefer.edge b 0) = if b.val = a then 1 else 0 := by
  change (if b.val = a then tent 0 else 0) = _
  simp [tent]

theorem continuous_parameter (A : Set ℝ) (x : Pruefer.Upper) :
    Continuous fun a : ℝ ↦ (peak A a).toFun (Pruefer.sky A x) :=
  continuous_tent.comp
    (((continuous_const (y := x.1 * x.2.val)).sub continuous_id).div_const x.2.val)

end TopologyByExample.PrueferFunction
