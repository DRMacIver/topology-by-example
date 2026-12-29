/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChartLines
public import Mathlib.Topology.Algebra.Module.Equiv.Basic
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Topology.MetricSpace.Bounded

/-!
# Rescaling chart lines

A linear change of coordinates carries lines to lines. Rescaling
the coordinates then puts any compact part of a finite union of
lines into the open unit cube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A linear image of a set lying on finitely many lines lies on
finitely many lines. -/
theorem OnLines.linear_image {G : Set E} (hg : OnLines G) (l : E →ₗ[ℝ] F) :
    OnLines (l '' G) := by
  obtain ⟨S, hs, he⟩ := hg
  refine ⟨_, hs.image (Prod.map l l), ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨p, hp, t, rfl⟩ := he x hx
  exact ⟨_, mem_image_of_mem _ hp, t, by rw [map_add, map_smul]; rfl⟩

variable {m : ℕ} {P X : Type} [TopologicalSpace P] [CompactSpace P] [TopologicalSpace X]
local notation "V" => (Fin m → ℝ)

/-- Linear coordinates containing a compact parametrised embedding
on finitely many lines suffice for the chart line condition. -/
theorem OnChartLines.of_linear_chart (j : E ≃L[ℝ] V) {e : E → X} (he : IsOpenEmbedding e)
    {a : P → E} (ha : Continuous a) (hi : Function.Injective a) (hl : OnLines (range a)) :
    OnChartLines m (e ∘ a) := by
  obtain ⟨r, hr, hs⟩ :=
    (isCompact_range (j.continuous.comp ha)).isBounded.subset_ball_lt 0 0
  let d : V ≃ₜ V := Homeomorph.smulOfNeZero r⁻¹ (inv_ne_zero hr.ne')
  let l : E →ₗ[ℝ] V := r⁻¹ • j.toLinearEquiv.toLinearMap
  let g := j.toHomeomorph.trans d
  refine ⟨e ∘ g.symm, g ∘ a, he.comp g.symm.isOpenEmbedding,
    (g.continuous.comp ha).isClosedEmbedding (g.injective.comp hi), ?_, fun x ↦ ⟨?_, ?_⟩⟩
  · rw [range_comp]
    exact hl.linear_image l
  · change ‖r⁻¹ • j (a x)‖ < 1
    rw [norm_smul, Real.norm_of_nonneg (inv_pos.mpr hr).le, inv_mul_lt_iff₀ hr, mul_one]
    exact mem_ball_zero_iff.mp (hs (mem_range_self x))
  · exact congrArg e (g.symm_apply_apply _)

end TopologyByExample.FixedPointIndex
