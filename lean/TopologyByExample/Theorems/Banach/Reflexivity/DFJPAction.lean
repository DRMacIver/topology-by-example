/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.DFJPMap
public import TopologyByExample.Theorems.Banach.Rosenthal.StrongAction
public import TopologyByExample.Theorems.Banach.Reflexivity.DFJP
import TopologyByExample.Theorems.Banach.Reflexivity.LpContinuity

/-!
# Equivariant interpolation

An isometric action preserving a disk lifts to an isometric action on
the interpolation space. Each coordinate orbit is continuous and the
coordinate norms are bounded by those of the initial vector. Hence
the lifted action is strongly continuous. A topologically embedded
orbit in the disk remains embedded after interpolation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Topology

namespace TopologyByExample.Banach.StrongLinearAction

variable {G E : Type*} [Group G] [TopologicalSpace G]
  [NormedAddCommGroup E] [NormedSpace ℝ E] (π : StrongLinearAction G E)
  {W : BoundedDisk E} (h : ∀ g, MapsTo (π.act g) W.carrier W.carrier)

/-- The induced operator on a disk interpolation space. -/
def interpolationOp (g : G) : W.Interpolation →L[ℝ] W.Interpolation :=
  BoundedDisk.map (π.act g).toLinearMap (fun x ↦ ((π.act g).norm_map x).le) (h g)

theorem inclusion_interpolationOp (g : G) (x : W.Interpolation) :
    W.inclusion (π.interpolationOp h g x) = π.act g (W.inclusion x) :=
  BoundedDisk.inclusion_map _ _ _ _

theorem norm_interpolationOp_le (g : G) (x : W.Interpolation) :
    ‖π.interpolationOp h g x‖ ≤ ‖x‖ := BoundedDisk.norm_map_le _ _ _ _

theorem interpolationOp_mul (g k : G) (x : W.Interpolation) :
    π.interpolationOp h (g * k) x = π.interpolationOp h g (π.interpolationOp h k x) := by
  apply W.inclusion_injective
  simp only [inclusion_interpolationOp, π.mul_act]

theorem interpolationOp_one (x : W.Interpolation) : π.interpolationOp h 1 x = x := by
  apply W.inclusion_injective
  rw [inclusion_interpolationOp, π.one_act]

theorem norm_interpolationOp (g : G) (x : W.Interpolation) :
    ‖π.interpolationOp h g x‖ = ‖x‖ := by
  refine le_antisymm (π.norm_interpolationOp_le h g x) ?_
  have hh := π.norm_interpolationOp_le h g⁻¹ (π.interpolationOp h g x)
  rwa [← interpolationOp_mul, inv_mul_cancel, interpolationOp_one] at hh

theorem continuous_interpolationOp (x : W.Interpolation) :
    Continuous fun g ↦ π.interpolationOp h g x := by
  apply IsEmbedding.subtypeVal.continuous_iff.mpr
  refine continuous_lp_of_dominated (f := fun g ↦ (π.interpolationOp h g x).val)
    (by simp) ?_ (lp.memℓp x.val).norm ?_
  · intro n
    simp only [← W.stage_inclusion, π.inclusion_interpolationOp]
    exact (W.stage n).continuous.comp (π.continuous_act _)
  · intro g n
    exact BoundedDisk.norm_map_stage_le (π.act g).toLinearMap
      (fun y ↦ ((π.act g).norm_map y).le) (h g) x n

/-- The strongly continuous action on the interpolation space. -/
def interpolate : StrongLinearAction G W.Interpolation where
  act g := { (π.interpolationOp h g).toLinearMap with norm_map' := π.norm_interpolationOp h g }
  one_act := π.interpolationOp_one h
  mul_act := π.interpolationOp_mul h
  continuous_act := π.continuous_interpolationOp h

theorem inclusion_interpolate (g : G) (x : W.Interpolation) :
    W.inclusion ((π.interpolate h).act g x) = π.act g (W.inclusion x) :=
  π.inclusion_interpolationOp h g x

/-- An embedded orbit at a vector in the disk remains embedded. -/
theorem isEmbedding_interpolate_orbit {x : E} (hx : x ∈ W.carrier)
    (he : IsEmbedding fun g ↦ π.act g x) :
    IsEmbedding (fun g ↦ (π.interpolate h).act g (W.embed ⟨x, hx⟩)) := by
  refine IsEmbedding.of_comp ((π.interpolate h).continuous_act _) W.inclusion.continuous ?_
  simpa only [Function.comp_def, inclusion_interpolate, W.inclusion_embed] using he

end TopologyByExample.Banach.StrongLinearAction
