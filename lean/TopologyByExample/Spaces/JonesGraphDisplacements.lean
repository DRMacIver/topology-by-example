/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.UniformLimitsDeriv
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.ContinuousMap.BoundedCompactlySupported

/-!
# The complete space of skew displacements

Control the horizontal displacement, its derivative and both
changes of affine coefficients in the uniform norm. The derivative
relation is closed by uniform convergence of derivatives.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

/-- Bounded continuous real functions on the line. -/
abbrev BC := BoundedContinuousFunction ℝ ℝ

/-- Horizontal displacement and derivative, then changes to the
vertical multiplier and offset. -/
abbrev Data := (BC × BC) × (BC × BC)

/-- The derivative relation for horizontal displacements. -/
def displacements : Submodule ℝ Data where
  carrier := {p | ∀ x, HasDerivAt p.1.1 (p.1.2 x) x}
  zero_mem' := by
    intro x
    exact hasDerivAt_const x (0 : ℝ)
  add_mem' := by
    intro p q hp hq x
    exact (hp x).add (hq x)
  smul_mem' := by
    intro c p hp x
    exact (hp x).const_mul c

/-- A displacement with compatible horizontal derivative. -/
abbrev Displacement := ↥displacements

theorem closed_displacements : IsClosed (displacements : Set Data) := by
  apply isClosed_of_closure_subset
  intro p hp
  obtain ⟨f, hf, ht⟩ := mem_closure_iff_seq_limit.mp hp
  have h := BoundedContinuousFunction.tendsto_iff_tendstoUniformly.mp ht.fst_nhds.fst_nhds
  have h' := BoundedContinuousFunction.tendsto_iff_tendstoUniformly.mp ht.fst_nhds.snd_nhds
  exact fun x ↦ hasDerivAt_of_tendstoUniformly h' (Eventually.of_forall hf) h.tendsto_at x

instance : CompleteSpace Displacement :=
  completeSpace_coe_iff_isComplete.mpr closed_displacements.isComplete

/-- A draft reserves enough room to keep both the derivative and
the vertical multiplier strictly positive. -/
abbrev Draft := ↥(Metric.ball (0 : Displacement) (1 / 2))

namespace Draft

/-- Draft with zero displacement. -/
def start : Draft := ⟨0, Metric.mem_ball_self (half_pos one_pos)⟩

theorem bound (d : Draft) : ‖d.val‖ < 1 / 2 := by
  simpa [Metric.mem_ball] using d.property

/-- All sufficiently close displacements are drafts in the prescribed
neighbourhood. -/
theorem near {d : Draft} {U : Set Draft} (hu : U ∈ 𝓝 d) :
    ∀ᶠ p : Displacement in 𝓝 d.val, ∃ e ∈ U, e.val = p :=
  Metric.isOpen_ball.isOpenMap_subtypeVal.image_mem_nhds hu

end Draft

end

end TopologyByExample.JonesGraph
