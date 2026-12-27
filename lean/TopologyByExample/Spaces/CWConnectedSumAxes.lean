/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactParacompactTransfers
public import TopologyByExample.Spaces.CWConnectedSumSphere
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

/-!
# The two coordinate spheres as a wedge

Place the higher-dimensional sphere first in the wedge, so inclusion of
the second summand gives the fundamental group when the first is simply
connected. Both sphere inclusions admit the indicated projections as
retractions in the original product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped RealInnerProductSpace

namespace TopologyByExample

/-- Reflection in the hyperplane perpendicular to the difference carries
one point of a sphere to any other. -/
theorem euclSphere_homogeneous (n : ℕ) : HomogeneousSpace (EuclSphere n) := by
  refine ⟨fun x y ↦ ?_⟩
  let e := (ℝ ∙ (x.val - y.val))ᗮ.reflection
  have h : ‖x.val‖ = ‖y.val‖ :=
    (mem_sphere_zero_iff_norm.mp x.property).trans (mem_sphere_zero_iff_norm.mp y.property).symm
  have hs (z : EuclideanSpace ℝ (Fin (n + 1))) :
      z ∈ sphere 0 1 ↔ e.toHomeomorph z ∈ sphere 0 1 := by
    change z ∈ sphere 0 1 ↔ e z ∈ sphere 0 1
    rw [mem_sphere_zero_iff_norm, mem_sphere_zero_iff_norm, e.norm_map]
  exact ⟨e.toHomeomorph.subtype hs, Subtype.ext (Submodule.reflection_sub h)⟩

namespace CWConnectedSum

open CWManifolds WedgeAt

variable (m n : ℕ)

/-- The wedge of the two spheres in the product, with the second factor
listed first. -/
abbrev SphereWedge :=
  WedgeAt (EuclSphere n) (EuclSphere m) (euclSphereSouthPole n) (euclSphereSouthPole m)

/-- Every point of the wedge comes from one of the two spheres. -/
theorem cases_wedge (x : SphereWedge m n) :
    (∃ u, inl u = x) ∨ ∃ v, inr v = x :=
  show x ∈ range inl ∪ range inr by rw [WedgeAt.range_inl_union_range_inr]; trivial

/-- Embed the sphere wedge by its two retractions. -/
def intoAxes (x : SphereWedge m n) : axes m n :=
  ⟨(retractRight x, retractLeft x), by
    rcases cases_wedge m n x with ⟨u, rfl⟩ | ⟨v, rfl⟩
    · exact Or.inl (retractRight_inl _)
    · exact Or.inr (retractLeft_inr _)⟩

/-- The first summand parametrises the vertical axis. -/
theorem intoAxes_inl (u : EuclSphere n) :
    (intoAxes m n (inl u)).val = (euclSphereSouthPole m, u) :=
  Prod.ext (retractRight_inl _) (retractLeft_inl _)

/-- The second summand parametrises the horizontal axis. -/
theorem intoAxes_inr (v : EuclSphere m) :
    (intoAxes m n (inr v)).val = (v, euclSphereSouthPole n) :=
  Prod.ext (retractRight_inr _) (retractLeft_inr _)

/-- The two axes have the topology of the wedge. -/
def axesEquiv : SphereWedge m n ≃ₜ axes m n := by
  have : CompactSpace (SphereWedge m n) := compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  have h : Function.Bijective (intoAxes m n) := by
    constructor
    · intro x y h
      have e := congrArg Subtype.val h
      rcases cases_wedge m n x with ⟨u, rfl⟩ | ⟨v, rfl⟩ <;>
        rcases cases_wedge m n y with ⟨w, rfl⟩ | ⟨z, rfl⟩ <;>
        simp only [intoAxes_inl, intoAxes_inr, Prod.mk.injEq] at e
      · exact congrArg inl e.2
      · exact inl_eq_inr_iff.mpr ⟨e.2, e.1.symm⟩
      · exact (inl_eq_inr_iff.mpr ⟨e.2.symm, e.1⟩).symm
      · exact congrArg inr e.1
    · rintro ⟨⟨x, y⟩, hx | hy⟩
      · exact ⟨inl y, Subtype.ext ((intoAxes_inl m n y).trans (Prod.ext hx.symm rfl))⟩
      · exact ⟨inr x, Subtype.ext ((intoAxes_inr m n x).trans (Prod.ext rfl hy.symm))⟩
  have hc : Continuous (intoAxes m n) :=
    (continuous_retractRight.prodMk continuous_retractLeft).subtype_mk _
  exact (Equiv.ofBijective _ h).toHomeomorphOfContinuousClosed hc hc.isClosedMap

end CWConnectedSum

end TopologyByExample
