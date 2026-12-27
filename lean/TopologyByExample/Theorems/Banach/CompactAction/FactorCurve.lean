/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactAction.WordRepresentation
public import TopologyByExample.Theorems.Banach.CompactAction.WeakBallAction

/-!
# A continuous curve with prescribed weak limits of translates

Inside the weak unit ball, a radial segment in the distinguished direction
has translates converging pointwise to smaller segments in each coordinate
direction. We parametrize these segments on the real line, holding their
values constant outside the unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped InnerProductSpace

namespace TopologyByExample.Banach.EberleinFactor

open WeakUnitBall

/-- The space on which the word group acts. -/
abbrev X := WeakUnitBall H

/-- Restricted action of the word group. -/
def action (g : G) : X → X := act g.val

/-- A radius between 1/2 and 3/5. -/
def radius (t : ℝ) := 1 / 2 + (3 / 5 - 1 / 2) * max 0 (min 1 t)

/-- The radial parameter is continuous. -/
theorem continuous_radius : Continuous radius := by unfold radius; fun_prop

/-- The radial parameter lies in the prescribed interval. -/
theorem radius_mem (t : ℝ) : radius t ∈ Icc (1 / 2 : ℝ) (3 / 5) := by
  have h : max 0 (min 1 t) ≤ 1 := max_le zero_le_one (min_le_left _ _)
  unfold radius
  constructor <;> linarith [le_max_left (0 : ℝ) (min 1 t)]

/-- The radius can be recovered on the unit interval by affine rescaling. -/
theorem rescale_radius {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    max 0 ((radius t - 1 / 2) / (3 / 5 - 1 / 2)) = t := by
  rw [radius, min_eq_right ht.2, max_eq_right ht.1, add_sub_cancel_left,
    mul_div_cancel_left₀ _ (by norm_num), max_eq_right ht.1]

/-- A segment with norm between 5/6 and 1. -/
def source (t : ℝ) : X := point ((radius t / (3 / 5)) • root none) (by
  have h : 0 ≤ radius t := le_trans (by norm_num) (radius_mem t).1
  rw [norm_smul, norm_root, mul_one, Real.norm_of_nonneg (by positivity)]
  linarith [(radius_mem t).2])

/-- A segment with norm between 1/2 and 3/5 in direction i. -/
def target (i : I) (t : ℝ) : X := point (radius t • root (some i)) (by
  have h : 0 ≤ radius t := le_trans (by norm_num) (radius_mem t).1
  rw [norm_smul, norm_root, mul_one, Real.norm_of_nonneg h]
  linarith [(radius_mem t).2])

/-- Continuity of the original segment in the weak ball. -/
theorem continuous_source : Continuous source :=
  ((toWeakSpaceCLM ℝ H).continuous.comp
    ((continuous_radius.div_const (3 / 5)).smul continuous_const)).subtype_mk _

/-- The orbit of the original segment accumulates on every target segment. -/
theorem tendsto_source (i : I) (t : ℝ) :
    Tendsto (fun n ↦ action (letter i n) (source t)) atTop (𝓝 (target i t)) := by
  apply tendsto_of_inner
  intro w
  change Tendsto (fun n ↦ ⟪w, (letter i n).val ((radius t / (3 / 5)) • root none)⟫_ℝ)
    atTop (𝓝 ⟪w, radius t • root (some i)⟫_ℝ)
  simp only [map_smul, inner_smul_right]
  convert (inner_letter i w).const_mul (radius t / (3 / 5)) using 2
  ring

end TopologyByExample.Banach.EberleinFactor
