/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Model
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Selection for finite intersections in a transitive model

Encode a sequence of test sets as a relation on the natural numbers.
The detecting bound is a single real. This allows us to request it
in an intermediate model while testing the entire final family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- Every finite intersection meets each prescribed set. -/
def Meets (H D : ZFSet.{u}) : Prop :=
  ∀ E ∈ finSubsetsIn V H, ∀ n ∈ ZFSet.omega,
    ∃ j ∈ ZFSet.omega, ZFSet.pair n j ∈ D ∧ ∀ x ∈ E, j ∈ x

/-- A test relation and a detecting bound for a family of sets of integers. -/
def Detects (H A f : ZFSet.{u}) : Prop :=
  (∀ i ∈ ZFSet.omega, apply f i = ∅ → ∃ x ∈ H, ∀ j ∈ x, ZFSet.pair i j ∈ A) ∧
    ∀ x ∈ H, ∃ N ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, N ⊆ i →
      apply f i = ∅ ∨ ∃ j ∈ apply f i, j ∈ x ∧ ZFSet.pair i j ∉ A

/-- Every test relation in the model has a detecting bound there. -/
def Bounded (H : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, ∃ f ∈ omegaFunsIn V, Detects H A f

/-- Each finite intersection meets the bounded parts of all sufficiently
late prescribed sets. -/
def Hits (H D d : ZFSet.{u}) : Prop :=
  ∀ E ∈ finSubsetsIn V H, ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
    ∃ j ∈ ZFSet.omega, ZFSet.pair n j ∈ D ∧ j ∈ apply d n ∧ ∀ x ∈ E, j ∈ x

/-- Selection for finite intersections in the model. -/
def Intersections : Prop :=
  ∀ H ∈ V, (∀ x ∈ H, x ⊆ ZFSet.omega) →
    ∀ D ∈ powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega),
      Meets V H D → Bounded V H → ∃ d ∈ omegaFunsIn V, Hits V H D d

/-- The finite block principles and selection for finite intersections in a single model. -/
def Principles : Prop :=
  LaverBlocks.Principles V ∧ Intersections V

end LaverMasks

end TopologyByExample.Forcing
