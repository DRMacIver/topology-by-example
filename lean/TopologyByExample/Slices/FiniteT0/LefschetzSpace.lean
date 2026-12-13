/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Slices.FiniteT0.Lefschetz

/-!
# Fixed points of finite T₀ spaces with acyclic order complex

A continuous self-map of a T₀ space is monotone for the specialization order, so the Lefschetz
fixed-point theorem for finite partial orders
(`FiniteT0.Lefschetz.exists_fixedPoint_of_orderComplexAcyclic`) gives the fixed-point
property to every finite T₀ space whose specialization order has a rationally acyclic order
complex (`fixedPointProperty_of_specializationOrderComplexAcyclic`).

The project's property *rationally acyclic* (`RationallyAcyclicSpace`) is defined by the singular
rational homology of the space itself. For a finite T₀ space it is equivalent to the rational
acyclicity of the order complex of its specialization order
(`TopologyByExample.FiniteT0.rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic`, in
`Slices/FiniteT0/HomologyBridge.lean`), which therefore proves that rationally acyclic finite T₀
spaces have the fixed-point property
(`TopologyByExample.FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace`).

The theorem is due to Baclawski and Björner (*Fixed points in partially ordered sets*, Adv. Math.
31 (1979), not checked against the source); see also Barmak's *Algebraic Topology of Finite
Topological Spaces and Applications* (Lecture Notes in Math. 2032, not checked against the source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FiniteT0

open TopologyByExample.FiniteT0.Lefschetz

universe u

/-- The order complex of the specialization order of a T₀ space is rationally acyclic: its
augmented rational chain complex is exact. -/
def SpecializationOrderComplexAcyclic (X : Type u) [TopologicalSpace X] [T0Space X] : Prop :=
  @OrderComplexAcyclic X (specializationOrder X)

/-- A finite T₀ space whose specialization order has a rationally acyclic order complex has the
fixed-point property. -/
theorem fixedPointProperty_of_specializationOrderComplexAcyclic (X : Type u)
    [TopologicalSpace X] [Finite X] [T0Space X] (h : SpecializationOrderComplexAcyclic X) :
    FixedPointProperty X := by
  let _ : PartialOrder X := specializationOrder X
  refine ⟨fun f hf ↦ exists_fixedPoint_of_orderComplexAcyclic h fun x y hxy ↦ ?_⟩
  exact (show y ⤳ x from hxy).map hf

end TopologyByExample.FiniteT0
