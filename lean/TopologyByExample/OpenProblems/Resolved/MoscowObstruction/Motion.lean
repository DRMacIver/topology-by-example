/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Resolved.IsometryGroup
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Tactic

/-!
# Isometries of a space of continuous functions

Use the pointwise topology from Deklan Webster's isometry group construction. The proof of
`motion_limit` is adapted from the continuity of inversion in Lucas Wiman's solution of
TBE-OP-1142 (`Theorems/Consolidated/GeneralLayer032.lean`), whose proof was written by Codex
(OpenAI's AI model) and whose file was written by Claude (Anthropic's AI model) working under
their direction. Translations and changes of variable both act by isometries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MoscowObstruction

section Pointwise

variable {E : Type} [MetricSpace E]

/-- The pointwise topology on isometries and their inverses. -/
scoped instance motionTopology : TopologicalSpace (E ≃ᵢ E) := IsometryGroup.pointwise

scoped instance motionHausdorff : T2Space (E ≃ᵢ E) := IsometryGroup.t2Space

scoped instance motionGroup : IsTopologicalGroup (E ≃ᵢ E) := IsometryGroup.isTopologicalGroup

theorem eval_cont (x : E) : Continuous fun g : E ≃ᵢ E ↦ g x :=
  IsometryGroup.continuous_eval x

/-- Convergence to the identity automatically includes convergence of the inverses. -/
theorem motion_limit {I : Type} {l : Filter I} {u : I → E ≃ᵢ E}
    (h : ∀ x, Tendsto (fun i ↦ u i x) l (𝓝 x)) : Tendsto u l (𝓝 1) := by
  apply IsometryGroup.isClosedEmbedding_pair.isEmbedding.tendsto_nhds_iff.mpr
  refine (tendsto_pi_nhds.mpr h).prodMk_nhds (tendsto_pi_nhds.mpr fun x ↦ ?_)
  change Tendsto (fun i ↦ (u i).symm x) l (𝓝 x)
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  filter_upwards [Metric.tendsto_nhds.mp (h x) ε hε] with i hi
  rwa [← (u i).dist_eq, IsometryEquiv.apply_symm_apply, dist_comm]

end Pointwise

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y]

/-- The full isometry group of the real function space. -/
abbrev Motion (Y : Type) [TopologicalSpace Y] [CompactSpace Y] :=
  C(Y, ℝ) ≃ᵢ C(Y, ℝ)

/-- Translate by a continuous function. -/
def tr (f : C(Y, ℝ)) : Motion Y where
  toEquiv := Equiv.addLeft f
  isometry_toFun := Isometry.of_dist_eq fun x y ↦ dist_add_left f x y

theorem tr_cont : Continuous (tr (Y := Y)) := by
  apply IsometryGroup.isClosedEmbedding_pair.isInducing.continuous_iff.mpr
  exact (continuous_pi fun x ↦ (continuous_id.add continuous_const :
    Continuous fun f : C(Y, ℝ) ↦ f + x)).prodMk (continuous_pi fun x ↦
      (continuous_id.neg.add continuous_const : Continuous fun f : C(Y, ℝ) ↦ -f + x))

@[simp] theorem tr_zero : tr (0 : C(Y, ℝ)) = 1 := by
  apply IsometryEquiv.ext
  intro x
  exact zero_add x

theorem tr_sub (f g : C(Y, ℝ)) : (tr f)⁻¹ * tr g = tr (g - f) := by
  apply IsometryEquiv.ext
  intro x
  change -f + (g + x) = g - f + x
  abel

theorem pre_dist (e : Y ≃ₜ Y) (f g : C(Y, ℝ)) :
    dist (f.comp e.toContinuousMap) (g.comp e.toContinuousMap) = dist f g := by
  apply le_antisymm
  · exact (ContinuousMap.dist_le dist_nonneg).mpr
      fun x ↦ ContinuousMap.dist_apply_le_dist (e x)
  · apply (ContinuousMap.dist_le dist_nonneg).mpr
    intro x
    obtain ⟨x, rfl⟩ := e.surjective x
    exact ContinuousMap.dist_apply_le_dist (f := f.comp e.toContinuousMap)
      (g := g.comp e.toContinuousMap) x

/-- Precomposition is an isometry for the uniform metric. -/
def pre (e : Y ≃ₜ Y) : Motion Y where
  toFun f := f.comp e.toContinuousMap
  invFun f := f.comp e.symm.toContinuousMap
  left_inv f := by ext x; simp
  right_inv f := by ext x; simp
  isometry_toFun := Isometry.of_dist_eq (pre_dist e)

theorem pre_tr (e : Y ≃ₜ Y) (f : C(Y, ℝ)) :
    pre e * tr f = tr (f.comp e.toContinuousMap) * pre e := by
  apply IsometryEquiv.ext
  intro x
  rfl

/-- Convergence to the identity even when the input also varies. -/
def Approaches {I Y : Type} [TopologicalSpace Y] (l : Filter I) (e : I → Y ≃ₜ Y) :=
  ∀ y : Y, Tendsto (fun z : I × Y ↦ e z.1 z.2) (l ×ˢ 𝓝 y) (𝓝 y)

theorem Approaches.motion {I : Type} {l : Filter I} {e : I → Y ≃ₜ Y}
    (h : Approaches l e) : Tendsto (fun i ↦ pre (e i)) l (𝓝 1) := by
  refine motion_limit fun f ↦ ?_
  change Tendsto (fun i ↦ f.comp (e i).toContinuousMap) l (𝓝 f)
  rw [ContinuousMap.tendsto_iff_tendstoLocallyUniformly,
    tendstoLocallyUniformly_iff_forall_tendsto]
  intro y
  have hf := f.continuous.tendsto y
  exact ((hf.comp tendsto_snd).prodMk_nhds (hf.comp (h y))).mono_right (nhds_le_uniformity _)

end TopologyByExample.OpenProblems.Resolved.MoscowObstruction
