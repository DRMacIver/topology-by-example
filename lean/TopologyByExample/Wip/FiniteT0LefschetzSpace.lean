/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Wip.FiniteT0Lefschetz

/-!
# Fixed points of finite T₀ spaces with acyclic order complex

A continuous self-map of a T₀ space is monotone for the specialization order, so the Lefschetz
fixed-point theorem for finite partial orders
(`TopologyByExample.Lefschetz.exists_fixedPoint_of_orderComplexAcyclic`) gives the fixed-point
property to every finite T₀ space whose specialization order has a rationally acyclic order
complex (`fixedPointProperty_of_specializationOrderComplexAcyclic`).

The project's property *rationally acyclic* (`RationallyAcyclicSpace`) is defined by the singular
rational homology of the space itself. By McCord's theorem a finite T₀ space has the singular
homology of the geometric realization of its order complex (the comparison is in
`TopologyByExample.FiniteT0.singularHomologyOrderRealizationEquiv`), and the singular homology of
a realization of a simplicial complex is its simplicial homology; the second comparison is not
formalised here. The corollary `fixedPointProperty_of_rationallyAcyclic` therefore takes, as an
explicit hypothesis, the implication from rational acyclicity of the space to rational
acyclicity of its order complex.

The theorem is due to Baclawski and Björner (*Fixed points in partially ordered sets*, Adv. Math.
31 (1979)); see also Barmak's *Algebraic Topology of Finite Topological Spaces and Applications*
(Lecture Notes in Math. 2032).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FiniteT0

open Lefschetz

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

/-- **Rationally acyclic finite T₀ spaces have the fixed-point property**, given the comparison
of the rational homology of the space with that of the order complex of its specialization
order (McCord's theorem together with the comparison of simplicial and singular homology),
which is taken as the hypothesis `bridge`. -/
theorem fixedPointProperty_of_rationallyAcyclic (X : Type u) [TopologicalSpace X] [Finite X]
    [T0Space X]
    (bridge : RationallyAcyclicSpace X → SpecializationOrderComplexAcyclic X)
    [h : RationallyAcyclicSpace X] : FixedPointProperty X :=
  fixedPointProperty_of_specializationOrderComplexAcyclic X (bridge h)

end TopologyByExample.FiniteT0
