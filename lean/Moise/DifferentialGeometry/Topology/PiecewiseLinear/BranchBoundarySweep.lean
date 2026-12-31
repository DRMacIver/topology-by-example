/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Keep only the composition lemma for PL maps.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 DifferentialGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: DifferentialGeometry contributors
-/
module

public import DifferentialGeometry.Topology.PiecewiseLinear.Manifold
public import DifferentialGeometry.Topology.PiecewiseLinear.PolyhedralManifoldTopology

public section

open Set Topology

namespace DifferentialGeometry.Topology.PiecewiseLinear

universe u

theorem isPLOn_comp_isPiecewiseAffineOn_of_mapsTo {n m p : ℕ} {N : Type u} [TopologicalSpace N]
    [ChartedSpace (EuclideanSpace ℝ (Fin m)) N]
    {f : EuclideanSpace ℝ (Fin n) → N}
    {μ : EuclideanSpace ℝ (Fin p) → EuclideanSpace ℝ (Fin n)}
    {R : Set (EuclideanSpace ℝ (Fin n))} {S : Set (EuclideanSpace ℝ (Fin p))}
    (hf : IsPLOn n m f R) (hμ : IsPiecewiseAffineOn μ S) (hmap : MapsTo μ S R) :
    IsPLOn p m (f ∘ μ) S := by
  intro x hx
  have hfx :=
    (StructureGroupoid.liftPropWithinAt_self_source).mp (hf (μ x) (hmap hx))
  apply (StructureGroupoid.liftPropWithinAt_self_source).mpr
  refine ⟨hfx.1.comp (hμ x hx).continuousWithinAt hmap, ?_⟩
  have hcomp := hfx.2.comp (hμ x hx)
  have hSR : S ∩ μ ⁻¹' R = S := inter_eq_left.mpr hmap
  rw [hSR] at hcomp
  exact IsPiecewiseAffineWithinAt.congr hcomp fun _ _ => rfl

end DifferentialGeometry.Topology.PiecewiseLinear
