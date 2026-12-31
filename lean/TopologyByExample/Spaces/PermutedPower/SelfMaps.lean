/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.Cover
public import TopologyByExample.Spaces.PermutedPower.Complex
public import TopologyByExample.Theorems.FlatBundle.Projection
public import TopologyByExample.Theorems.AsphericalMaps.Factorization
public import TopologyByExample.Theorems.TriangleGroups.Wreath
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Homotopy classes of maps on the permuted power bundle

Resetting all fibre coordinates to the same point gives a map
factoring through the base. On the covering group this kills the
normal subgroup from the fibre and preserves the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open Letters (Gamma)

local notation "U" => PairedPlanes.Cover
local notation "M" => PairedPlanes.Space

/-- Projection onto the triangle fibre product manifold. -/
def projection : C(Space, M) := FlatBundle.projection PairedPlanes.covering

/-- The section marking every factor by the same chosen point. -/
def diagonal (m : M) : C(M, Space) :=
  FlatBundle.constantSection PairedPlanes.covering (fun _ : Fin 17 ↦ m) (fun _ ↦ rfl)

theorem projection_diagonal (m x : M) : projection (diagonal m x) = x :=
  FlatBundle.projection_constantSection PairedPlanes.covering _ _ x

private def reset (u : U) : C(Universal, Universal) :=
  ⟨fun z ↦ (z.1, fun _ ↦ u), continuous_fst.prodMk continuous_const⟩

private theorem reset_lifts (u : U) (z : Universal) :
    project (reset u z) = diagonal (PairedPlanes.project u) (projection (project z)) := by
  have h : projection (project z) = PairedPlanes.project z.1 :=
    FlatBundle.projection_apply PairedPlanes.covering (z.1, PairedPlanes.project ∘ z.2)
  rw [h]
  exact (FlatBundle.constantSection_apply PairedPlanes.covering
    (fun _ : Fin 17 ↦ PairedPlanes.project u) (fun _ ↦ rfl) z.1).symm

private theorem reset_action (u : U) (g : G) (z : Universal) :
    reset u (g • z) = (SemidirectProduct.inr g.right : G) • reset u z := by
  refine Prod.ext rfl (funext fun i ↦ ?_)
  exact (one_smul Gamma u).symm

/-- Every self-map is homotopic to the identity or to its own
restriction to any diagonal section composed with the projection. -/
theorem selfMap (m : M) (f : C(Space, Space)) :
    f.Homotopic (ContinuousMap.id Space) ∨ f.Homotopic ((f.comp (diagonal m)).comp projection) := by
  obtain ⟨u, rfl⟩ := PairedPlanes.covering.surjective m
  have := compact
  have := t2
  have := contractible
  have := locallyPathConnected
  refine CWComplexes.CoverComparison.selfMap covering
    ((diagonal (PairedPlanes.project u)).comp projection) (reset u)
    (fun g ↦ SemidirectProduct.inr g.right) (reset_lifts u) (reset_action u) ?_ f
  intro ψ
  exact (classify ψ).imp_right fun h g ↦ h _ _ rfl

assert_standard_axioms selfMap

end TopologyByExample.TriangleGroups.PermutedPower
