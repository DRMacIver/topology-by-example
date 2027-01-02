/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTall
public import TopologyByExample.Theorems.AlphaChoice.Tails
public import TopologyByExample.Theorems.AlphaTiming.Infinite
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Three row ideals on one array

For one disjoint array write B for the cofinite-capture ideal,
H for infinite intersection and T for nonempty intersection.
All three ideals can be improper. We record the elementary restrictions
and the two combinatorial tests used to characterize their realizations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Triple

variable {B H T I : Set (Set ℕ)}

/-- Ideal laws allowing the full power set. -/
structure WeakLaw (I : Set (Set ℕ)) : Prop where
  /-- Smallness passes to subsets. -/
  lower : ∀ {s t}, s ⊆ t → t ∈ I → s ∈ I
  /-- The union of two small sets is small. -/
  union : ∀ {s t}, s ∈ I → t ∈ I → s ∪ t ∈ I
  /-- Finite sets are small. -/
  finite : ∀ {s : Set ℕ}, s.Finite → s ∈ I

/-- The full ideal is allowed. -/
theorem full : WeakLaw univ := ⟨fun _ _ ↦ trivial, fun _ _ ↦ trivial, fun _ ↦ trivial⟩

/-- In the proper case we recover the usual ideal laws. -/
theorem WeakLaw.law (hi : WeakLaw I) (hp : I ≠ univ) : Law I :=
  ⟨fun h ↦ hp (eq_univ_of_forall fun _ ↦ hi.lower (subset_univ _) h),
    hi.lower, hi.union, hi.finite⟩

/-- A tall ideal admits an infinite set of indices on which the
values of any function form a small set. -/
theorem WeakLaw.thin (hi : WeakLaw I) (ht : Tall I) (g : ℕ → ℕ) :
    ∃ E : Set ℕ, E.Infinite ∧ g '' E ∈ I := by
  by_cases hp : I = univ
  · exact ⟨univ, infinite_univ, hp.symm ▸ mem_univ _⟩
  have h := hi.law hp
  exact (Timing.not_below_iff h Timing.law_fin).mp ((Timing.tall_iff h).mp ht) g

/-- The three ideals are nested in order of increasing permissiveness. -/
structure Nested (B H T : Set (Set ℕ)) : Prop where
  /-- Cofinite capture. -/
  cofinite : WeakLaw B
  /-- Infinite intersection. -/
  infinite : WeakLaw H
  /-- Nonempty intersection. -/
  hit : WeakLaw T
  /-- Cofinite capture implies infinite intersection. -/
  first : B ⊆ H
  /-- Infinite intersection implies nonempty intersection. -/
  second : H ⊆ T

/-- A disjoint array realizes all three prescribed ideals at once. -/
def Displays {X : Type*} [TopologicalSpace X] (x : X) (B H T : Set (Set ℕ)) : Prop :=
  ∃ s, Rows x s ∧ Pairwise (Disjoint on s) ∧ rowIdeal .cofinite x s = B ∧
    rowIdeal .infinite x s = H ∧ rowIdeal .hit x s = T

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}

/-- Every row ideal satisfies the weak ideal laws. -/
theorem weakLaw (hs : Rows x s) (q : Portion) : WeakLaw (rowIdeal q x s) :=
  ⟨rowIdeal.lower, rowIdeal.union, rowIdeal.finite hs⟩

/-- The nesting conditions are necessary in every space. -/
theorem Displays.nested (hd : Displays x B H T) : Nested B H T := by
  obtain ⟨s, hs, -, rfl, rfl, rfl⟩ := hd
  exact ⟨weakLaw hs _, weakLaw hs _, weakLaw hs _, rowIdeal.cofinite_subset hs,
    rowIdeal.infinite_subset⟩

/-- Every disjoint sequence of B-sets has a subunion in B indexed by a
set satisfying P. Empty blocks are permitted. -/
def Subunions (B : Set (Set ℕ)) (P : Set ℕ → Prop) : Prop :=
  ∀ a : ℕ → Set ℕ, (∀ n, a n ∈ B) → Pairwise (Disjoint on a) →
    ∃ E, P E ∧ (⋃ n ∈ E, a n) ∈ B

/-- A finite input set at n asks for the single label g n in an H-set.
An infinite input asks instead for infinite intersection with a T-set.
The indices of successful requests must include a set satisfying P. -/
def Mixed (H T : Set (Set ℕ)) (P : Set ℕ → Prop) : Prop :=
  ∀ (g : ℕ → ℕ) (b : ℕ → Set ℕ), (∀ n, b n ∈ T) →
    ∃ M ∈ H, ∃ L ∈ T, ∃ E, P E ∧
      ∀ n ∈ E, ((b n).Finite ∧ g n ∈ M) ∨ (b n ∩ L).Infinite

/-- One T-set meets infinitely many of the given infinite T-sets
in infinite sets. -/
def MeetsInfinitely (T : Set (Set ℕ)) : Prop :=
  ∀ b : ℕ → Set ℕ, (∀ n, b n ∈ T ∧ (b n).Infinite) →
    ∃ L ∈ T, {n | (b n ∩ L).Infinite}.Infinite

end TopologyByExample.Alpha.Triple
