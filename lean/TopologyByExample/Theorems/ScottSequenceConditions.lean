/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Order.Antichain
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Conditions on sequences converging to every point

The specialisation order is tested on point closures and on compact
antichains. A decreasing sequence of upper bounds of a finite set of
terms can separate those terms among its common lower bounds.

For a sequence with every point as a limit, each point other than a
greatest point dominates only finitely many terms. We use the same
conditions in spaces with and without a greatest point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The common lower bounds of the terms of a sequence. -/
def ScottLowerBounds.bounds (a : ℕ → X) : Set X := {x | ∀ k, SpecLE x (a k)}

/-- A countable list of open sets detects the order within a point closure. -/
def ScottIdeals.CountableTests (x : X) : Prop :=
  ∃ b : ℕ → Set X, (∀ i, IsOpen (b i)) ∧
    ∀ y z, SpecLE y x → SpecLE z x → (∀ i, y ∈ b i → z ∈ b i) → SpecLE y z

namespace ScottSequences

open ScottLowerBounds

/-- Every point other than a greatest point has a closed principal
ideal that misses a tail. -/
theorem finite_below {p : ℕ → X} (hp : ∀ y, Tendsto p atTop (𝓝 y)) {z : X}
    (hz : ¬ ∀ x, SpecLE x z) : {i | SpecLE (p i) z}.Finite := by
  obtain ⟨y, hy⟩ := not_forall.mp hz
  obtain ⟨n, hn⟩ := eventually_atTop.mp ((hp y).eventually
    (isClosed_closure.isOpen_compl.mem_nhds
      (show y ∈ (closure ({z} : Set X))ᶜ from hy)))
  exact (finite_Iio n).subset fun i hi ↦ lt_of_not_ge fun h ↦ hn i h hi

/-- All terms dominate x, whose principal ideal has no countable tests.
They form an antichain converging to every point. Each point outside E
dominates only finitely many terms. Every finite set of terms has a
decreasing sequence of upper bounds, with no lower bound above even two
distinct terms of the original sequence. -/
def ConfigurationAt (x : X) (p : ℕ → X) (E : Set X := ∅) : Prop :=
  ¬ ScottIdeals.CountableTests x ∧
    (∀ i, SpecLE x (p i)) ∧ (∀ y, Tendsto p atTop (𝓝 y)) ∧
    (∀ z ∉ E, {i | SpecLE (p i) z}.Finite) ∧
    (∀ i j, i < j → ¬ SpecLE (p i) (p j) ∧ ¬ SpecLE (p j) (p i)) ∧
    ∀ F : Set ℕ, F.Finite → ∃ a : ℕ → X, (∀ k, SpecLE (a (k + 1)) (a k)) ∧
      (∀ i ∈ F, p i ∈ bounds a) ∧
      ∀ i j, i < j → ∀ z ∈ bounds a, SpecLE (p i) z → ¬ SpecLE (p j) z

/-- The space contains such a sequence with no exceptions. -/
def Configuration (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ x : X, ∃ p : ℕ → X, ConfigurationAt x p

/-- A compact antichain of size at least continuum in V below x. -/
def LargeBelow (V : Set X) (x : X) : Prop :=
  ∃ A : Set X, IsCompact A ∧ A ⊆ V ∩ closure {x} ∧
    IsAntichain SpecLE A ∧ continuum ≤ #A

namespace Antichains

/-- Countably many opens separate all ordered pairs of distinct points. -/
def Tests (A : Set X) : Prop :=
  ∃ b : ℕ → Set X, (∀ i, IsOpen (b i)) ∧
    ∀ x ∈ A, ∀ y ∈ A, (∀ i, x ∈ b i → y ∈ b i) → x = y

/-- An injective sequence in A with n distinct limits in A outside its range. -/
def ManyLimits (A : Set X) (n : ℕ) : Prop :=
  ∃ (a : ℕ → X) (q : Fin n → X), Function.Injective a ∧ Function.Injective q ∧
    range a ⊆ A ∧ ∀ i, q i ∈ A \ range a ∧ Tendsto a atTop (𝓝 (q i))

/-- A single bounded compact antichain witnessing the size, order-test
and simultaneous-limit obstructions. -/
def LimitObstruction (V : Set X) (n : ℕ) (x : X) : Prop :=
  ∃ A : Set X, IsCompact A ∧ A ⊆ V ∩ closure {x} ∧ IsAntichain SpecLE A ∧
    continuum ≤ #A ∧ ¬ Tests A ∧ ManyLimits A n

end Antichains

end ScottSequences

end TopologyByExample
