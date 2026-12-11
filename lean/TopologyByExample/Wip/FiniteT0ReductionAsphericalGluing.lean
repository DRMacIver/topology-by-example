/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.AsphericalUnion
public import TopologyByExample.Wip.FiniteT0FullWedgeAspherical
public import TopologyByExample.Wip.HurewiczAcyclicProof

/-!
# Asphericity under finite-space gluing

Whitehead's union theorem and its specialization to an open wedge can use the
proved Hurewicz theorem for simply connected acyclic spaces. These forms apply
to finite-space models built by open gluing once the injections on fundamental
groups have been established.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

/-- An open wedge of finite spaces is aspherical exactly when its pieces are. -/
theorem Wedge.IsOpenWedge.asphericalSpace_iff_finite
    {X : Type*} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    {U V : Set X} {p : X} (h : Wedge.IsOpenWedge U V p) :
    AsphericalSpace X ↔ AsphericalSpace U ∧ AsphericalSpace V :=
  h.asphericalSpace_iff_of_finite hurewiczAcyclic

/-- Whitehead's theorem for an open union of finite aspherical spaces with an
aspherical intersection and injective maps on fundamental groups. -/
theorem AsphericalUnion.asphericalSpace_finite
    {X : Type*} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : AsphericalUnion.PiOneInjective U) (iV : AsphericalUnion.PiOneInjective V)
    (iUV : AsphericalUnion.PiOneInjective (U ∩ V)) : AsphericalSpace X :=
  AsphericalUnion.asphericalSpace_of_finite hU hV hUV iU iV iUV hurewiczAcyclic

assert_standard_axioms Wedge.IsOpenWedge.asphericalSpace_iff_finite
assert_standard_axioms AsphericalUnion.asphericalSpace_finite

end TopologyByExample
