/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeOracle
public import Mathlib.Topology.Separation.Hausdorff

/-!
# The auxiliary space for the descending strip

Countable compact neighbourhoods and countable closed discrete subsets
will control both the compact projections and the choices of open sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Escaping

/-- Local data for the auxiliary space. -/
structure LocalData where
  /-- The auxiliary topology. -/
  t : TopologicalSpace I
  /-- A countable neighbourhood basis at each point. -/
  fst : @FirstCountableTopology I t
  /-- Separation of distinct points. -/
  t2 : @T2Space I t
  /-- Compact neighbourhoods. -/
  D : I → Set I
  /-- Closed discrete sets. -/
  E : I → Set I
  /-- The forbidden height in a fibre. -/
  d : I → Height
  /-- The neighbourhoods are compact. -/
  cpt : ∀ i, @IsCompact I t (D i)
  /-- The neighbourhoods are open. -/
  op : ∀ i, @IsOpen I t (D i)
  /-- Each point belongs to its neighbourhood. -/
  mem : ∀ i, i ∈ D i
  /-- The neighbourhoods are countable. -/
  cnt : ∀ i, (D i).Countable
  /-- The escaping sets are closed. -/
  closedE : ∀ i, @IsClosed I t (E i)
  /-- The escaping sets are countable. -/
  cntE : ∀ i, (E i).Countable
  /-- Each escaping set meets each compact neighbourhood in only finitely many points. -/
  finite : ∀ i j, (E i ∩ D j).Finite

/-- The global properties needed for the strip. -/
structure Base extends LocalData where
  /-- Every uncountable set contains an infinite escaping set. -/
  escape : ∀ s : Set I, ¬s.Countable → ∃ i, E i ⊆ s ∧ (E i).Infinite
  /-- Every countable closed set is covered by finitely many generators. -/
  bound : ∀ s : Set I, @IsClosed I t s → s.Countable →
    ∃ F : Finset I, s ⊆ ⋃ i ∈ F, D i ∪ E i
  /-- Prescribed heights occur in simultaneous closures arbitrarily late. -/
  high : ∀ (h : Height) (B : ℕ → Set I), (∀ n, ¬(B n).Countable) →
    ∀ a : I, ∃ i > a, d i = h ∧ ∀ n, i ∈ @closure I t (B n)
  /-- Single choices of exceptional sets avoiding finite families of generators. -/
  select : ∀ U : ℕ → Set (Set I), (∀ (m : ℕ) (F : Finset I), ∃ C ∈ U m,
    (∃ P : Finset I, C ⊆ ⋃ i ∈ P, D i) ∧ ∀ i ∈ F, Disjoint C (D i ∪ E i)) →
    ∃ S : ℕ → Set I, (∀ m, S m ∈ U m) ∧
      ∀ (F : Finset I) (n : ℕ), ∃ m ≥ n, ∀ i ∈ F, Disjoint (S m) (D i ∪ E i)

/-- At stage a the set B escapes every finite family of earlier generators. -/
def Free (D E : I → Set I) (a : I) (B : Set I) : Prop :=
  ∀ F : Finset I, (∀ i ∈ F, i < a) → ∃ x ∈ B, ∀ i ∈ F, x ∉ D i ∪ E i

/-- The local responses to all correctly guessed requests. -/
structure Layout (o : Oracle) extends LocalData where
  /-- Each generator is bounded by its stage. -/
  below : ∀ i, D i ∪ E i ⊆ Iic i
  /-- A request to produce an escaping set. -/
  escape : ∀ a B, o.g a = .escape B → B ⊆ Iio a → Free D E a B →
    E a ⊆ B ∧ (E a).Infinite
  /-- A request to accumulate a set. -/
  hit : ∀ a B, o.g a = .hit B → B ⊆ Iio a → Free D E a B → a ∈ @closure I t B
  /-- A request to accumulate countably many sets simultaneously. -/
  height : ∀ a h B, o.g a = .height h B → (∀ n, B n ⊆ Iio a) →
    (∀ n, Free D E a (B n)) → d a = h ∧ ∀ n, a ∈ @closure I t (B n)
  /-- A request to select from a sequence of families. -/
  pick : ∀ a U, o.g a = .covers U →
    (∀ (m : ℕ) (F : Finset I), (∀ i ∈ F, i < a) → ∃ C ∈ U m,
      (∃ P : Finset I, (∀ i ∈ P, i < a) ∧ C ⊆ ⋃ i ∈ P, D i) ∧
      ∀ i ∈ F, Disjoint C (D i ∪ E i)) →
    ∃ S : ℕ → Set I, (∀ m, S m ∈ U m) ∧
      ∀ (F : Finset I) (n : ℕ), ∃ m ≥ n, ∀ i ∈ F, Disjoint (S m) (D i ∪ E i)

end TopologyByExample.Escaping
