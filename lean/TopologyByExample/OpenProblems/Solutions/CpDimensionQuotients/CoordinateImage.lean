/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.Pullback
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Quotients defined by real-valued coordinates

The evaluation map for a family of continuous real functions maps onto its coordinate
image. For compact domains it is a quotient map, and a countable coordinate family
yields a metrizable space.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

variable {X : Type} [TopologicalSpace X]

/-- Evaluate every coordinate function at a point of the base space. -/
def evalMap (A : Set (CpSpace X)) (x : X) : A → ℝ := fun f ↦ f.val.val x
/-- The image of the simultaneous coordinate evaluation, with the subspace topology. -/
abbrev Image (A : Set (CpSpace X)) := Set.range (evalMap A)
/-- The continuous surjection onto the coordinate image. -/
def project (A : Set (CpSpace X)) : C(X, Image A) :=
  ⟨fun x ↦ ⟨_, mem_range_self x⟩, (continuous_pi fun f : A ↦ f.val.prop).subtype_mk _⟩

/-- Every point of the coordinate image has a representative in the base space. -/
theorem onto_project (A : Set (CpSpace X)) : Surjective (project A) := by
  rintro ⟨_, x, rfl⟩; exact ⟨x, rfl⟩

/-- The coordinate image of a compact space is compact. -/
instance modelCompact [CompactSpace X] (A : Set (CpSpace X)) : CompactSpace (Image A) :=
  isCompact_iff_compactSpace.mp (isCompact_range (continuous_pi fun f : A ↦ f.val.prop))

/-- For a compact domain, projection onto a coordinate image is a quotient map. -/
theorem quotient_project [CompactSpace X] (A : Set (CpSpace X)) :
    IsQuotientMap (project A) := .of_surjective_continuous (onto_project A) (project A).continuous

/-- Each coordinate in the defining family factors through the coordinate image. -/
theorem coord_factors [CompactSpace X] (A : Set (CpSpace X)) {f : CpSpace X} (hf : f ∈ A) :
    f ∈ range (pull (project A)) := (mem_pull_iff _ (quotient_project A) _).mpr fun _ _ he ↦
  congrFun (congrArg Subtype.val he) ⟨f, hf⟩

/-- Countably many real coordinates define a metrizable image. -/
theorem modelMetric (A : Set (CpSpace X)) [Countable A] : MetrizableSpace (Image A) :=
  inferInstanceAs (MetrizableSpace (range (evalMap A)))

/-- Countably many real coordinates define a second-countable image. -/
theorem modelSecond (A : Set (CpSpace X)) [Countable A] : SecondCountableTopology (Image A) :=
  inferInstanceAs (SecondCountableTopology (range (evalMap A)))

end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients
