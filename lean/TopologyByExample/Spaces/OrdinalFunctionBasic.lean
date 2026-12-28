/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalSums
public import TopologyByExample.Theorems.CpTransfers
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Spaces.OrdinalFunctionWinning
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Pointwise function groups on closed ordinals

Give the initial ordinal of the α-th infinite cardinal its top point
by one-point compactification. The topology on continuous maps into
a metrizable group is pointwise convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

/-- The open ordinal of size ℵ_α. -/
abbrev Index (α : Ordinal.{0}) := InitialOrdinal (aleph α)

/-- The closed ordinal of size ℵ_α. -/
abbrev Domain (α : Ordinal.{0}) := OnePoint (Index α)

/-- Continuous functions on the closed ordinal, with pointwise convergence. -/
abbrev Space (α : Ordinal.{0}) (G : Type) [TopologicalSpace G] :=
  PointwiseFunctionSpace (Domain α) G

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G]

theorem domain_scattered : ScatteredSpace (Domain α) :=
  scatteredSpace_onePoint_iff.mpr
    (scatteredSpace_of_isOpen_Iic WellOrderTopology.open_initial)

theorem group [AddGroup G] [IsTopologicalAddGroup G] :
    AdmitsTopologicalGroupStructure (Space α G) :=
  PointwiseFunctionSpace.admitsGroup PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

variable [MetrizableSpace G]

theorem tychonoff : T35Space (Space α G) := by
  have := PointwiseFunctionSpace.t1Space (X := Domain α) (Y := G) inferInstance
  have := PointwiseFunctionSpace.completelyRegularSpace (X := Domain α) (Y := G) inferInstance
  exact ⟨⟩

theorem game : WSpace (Space α G) := by
  have := domain_scattered α
  exact scattered_game

/-- Initial segments are clopen in the closed ordinal. -/
theorem clopen_initial {α : Ordinal.{0}} (a : Index α) :
    IsClopen ((↑) '' Iic a : Set (Domain α)) :=
  ⟨OnePoint.isClosed_image_coe.mpr ⟨isClosed_Iic, WellOrderTopology.compact_initial a⟩,
    OnePoint.isOpen_image_coe.mpr (WellOrderTopology.open_initial a)⟩

/-- Bounded intervals open on the left and closed on the right are clopen. -/
theorem clopen_interval {α : Ordinal.{0}} (a b : Index α) :
    IsClopen ((↑) '' Ioc a b : Set (Domain α)) := by
  rw [← Iic_sdiff_Iic, image_sdiff OnePoint.coe_injective]
  exact (clopen_initial b).inter (clopen_initial a).compl

end TopologyByExample.OrdinalFunction
