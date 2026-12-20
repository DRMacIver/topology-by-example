/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondLadders

/-!
# Coloured supports and finite choices of exceptional sets

We keep finite choices that can avoid the union of a prescribed finite family
of supports and an arbitrary finite set of bounded size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Coloured

open OrdinalCombinatorics

/-- The countable ordinals. -/
abbrev I := OmegaOne

/-- A finite family of exceptional sets, one per selected open set. -/
abbrev Options := Finset (Set I)

/-- At least one option avoids the prescribed set. -/
def Avoid (v : Options) (B : Set I) : Prop := ∃ s ∈ v, Disjoint B s

/-- The selected families can avoid any finite union of supports, with room
for a further prescribed number of exceptions. -/
def Good (S : ℕ → Options) (H : Set (Set I)) : Prop :=
  ∀ F : Finset (Set I), (↑F : Set (Set I)) ⊆ H → ∀ k N : ℕ, ∃ m ≥ N,
    ∀ B : Finset I, B.card ≤ k → Avoid (S m) (⋃₀ (↑F : Set (Set I)) ∪ ↑B)

/-- Each stage may add one support and one sequence of finite selections. -/
structure Row where
  /-- The support. -/
  a : Set I
  /-- The colour of its limit. -/
  t : ℕ
  /-- Selections to preserve at later stages. -/
  sel : ℕ → Options

/-- The combinatorial data for a fan with countably many limit points. -/
structure Supports where
  /-- Supports indexed by countable ordinals. -/
  A : I → Set I
  /-- Their colours. -/
  t : I → ℕ
  /-- Each support is countable. -/
  small : ∀ i, (A i).Countable
  /-- Different supports have finite intersection. -/
  almost : ∀ i j, i ≠ j → (A i ∩ A j).Finite
  /-- Every uncountable set meets some support of each colour infinitely. -/
  large : ∀ B : Set I, ¬B.Countable → ∀ n, ∃ i, t i = n ∧ (B ∩ A i).Infinite
  /-- A countable set avoiding the high colours is finitely covered up to finitely many points. -/
  bounded : ∀ B : Set I, B.Countable → ∀ n : ℕ,
    (∀ i, n < t i → (B ∩ A i).Finite) → ∃ F : Finset I, (B \ ⋃ i ∈ F, A i).Finite

/-- Supports equipped with simultaneous finite selections. -/
structure System extends Supports where
  /-- Finite selections avoiding the supports can be made simultaneously. -/
  choose : ∀ U : ℕ → Set (Set I), (∀ m, ∀ s ∈ U m, s.Countable) →
    (∀ m (F : Finset I), ∃ v : Options, (↑v : Set (Set I)) ⊆ U m ∧
      ∀ B : Finset I, B.card ≤ m → Avoid v ((⋃ i ∈ F, A i) ∪ ↑B)) →
    ∃ S : ℕ → Options, (∀ m, (↑(S m) : Set (Set I)) ⊆ U m) ∧ Good S (range A)

end TopologyByExample.Coloured
