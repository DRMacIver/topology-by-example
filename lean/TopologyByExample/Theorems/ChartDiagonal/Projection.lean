/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Requests
public import TopologyByExample.Theorems.ChartDiagonal.Recover
public import TopologyByExample.Theorems.SparseTwin004
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Extending a real coordinate over the edge of a chart

Bound the last coordinate in the open unit interval, then multiply it
by the remaining distance in height to the top of the strip. The result
extends continuously by zero. The first coordinates record the collapsed
image and the chart height, so the full chart can be read back wherever
that height is below one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface

/-- An embedding of the real line in the unit interval. -/
def compress (r : ℝ) := ((SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).symm r).val

theorem compress_embedding : IsEmbedding compress :=
  IsEmbedding.subtypeVal.comp (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).symm.isEmbedding

theorem compress_mem (r : ℝ) : compress r ∈ Ioo (0 : ℝ) 1 :=
  ((SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).symm r).property

/-- Extend a bounded chart coordinate by scaling with a continuous weight. -/
theorem weighted {X : Type*} [TopologicalSpace X] {w u : X → ℝ} (hw : Continuous w)
    (hp : ∀ x, 0 ≤ w x) (hu : ContinuousOn u {x | 0 < w x}) :
    Continuous (fun x ↦ w x * compress (u x)) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  rcases (hp x).eq_or_lt with hz | hz
  · have hd : Tendsto w (𝓝 x) (𝓝 0) := hz.symm ▸ hw.continuousAt
    change Tendsto _ _ (𝓝 (w x * _))
    rw [← hz, zero_mul]
    exact squeeze_zero (fun y ↦ mul_nonneg (hp y) (compress_mem _).1.le)
      (fun y ↦ mul_le_of_le_one_right (hp y) (compress_mem _).2.le) hd
  exact hw.continuousAt.mul (compress_embedding.continuous.continuousAt.comp
    (hu.continuousAt ((isOpen_lt continuous_const hw).mem_nhds hz)))

/-- The finite-dimensional observation associated to a translated chart. -/
def projection (f : Chart) (g : Point → ℝ) (p : Total Point) :=
  ((collapse p.base, f.z p.base),
    (1 - f.z p.base) * compress (p.label + g p.base))

/-- The inverse calculation is needed only on the open strip. -/
def decode (z : ((ℝ × ℝ) × ℝ) × ℝ) := ((z.1.1.1, z.1.2), z.2 / (1 - z.1.2))

variable {f : Chart} {g : Point → ℝ} {p : Total Point}

theorem projection_late (h : p.base ∉ f.domain) :
    projection f g p = ((collapse p.base, 1), 0) := by
  have he := (f.bound p.base).antisymm (le_of_not_gt h)
  rw [projection, he, sub_self, zero_mul]

theorem decode_projection (h : p.base ∈ f.domain) :
    decode (projection f g p) = (f.coord p.base, compress (p.label + g p.base)) := by
  exact Prod.ext rfl (mul_div_cancel_left₀ _ (sub_pos.mpr h).ne')

-- The lifted topology depends on the chosen translations.
set_option linter.concreteInstances false
variable [TopologicalSpace (Total Point)]

/-- The finite projection detects closure at every point of the chart. -/
theorem projection_early
    (he : IsEmbedding (coords f g ∘ (Subtype.val : (Total.base ⁻¹' f.domain) → Total Point)))
    (hp : p.base ∈ f.domain) {A : Set (Total Point)}
    (hc : projection f g p ∈ closure (projection f g '' A)) : p ∈ closure A := by
  let V := {z : ((ℝ × ℝ) × ℝ) × ℝ | z.1.2 < 1}
  have hv : IsOpen V := isOpen_lt continuous_fst.snd continuous_const
  have hd : ContinuousAt decode (projection f g p) :=
    (continuous_fst.fst.fst.prodMk continuous_fst.snd).continuousAt.prodMk
      (continuous_snd.continuousAt.div
        (continuous_const.sub continuous_fst.snd).continuousAt (sub_pos.mpr hp).ne')
  let q := Prod.map (id : ℝ × ℝ → ℝ × ℝ) compress ∘ coords f g
  have hq : IsEmbedding (q ∘ (Subtype.val : (Total.base ⁻¹' f.domain) → Total Point)) :=
    (IsEmbedding.id.prodMap compress_embedding).comp he
  exact recover hq hv (fun _ h ↦ ⟨h, decode_projection h⟩) hp hd hc

end TopologyByExample.ChartDiagonal
