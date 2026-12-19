/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWProductAttachments

/-!
# Changing the orbit count of a prism with the fixed-point property

A prism over a nontrivial path connected space has no cut point. Attaching
an oscillating cylinder to a vertex of a compact CW prism makes the orbit
set infinite while preserving the homotopy type and the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPrism

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets CWProducts

/-- A prism with or without an oscillating cylinder at one vertex. -/
structure Example (X : Type) [TopologicalSpace X] (o : Bool) where
  /-- The resulting space. -/
  Y : Type
  /-- Its topology. -/
  [top : TopologicalSpace Y]
  cw : CWComplexSpace Y
  compact : CompactSpace Y
  connected : PreconnectedSpace Y
  /-- Collapsing the attachment and the interval recovers the original homotopy type. -/
  equiv : ContinuousMap.HomotopyEquiv Y X
  notHomogeneous : ¬HomogeneousSpace Y
  orbits : FinitelyManyOrbitsSpace Y ↔ o
  fixed : FixedPointProperty Y

variable {X : Type} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
  [T2Space X] [PathConnectedSpace X] [Nontrivial X]

attribute [local instance] unitInterval_cwComplexSpace PolishSpaces.unitInterval_contractible

local instance : CWComplexSpace (X × I) := prod_cwComplex_of_locallyCompact_left

/-- Both options have the homotopy type of the base. -/
def make (ho : FinitelyManyOrbitsSpace X) (hf : FixedPointProperty (X × I))
    (o : Bool) : Example X o := by
  cases o
  · have hc : ∀ z : X × I, IsPreconnected ({z}ᶜ : Set (X × I)) :=
      fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2
    have hn : ¬FinitelyManyOrbitsSpace (Attach (point (X × I))) := attach_infinite hc
    exact
      { Y := Attach (point (X × I))
        cw := attach_cw
        compact := attach_compact
        connected := attach_connected
        equiv := (attachEquiv _).trans prodHomotopyEquivOfContractibleRight
        notHomogeneous := fun _ ↦ hn HomeoGroups.homogeneous_finitelyManyOrbits
        orbits := no hn
        fixed := PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
          ⟨hf, OscillatingCylinder.fixedPointProperty⟩ }
  · have := unitInterval_finitelyManyOrbits
    exact
      { Y := X × I
        cw := inferInstance
        compact := inferInstance
        connected := inferInstance
        equiv := prodHomotopyEquivOfContractibleRight
        notHomogeneous := cylinder_not_homogeneous
        orbits := yes HomeoGroups.prod_finitelyManyOrbits
        fixed := hf }

/-- For a rationally acyclic base every self-map of the prism has Lefschetz number one. -/
def rational (hr : RationallyAcyclicSpace X) (ho : FinitelyManyOrbitsSpace X)
    (o : Bool) : Example X o := by
  have : RationallyAcyclicSpace (X × I) :=
    (rationallyAcyclicSpace_iff_of_homotopyEquiv prodHomotopyEquivOfContractibleRight).mpr hr
  exact make ho cw_compact_rationallyAcyclic_fixedPointProperty o

end TopologyByExample.FixedPrism
