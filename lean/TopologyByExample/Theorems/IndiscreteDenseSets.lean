/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSetStructure
public import TopologyByExample.Operators.IndiscreteBlowUps

/-!
# Products with a nontrivial indiscrete factor

The products are resolvable and the nodec property detects precisely whether
the other factor has a partition topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u v

variable {X : Type u} {I : Type v} [TopologicalSpace X] [TopologicalSpace I]

/-- Multiplication by a nontrivial indiscrete factor gives a resolvable product. -/
theorem ResolvableSpace.prod_indiscrete [IndiscreteTopology I] [Nontrivial I] :
    ResolvableSpace (X × I) :=
  of_indiscrete.of_isOpenMap isOpenMap_snd

/-- For a nontrivial indiscrete factor, a product is nodec precisely when the other
factor carries a partition topology. -/
theorem NodecSpace.prod_indiscrete_iff [IndiscreteTopology I] [Nontrivial I] :
    NodecSpace (X × I) ↔ PartitionTopologySpace X := by
  constructor
  · intro h
    have he := (invariant (Homeomorph.prodComm X I)).mp h
    refine (product_constraint he).resolve_left fun hi ↦ ?_
    exact (ResolvableSpace.of_indiscrete (X := I)).no_isolated
      ⟨Classical.arbitrary I, isOpen_discrete _⟩
  intro h
  have : PartitionTopologySpace I := .of_indiscrete
  have : PartitionTopologySpace (X × I) := .prod
  exact of_partition

/-- The indiscrete double is resolvable. -/
theorem ResolvableSpace.indiscreteDouble : ResolvableSpace (IndiscreteDouble X) := by
  have : Nontrivial IndiscreteBool.{u} := IndiscreteBool.equivBool.symm.injective.nontrivial
  exact prod_indiscrete

/-- The indiscrete double is nodec iff the base has a partition topology. -/
theorem NodecSpace.indiscreteDouble_iff :
    NodecSpace (IndiscreteDouble X) ↔ PartitionTopologySpace X := by
  have : Nontrivial IndiscreteBool.{u} := IndiscreteBool.equivBool.symm.injective.nontrivial
  exact prod_indiscrete_iff

/-- Open images carry dense isolated points to the Kolmogorov quotient. -/
theorem DenseIsolatedPoints.kolmogorov :
    DenseIsolatedPoints X → DenseIsolatedPoints (SeparationQuotient X) :=
  map SeparationQuotient.continuous_mk SeparationQuotient.isOpenMap_mk
    SeparationQuotient.surjective_mk.denseRange

/-- Disjoint dense subsets of the Kolmogorov quotient pull back to the space. -/
theorem ResolvableSpace.of_kolmogorov :
    ResolvableSpace (SeparationQuotient X) → ResolvableSpace X :=
  of_isOpenMap SeparationQuotient.isOpenMap_mk

/-- The Kolmogorov quotient of a nodec space is nodec. -/
theorem NodecSpace.kolmogorov : NodecSpace X → NodecSpace (SeparationQuotient X) :=
  of_isEmbedding KolmogorovQuotient.isEmbedding_mkSection

/-- The Kolmogorov quotient of a submaximal space is submaximal. -/
theorem SubmaximalSpace.kolmogorov :
    SubmaximalSpace X → SubmaximalSpace (SeparationQuotient X) :=
  of_isEmbedding KolmogorovQuotient.isEmbedding_mkSection

/-- The Kolmogorov quotient of a T₁⁄₂ space is T₁⁄₂. -/
theorem THalfSpace.kolmogorov : THalfSpace X → THalfSpace (SeparationQuotient X) :=
  of_injective KolmogorovQuotient.isEmbedding_mkSection.injective
    KolmogorovQuotient.continuous_mkSection

end TopologyByExample
