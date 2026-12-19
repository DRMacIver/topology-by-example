/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGSpace
public import TopologyByExample.Spaces.CWGPrism
public import TopologyByExample.Theorems.BinaryHomology

/-!
# Prisms over the compact octonion automorphism group

The fifth homology class of order two persists under multiplication by a circle,
passage to prisms and attachment of the contractible pieces. The two group bases
give H-space structures by transfer and adjustment at a zero-cell. The
circle factor determines whether the fundamental group is infinite cyclic or
trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology
open scoped unitInterval

namespace TopologyByExample.OctonionPrisms

open CWComplexes CWManifolds CWFreeMods CWGTwo

attribute [local instance] unitInterval_cwComplexSpace PolishSpaces.unitInterval_contractible
  CWGTwo.cw CWGTwo.simply circle_cwComplexSpace Modification.top

local instance : Nontrivial G := by
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G p6 (-p6)
  refine ⟨⟨g, 1, ?_⟩⟩
  intro h
  rw [h, one_smul] at hg
  exact CWGDegree.unit_ne_neg p6 hg

local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] : CWComplexSpace (X × Y) :=
  prod_cwComplex_of_locallyCompact_left

/-- Properties of the chosen group retained after the attachments. -/
structure Model (circle o hf : Bool) where
  /-- The group before taking the first prism. -/
  X : Type
  /-- The topology of the chosen space. -/
  [top : TopologicalSpace X]
  /-- The second prism with the specified attachments. -/
  m : Modification (X × I) o hf
  hSpace : AdmitsHSpaceStructure m.X
  torsion : ¬TorsionFreeHomologySpace m.X
  fundamental : TorsionFreeFundamentalGroupSpace m.X
  simply : SimplyConnectedSpace m.X ↔ ¬circle

variable {circle : Bool}

/-- Transfer the group invariants through both projections. -/
def ofGroup (X : Type) [Group X] [TopologicalSpace X] [IsTopologicalGroup X]
    [T2Space X] [Nontrivial X] [PathConnectedSpace X] [CWComplexSpace X] [CompactSpace X]
    (ht : ¬TorsionFreeHomologySpace X) (hfnd : TorsionFreeFundamentalGroupSpace X)
    (hs : SimplyConnectedSpace X ↔ ¬circle) (o hf : Bool) : Model circle o hf := by
  let m := modify (CWGPrism.pair X) o hf
  let e : ContinuousMap.HomotopyEquiv m.X X :=
    m.equiv.trans prodHomotopyEquivOfContractibleRight
  have := m.cw
  have := m.compact
  exact
    { X := X
      m := m
      hSpace := cw_compact_hSpace_of_group_homotopyEquiv e
      torsion h := ht ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)
      fundamental := (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr hfnd
      simply := e.simplyConnectedSpace_iff.trans hs }

/-- Choose whether to take the product with the circle. -/
def model : (circle o hf : Bool) → Model circle o hf
  | false => ofGroup G fifth_torsion simplyConnected_torsionFreeFundamentalGroup
      (iff_of_true CWGTwo.simply (by decide))
  | true => ofGroup (Circle × G) (fun h ↦ fifth_torsion (prod_torsionFreeHomology_reflect.2 h))
      (prod_torsionFreeFundamentalGroup_iff.mpr
        ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩)
      (iff_of_false (fun h ↦ circle_not_simplyConnected (prod_simplyConnected_iff.mp h).1)
        (by decide))

attribute [local instance] Model.top

variable (circle o hf : Bool)

/-- The prism with optional attachments and optional circle factor. -/
def Space := (model circle o hf).m.X

instance : TopologicalSpace (Space circle o hf) := (model circle o hf).m.top

theorem cw : CWComplexSpace (Space circle o hf) := (model circle o hf).m.cw

theorem compact : CompactSpace (Space circle o hf) := (model circle o hf).m.compact

theorem connected : PreconnectedSpace (Space circle o hf) := (model circle o hf).m.connected

theorem nonhomogeneous : ¬HomogeneousSpace (Space circle o hf) :=
  (model circle o hf).m.notHomogeneous

theorem hSpace : AdmitsHSpaceStructure (Space circle o hf) := (model circle o hf).hSpace

theorem torsion : ¬TorsionFreeHomologySpace (Space circle o hf) := (model circle o hf).torsion

theorem fundamental : TorsionFreeFundamentalGroupSpace (Space circle o hf) :=
  (model circle o hf).fundamental

theorem simply : SimplyConnectedSpace (Space circle o hf) ↔ ¬circle := (model circle o hf).simply

theorem fpp : ¬FixedPointProperty (Space circle o hf) := (model circle o hf).m.fixed

theorem orbits : FinitelyManyOrbitsSpace (Space circle o hf) ↔ o :=
  (model circle o hf).m.orbits

theorem hfpp : HomeomorphismFixedPointProperty (Space circle o hf) ↔ hf :=
  (model circle o hf).m.hfpp

end TopologyByExample.OctonionPrisms
