/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.OrderSquare

/-!
# A cone construction for finite T₀ spaces

For a finite T₀ space, take the order complex of the specialization
order and then the cone on its product with the Hilbert cube. Acyclicity
governs the square, and failure of simple connectivity obstructs
homogeneity of the cone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open TopologicalSpace McCord

/-- The cone on the product of a finite space's order complex with
the Hilbert cube, in radial coordinates. -/
abbrev FiniteModel (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X] :=
  @OrderCone.Model X (specializationOrder X) (Fintype.ofFinite X)

namespace FiniteModel

variable (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X]

/-- The apex of the cone. -/
def apex : FiniteModel X :=
  @OrderCone.apex X (specializationOrder X) (Fintype.ofFinite X)

/-- The parametrization identifies precisely the bottom end. -/
def presentation [Nonempty X] : ConeMap (FiniteT0.OrderRealization X × Q) (apex X) :=
  @OrderCone.modelCone X (specializationOrder X) (Fintype.ofFinite X) _

/-- The model is compact. -/
theorem compact : CompactSpace (FiniteModel X) :=
  @OrderCone.compact X (specializationOrder X) (Fintype.ofFinite X)

/-- The model is metrizable. -/
theorem metrizable : MetrizableSpace (FiniteModel X) :=
  @OrderCone.metrizable X (specializationOrder X) (Fintype.ofFinite X)

/-- The model contracts to the apex. -/
theorem contractible [Nonempty X] : ContractibleSpace (FiniteModel X) :=
  @OrderCone.contractible X (specializationOrder X) (Fintype.ofFinite X) _

/-- An acyclic finite space gives a cone whose square is the Hilbert cube. -/
theorem square (h : AcyclicSpace X) : IsCube (FiniteModel X × FiniteModel X) := by
  let _ := specializationOrder X
  let _ := Fintype.ofFinite X
  let _ := FiniteT0.isUpperSet_specializationOrder X
  have := h.pathConnected.nonempty
  apply OrderCone.square
  exact Realization.acyclicSpace_iff.mpr
    ((Homeomorph.acyclicSpace_iff Topology.IsUpperSet.WithUpperSetHomeomorph).mpr h)

/-- If the finite space is nonempty and not simply connected, the cone
is not homogeneous. -/
theorem not_homogeneous [Nonempty X] (h : ¬SimplyConnectedSpace X) :
    ¬HomogeneousSpace (FiniteModel X) := by
  let _ := specializationOrder X
  let _ := Fintype.ofFinite X
  let _ := FiniteT0.isUpperSet_specializationOrder X
  apply OrderCone.not_homogeneous
  intro hc
  exact h ((Homeomorph.simplyConnectedSpace_iff
    Topology.IsUpperSet.WithUpperSetHomeomorph).mp
    (Realization.simplyConnectedSpace_iff.mp (SimplyConnectedSpace.ofContractible _)))

end FiniteModel

end TopologyByExample.ConeSquare
