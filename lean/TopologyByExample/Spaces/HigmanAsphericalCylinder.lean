/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanAsphericalRealization
public import TopologyByExample.Spaces.CWProductAttachments

/-!
# An aspherical acyclic prism with infinitely many homeomorphism orbits

Following the construction for the binary icosahedral complex in
`IcosahedralComplexCW`, attach an oscillating mapping cylinder to a prism.
There are no cut points in the prism, so this preserves the infinitely many
distinct orbits in the attached cylinder. Both additions are homotopically trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology
open scoped unitInterval

namespace TopologyByExample.HigmanAsphericalCylinder

open CWComplexes CWManifolds Wild GraphStick SphereGadgets

local notation "A" => HigmanAsphericalRealization.Space

attribute [local instance] HigmanAsphericalRealization.cw HigmanAsphericalRealization.pathConnected
  HigmanAsphericalRealization.compact HigmanAsphericalRealization.nontrivial
  unitInterval_cwComplexSpace PolishSpaces.unitInterval_contractible

local instance : T2Space A := HigmanAsphericalRealization.cw.t2
local instance : CWComplexSpace (A × I) := prod_cwComplex_of_locallyCompact_left

/-- Attach by identifying the left base endpoint with a vertex of the prism. -/
abbrev Space := Attach (point (A × I))

/-- Identify two vertices of finite cell structures. -/
theorem cw : CWComplexSpace Space := attach_cw

/-- Both pieces are compact. -/
theorem compact : CompactSpace Space := attach_compact

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace Space := attach_connected

/-- The prism has no cut point, so the cylinder provides infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace Space :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Collapse the oscillating cylinder and project away the interval. -/
def equiv : ContinuousMap.HomotopyEquiv Space A :=
  (attachEquiv _).trans prodHomotopyEquivOfContractibleRight

/-- The retraction preserves acyclicity. -/
theorem acyclic : AcyclicSpace Space :=
  (acyclicSpace_iff_of_homotopyEquiv equiv).mpr HigmanAsphericalRealization.acyclic

/-- The fundamental group remains infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space :=
  mt (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mp
    HigmanAsphericalRealization.infinite

/-- The fundamental group remains nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Space :=
  mt (abelianFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mp
    HigmanAsphericalRealization.nonabelian

/-- Higman's group is torsion-free. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mpr
    HigmanAsphericalRealization.torsionFree

/-- Both modifications preserve the vanishing of higher homotopy groups. -/
theorem asph : AsphericalSpace Space :=
  (asphericalSpace_iff_of_homotopyEquiv equiv).mpr HigmanAsphericalRealization.asph

end TopologyByExample.HigmanAsphericalCylinder
