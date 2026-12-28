/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionEuler

/-!
# Six homotopy and homology properties and an Euler characteristic

We prescribe asphericity, finite generation and torsion-freeness for
the fundamental group and for total integral homology, and vanishing of
the first integral homology group. The rational Euler characteristic
is specified by its integer value, with finite total rational homology
required even if integral homology is not finitely generated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

open IndependentProjection

/-- A space has the six prescribed properties with the indicated truth values,
and has finite total rational homology of Euler characteristic `m`. -/
structure Signs (X : Type) [TopologicalSpace X] (a g t f u q : Bool) (m : ℤ) : Prop where
  /-- Asphericity. -/
  aspherical : AsphericalSpace X ↔ a = true
  /-- Finite generation of the fundamental groups. -/
  group_fg : FinitelyGeneratedFundamentalGroupSpace X ↔ g = true
  /-- Absence of torsion in the fundamental groups. -/
  group_tf : TorsionFreeFundamentalGroupSpace X ↔ t = true
  /-- Finite generation of total integral homology. -/
  homology_fg : FinitelyGeneratedHomologySpace X ↔ f = true
  /-- Absence of torsion throughout integral homology. -/
  homology_tf : TorsionFreeHomologySpace X ↔ u = true
  /-- Vanishing of first integral homology. -/
  first : TrivialFirstHomologySpace X ↔ q = true
  /-- Rational Euler characteristic with finite total rational homology. -/
  euler : HasEuler X m

/-- Realizability on a path-connected countable T₀ Alexandrov space. -/
def Realized (a g t f u q : Bool) (m : ℤ) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ T0Space X ∧ AlexandrovDiscrete X ∧
    PathConnectedSpace X ∧ Signs X a g t f u q m

/-- Realizability without fixing the value of the Euler characteristic. -/
def Possible (a g t f u q : Bool) : Prop := ∃ m : ℤ, Realized a g t f u q m

/-- A realization has finite total rational homology. -/
theorem Signs.finiteRational {X : Type} [TopologicalSpace X] {a g t f u q : Bool} {m : ℤ}
    (h : Signs X a g t f u q m) : FiniteRationalHomology X :=
  exists_hasEuler_iff.mp ⟨m, h.euler⟩

/-- Package the signs of an individual space as a realizability result. -/
theorem Signs.realized {X : Type} [TopologicalSpace X] [Countable X] [T0Space X]
    [AlexandrovDiscrete X] [PathConnectedSpace X] {a g t f u q : Bool} {m : ℤ}
    (h : Signs X a g t f u q m) : Realized a g t f u q m :=
  ⟨X, _, inferInstance, inferInstance, inferInstance, inferInstance, h⟩

end TopologyByExample.CoreHomotopy
