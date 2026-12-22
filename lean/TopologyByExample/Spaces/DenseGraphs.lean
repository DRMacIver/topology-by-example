/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DyadicStepFunctionsProperties
public import TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
public import TopologyByExample.Spaces.BranchLimits
public import TopologyByExample.Spaces.CountablyCompactChains
public import TopologyByExample.Spaces.CrownSheets
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DoubledTowerPoint
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.MichaelLineTimesIrrationals
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.SparseTwin007
public import TopologyByExample.Spaces.SparseTwin051
public import TopologyByExample.Spaces.SpikeSpace
public import TopologyByExample.Spaces.StratifiedStrip
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.ThomasCorkscrew
public import TopologyByExample.Spaces.TwinCantor
public import TopologyByExample.Theorems.DenseGraphLaws
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.PathlessGraphLaws

/-!
# Graphs on dense sets of particular spaces

The graphs on dense sets, with real edges, with Bernstein edges and with
pathless edges, over spaces that fail a
separation or covering property. Their properties follow from the general laws in
`TopologyByExample.Theorems.DenseGraphLaws` and `TopologyByExample.Theorems.PathlessGraphLaws`. Here
we only record that the spaces are not empty.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

instance : Nonempty ArensSquare := ⟨⟨ArensPlane.mk 0 0, ArensSquare.isArensSet.left_mem⟩⟩

instance : Nonempty Mysior := ⟨Mysior.infty⟩

instance : Nonempty CantorSpike := ⟨.pt fun _ ↦ false⟩

instance : Nonempty FranklinRajagopalanInitial := ⟨FranklinRajagopalanInitial.natPoint 0⟩

instance : Nonempty OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew := by
  by_contra h
  rw [not_nonempty_iff] at h
  exact OpenProblemFrontierSpaces.deletedRatNiemytzkiCorkscrew_not_completelyRegular
    ⟨fun x ↦ isEmptyElim x⟩

end TopologyByExample
