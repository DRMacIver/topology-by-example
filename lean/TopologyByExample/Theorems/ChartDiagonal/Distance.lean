/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Interpolate
public import TopologyByExample.Theorems.NormalSurface.Collapse

/-!
# Translations constant on old rays

The distance to the collapsed image of a new ray vanishes precisely
on that ray. It gives a common parameter for both the slope of a shear
and the free translation used to meet closure requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface

/-- Distance to the point of the edge over `a`. -/
def gap (a : ℝ) (p : Point) := dist (collapse p) (a, (1 : ℝ))

variable {p : Point} {a : ℝ}

theorem gap_ray (hp : 0 ≤ p.y) : gap a p = dist p.x a := by
  rw [gap, edge hp, Prod.dist_eq]
  simp

theorem gap_pos (h : p.y < 0 ∨ p.x ≠ a) : 0 < gap a p := by
  apply dist_pos.mpr
  intro he
  rcases h with hy | hx
  · exact (show base.z p < 1 from base_mem.mpr hy).ne (congrArg Prod.snd he)
  exact hx (congrArg Prod.fst he)

/-- Extend a function of the positive distance by zero on the new ray. -/
def offset (a : ℝ) (F : C(Positive, ℝ)) (p : Point) :=
  if h : 0 < gap a p then F ⟨gap a p, h⟩ else 0

theorem offset_pos {d : Positive} (hd : gap a p = d.val) (F : C(Positive, ℝ)) :
    offset a F p = F d := by
  have h : 0 < gap a p := hd.symm ▸ d.property
  rw [offset, dite_eq_left h]
  exact congrArg F (Subtype.ext hd)

theorem offset_zero (h : gap a p = 0) (F : C(Positive, ℝ)) : offset a F p = 0 :=
  dite_eq_right (h ▸ lt_irrefl _)

-- The point topology varies with the plan used to construct the surface.
set_option linter.concreteInstances false
variable [TopologicalSpace Point]

theorem continuous_gap (hc : Continuous collapse) (a : ℝ) : Continuous (gap a) :=
  hc.dist continuous_const

theorem continuous_offset (hc : Continuous collapse) (a : ℝ) (F : C(Positive, ℝ)) :
    ContinuousOn (offset a F) {p | 0 < gap a p} := by
  apply continuousOn_iff_continuous_domRestrict.mpr
  let d (x : {p // 0 < gap a p}) : Positive := ⟨gap a x.val, x.property⟩
  have hd : Continuous d := ((continuous_gap hc a).comp continuous_subtypeVal).subtype_mk _
  have he : {p | 0 < gap a p}.domRestrict (offset a F) = F ∘ d := by
    funext x
    exact offset_pos (d := d x) rfl F
  rw [he]
  exact F.continuous.comp hd

end TopologyByExample.ChartDiagonal
