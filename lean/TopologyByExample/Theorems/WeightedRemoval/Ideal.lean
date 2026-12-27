/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Finite witnesses for positive sets in an Fσ P-ideal

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set

/-- An ideal containing all finite sets, with upper bounds modulo finite sets
and a countable family of finite tests for positivity. No global properness
is needed since each deletion starts inside a given positive set. -/
structure Ideal (X : Type*) where
  /-- The predicate of membership in the ideal. -/
  small : Set X → Prop
  /-- Smallness is hereditary. -/
  lower : ∀ ⦃A B⦄, A ⊆ B → small B → small A
  /-- Finite unions are small. -/
  union : ∀ ⦃A B⦄, small A → small B → small (A ∪ B)
  /-- Finite sets are small. -/
  finite : ∀ ⦃A⦄, A.Finite → small A
  /-- Countable families admit an upper bound modulo finite sets. -/
  bound : ∀ D : ℕ → Set X, (∀ n, small (D n)) →
    ∃ J, small J ∧ ∀ n, (D n \ J).Finite
  /-- A set is positive exactly when it contains a finite witness at every level. -/
  tests : ∃ R : ℕ → Set X → Prop, ∀ A,
    ¬ small A ↔ ∀ n, ∃ F ⊆ A, F.Finite ∧ R n F

variable {X : Type*}

namespace Ideal

/-- The finite-set ideal. -/
def fin (X : Type*) : Ideal X where
  small := Set.Finite
  lower := fun _ _ h h' ↦ h'.subset h
  union := fun _ _ ↦ Set.Finite.union
  finite := fun _ h ↦ h
  bound := fun _ h ↦ ⟨∅, finite_empty, fun n ↦ (h n).subset sdiff_subset⟩
  tests := by
    refine ⟨fun n F ↦ F.ncard = n, fun A ↦ ⟨fun h ↦ Set.Infinite.exists_subset_ncard_eq h, ?_⟩⟩
    intro h hfin
    obtain ⟨F, hf, _, he⟩ := h (A.ncard + 1)
    have := ncard_le_ncard hf hfin
    omega

variable (I : Ideal X) {A B : Set X}

/-- Discarding a small part preserves positivity. -/
theorem positive_sdiff (ha : ¬I.small A) (hb : I.small B) : ¬I.small (A \ B) :=
  fun h ↦ ha (I.lower (by grind) (I.union h hb))

/-- A decreasing sequence of positive sets has a countable positive
pseudointersection contained in its first term. -/
theorem diagonal {D : ℕ → Set X} (hm : Antitone D) (hd : ∀ n, ¬I.small (D n)) :
    ∃ B ⊆ D 0, B.Countable ∧ ¬I.small B ∧ ∀ n, (B \ D n).Finite := by
  obtain ⟨R, hr⟩ := I.tests
  choose F hf hfin ht using fun n ↦ (hr _).mp (hd n) n
  refine ⟨⋃ n, F n, iUnion_subset fun n ↦ (hf n).trans (hm (Nat.zero_le n)),
    countable_iUnion fun n ↦ (hfin n).countable,
    (hr _).mpr fun n ↦ ⟨F n, subset_iUnion F n, hfin n, ht n⟩, ?_⟩
  intro n
  refine ((finite_Iio n).biUnion (t := F) fun k _ ↦ hfin k).subset ?_
  rintro x ⟨hx, hn⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp hx
  exact mem_iUnion₂.mpr ⟨k, lt_of_not_ge fun h ↦ hn (hm h (hf k hk)), hk⟩

end Ideal

end TopologyByExample.WeightedRemoval
