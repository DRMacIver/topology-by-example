/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order

/-!
# Test spaces for universal Baireness

Márton Elekes and Máté Pálfy, *On various notions of universally Baire sets and
reflection of non-Baire property in Cantor sets*, arXiv:2610.36265, §14.
Claim 4.6 allows compact Hausdorff tests in place of compact tests for Polish targets.
Theorem 4.8 gives the separation in Question 14.2 under CH. The question asks whether
ZFC alone proves the existence of such a set. The target and the test spaces range over
`Type`. The tests on arbitrary spaces impose no separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.CondensedTopology

section Tests

variable {X : Type} [TopologicalSpace X]

/-- Every continuous map from `Y` pulls `A` back to a set with the Baire property. -/
def BairePreimagesFrom (Y : Type) [TopologicalSpace Y] (A : Set X) : Prop :=
  ∀ f : Y → X, Continuous f → BaireMeasurableSet (f ⁻¹' A)

/-- Universal Baireness for all topological test spaces. -/
def IsTopologicallyUniversallyBaire (A : Set X) : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], BairePreimagesFrom Y A

/-- Universal Baireness for compact Hausdorff test spaces. -/
def IsCompactHausdorffUniversallyBaire (A : Set X) : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y], BairePreimagesFrom Y A

end Tests

/-- Elekes–Pálfy, Question 14.2. Does ZFC prove that some subset of a Polish space
passes every compact Hausdorff test but fails a test from an arbitrary topological space? -/
def CompactHausdorffBaireNotTopologicalBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : PolishSpace X) (A : Set X),
    IsCompactHausdorffUniversallyBaire A ∧ ¬ IsTopologicallyUniversallyBaire A

end TopologyByExample.OpenProblems.CondensedTopology
