/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.Resolved.CompactaAndHomogeneity
public import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Baire
public import TopologyByExample.Theorems.SmallSpacePaths

/-!
# Small countable dense homogeneous spaces and the Baire property

The statement that every countable dense homogeneous space of cardinality less than the continuum
is a Baire space is equivalent to the continuum hypothesis.

* A countable space is a countable dense subset of itself. If it is countable dense homogeneous,
  all its dense subsets are the whole space, so it is a Baire space.
* There is a countable dense homogeneous metrizable space of cardinality `ℵ₁` whose countable
  subsets are `Gδ`. It has two disjoint dense `Gδ` subsets, so it is not a Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SmallCdhBaire

/-- Every countable dense homogeneous space of cardinality less than the continuum is a Baire
space. -/
def Statement : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CountableDenseHomogeneousSpace X → #X < continuum →
    BaireSpace X

/-- The statement is equivalent to the continuum hypothesis. -/
theorem statement_iff : Statement ↔ continuum.{0} = ℵ₁ := by
  constructor
  · intro h
    by_contra hne
    have hlt : ℵ₁ < continuum.{0} := lt_of_le_of_ne aleph_one_le_continuum (Ne.symm hne)
    exact OpenProblemLiteratureSpaces.fitzpatrickZhou_not_baireSpace
      (h _ OpenProblemLiteratureSpaces.fitzpatrickZhou_cdh (TbeOp3037.mk_carrier.trans_lt hlt))
  · intro h X _ _ hX
    have : Countable X := by
      rw [h, ← succ_aleph0, Order.lt_succ_iff] at hX
      exact mk_le_aleph0_iff.mp hX
    have := SmallSpaces.discreteTopology_of_countable (X := X)
    infer_instance

/-- The statement is neither provable nor refutable in ZFC. -/
def independentOfZFC : Forcing.IndependentOfZFC Statement :=
  Forcing.chIndependentOfZFC.congr statement_iff.symm

end TopologyByExample.OpenProblems.Solutions.SmallCdhBaire
