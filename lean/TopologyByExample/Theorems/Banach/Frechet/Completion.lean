/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Completion
public import Mathlib.Analysis.Normed.Module.Seminorm.Basic
import Mathlib.Topology.DenseEmbedding

/-!
# Banach spaces associated with real seminorms

Completion also divides out the null space. An inequality of seminorms
produces a canonical contraction of the associated Banach spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology UniformSpace TopologicalSpace

namespace TopologyByExample.Banach.Frechet

variable {X : Type*} [AddCommGroup X] [Module ℝ X]

/-- A copy of X with the pseudometric associated with a single seminorm. -/
def Model (_ : Seminorm ℝ X) := X

instance (p : Seminorm ℝ X) : SeminormedAddCommGroup (Model p) :=
  p.toAddGroupSeminorm.toSeminormedAddCommGroup

instance (p : Seminorm ℝ X) : NormedSpace ℝ (Model p) where
  toModule := inferInstanceAs (Module ℝ X)
  norm_smul_le a x := (map_smul_eq_mul p a x).le

/-- The Banach space associated with a seminorm. -/
abbrev Level (p : Seminorm ℝ X) := Completion (Model p)

/-- Canonical linear map into the separated completion. -/
def project (p : Seminorm ℝ X) : X →ₗ[ℝ] Level p :=
  (Completion.toComplₗᵢ : Model p →ₗᵢ[ℝ] Level p).toLinearMap

theorem norm_project (p : Seminorm ℝ X) (x : X) : ‖project p x‖ = p x :=
  Completion.norm_coe (E := Model p) x

theorem dense_project (p : Seminorm ℝ X) : DenseRange (project p) :=
  Completion.denseRange_coe (α := Model p)

theorem continuous_project [TopologicalSpace X] [IsTopologicalAddGroup X]
    {p : Seminorm ℝ X} (hp : Continuous p) : Continuous (project p) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have hc : Continuous fun y ↦ p (y - x) := hp.comp (continuous_id.sub continuous_const)
  filter_upwards [hc.continuousAt (gt_mem_nhds (show p (x - x) < ε by simpa))] with y hy
  rwa [dist_eq_norm, ← map_sub, norm_project]

theorem separable_level [TopologicalSpace X] [IsTopologicalAddGroup X] [SeparableSpace X]
    {p : Seminorm ℝ X} (hp : Continuous p) : SeparableSpace (Level p) :=
  (dense_project p).separableSpace (continuous_project hp)

variable {p q : Seminorm ℝ X}

/-- The identity factors through the seminorms in the direction from
the stronger seminorm to the weaker one. -/
def compareModels (h : p ≤ q) : Model q →L[ℝ] Model p :=
  LinearMap.mkContinuous
    ({ toFun := fun x ↦ x
       map_add' := fun _ _ ↦ rfl
       map_smul' := fun _ _ ↦ rfl } : Model q →ₗ[ℝ] Model p)
    1 (fun x ↦ (h x).trans_eq (one_mul (q x)).symm)

/-- Extend a comparison map to the Banach completions. -/
def link (h : p ≤ q) : Level q →L[ℝ] Level p := (compareModels h).completion

theorem link_project (h : p ≤ q) (x : X) : link h (project q x) = project p x :=
  ContinuousLinearMap.completion_apply_coe (compareModels h) x

theorem dense_link (h : p ≤ q) : DenseRange (link h) := by
  have he : link h ∘ project q = project p := funext (link_project h)
  exact DenseRange.of_comp (g := project q) (he.symm ▸ dense_project p)

theorem norm_link_le (h : p ≤ q) (y : Level q) : ‖link h y‖ ≤ ‖y‖ := by
  refine (dense_project q).induction_on y
    (isClosed_le (link h).continuous.norm continuous_norm) fun x ↦ ?_
  rw [link_project, norm_project, norm_project]
  exact h x

theorem link_lipschitz (h : p ≤ q) : LipschitzWith 1 (link h) := by
  refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
  rw [NNReal.coe_one, one_mul, dist_eq_norm, dist_eq_norm, ← map_sub]
  exact norm_link_le h _

end TopologyByExample.Banach.Frechet
