/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsPlans
import all TopologyByExample.Theorems.AlphaProductsPlans
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Approximating a point of a countable power

At an isolated coordinate require equality. At a corner coordinate avoid
one of the old tests, with the corner itself always allowed. Include all
singleton tests to prevent repetitions outside neighbourhoods of the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal Function Filter Topology

namespace TopologyByExample.Alpha.PowerMatrices

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

/-- Points of the countable power of the matrix. -/
abbrev Seq := ℕ → D

/-- One basic requirement on a coordinate. -/
def Near (C : Set D) (x y : D) : Prop := y = x ∨ x = (0, 0) ∧ y ∉ C

/-- Finitely many requirements from the tests and from individual
points can be met by a member of the given sequence. -/
def Possible {I : Type} (F : I → Set D) (x : Seq) (s : ℕ → Seq) : Prop :=
  ∀ T : Finset (ℕ × (I ⊕ D)), ∃ n, ∀ t ∈ T,
    Near (t.2.elim F (fun a ↦ {a})) (x t.1) (s n t.1)

/-- Every fixed value other than the target is used only finitely often.
At an isolated coordinate the target itself is eventually attained. -/
def Stable (x : Seq) (s : ℕ → Seq) : Prop :=
  ∀ i y, ∀ᶠ n in atTop, Near {y} (x i) (s n i)

variable (p : Plan)

/-- Under fewer than 𝔭 old tests, every feasible countable sequence admits a
stable selection with small coordinate ranges orthogonal to the old tests. -/
private theorem approach {I : Type} (hi : #I < pseudoIntersectionNumber)
    (F : I → Set D) {x : Seq} {s : ℕ → Seq} (ha : Possible F x s) :
    ∃ φ : ℕ → ℕ, Stable x (s ∘ φ) ∧ ∀ i,
      p.small (range fun n ↦ s (φ n) i) ∧ ∀ j, (range (fun n ↦ s (φ n) i) ∩ F j).Finite := by
  let P (t : ℕ × (I ⊕ D)) (k : ℕ) := Near (t.2.elim F (fun a ↦ {a})) (x t.1) (s k t.1)
  obtain ⟨v, hv⟩ := exists_eventually_of_lt_pseudoIntersectionNumber
    (countable_union (add_countable hi)) P ha
  obtain ⟨g, hg, hs⟩ := thin_coordinates p (s ∘ v)
  let φ := v ∘ g
  refine ⟨φ, fun i y ↦ hg.eventually (hv (i, .inr y)), fun i ↦ ⟨hs i, fun j ↦ ?_⟩⟩
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hg.eventually (hv (i, .inl j)))
  apply (((finite_Iio m).image fun n ↦ s (φ n) i).insert (x i)).subset
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  rcases le_or_gt m n with h | h
  · exact .inl ((hm n h).resolve_right fun he ↦ he.2 hn)
  exact .inr ⟨n, h, rfl⟩

/-- A matrix with the combinatorial conditions for separation and for
Fréchet–Urysohn selection in its countable power. -/
structure Data where
  /-- The two α-properties and the ideal separating them. -/
  plan : Plan
  /-- The tests determining convergence to the corner. -/
  tests : Set (Set D)
  /-- Every row converges to the corner. -/
  rows : ∀ i, Avoids tests (row i)
  /-- Every admissible set belongs to the ideal. -/
  bound : ∀ A, Avoids tests A → plan.small A
  /-- The positive property of the plan holds for admissible inputs. -/
  select : ∀ s, Eligible plan.yes s → (∀ i, Avoids tests (s i)) →
    ∃ A ⊆ ⋃ i, s i, A.Infinite ∧ Avoids tests A ∧ Captures s A plan.yes
  /-- Coordinate selections for the countable power can be made simultaneously. -/
  power : ∀ x s, (∀ {I : Type} (F : I → Set D), (∀ i, F i ∈ tests) → Possible F x s) →
    ∃ φ : ℕ → ℕ, Stable x (s ∘ φ) ∧ ∀ i, Avoids tests (range fun n ↦ s (φ n) i)

end TopologyByExample.Alpha.PowerMatrices
