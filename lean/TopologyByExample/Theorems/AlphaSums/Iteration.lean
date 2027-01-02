/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSums.Positive
public import Mathlib.Data.Nat.Pairing

/-!
# Well-founded sums of P⁺ ideals

Start at leaves with a single required inning. At a non-leaf, evaluate
all successor conditions on the same set of innings and ask for a positive
set of successes in the P⁺ ideal at that node. Arbitrary relabellings are
allowed. This includes Fubini sums with disjoint sets of innings.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal

namespace TopologyByExample.Alpha.Timing

/-- The ideal omitting one given inning. -/
def omitAt (i : ℕ) : Set (Set ℕ) := {S | i ∉ S}

/-- The sum of ideals on the same set of times. -/
def sumAlong (J : Set (Set ℕ)) (K : ℕ → Set (Set ℕ)) : Set (Set ℕ) :=
  {S | {i | S ∉ K i} ∈ J}

/-- A well-founded iteration of positive pseudointersection rules. -/
inductive Iterated : Set (Set ℕ) → Prop
  | leaf (i) : Iterated (omitAt i)
  | node {J K} (hj : Law J) (hp : PPlus J) (h : ∀ i, Iterated (K i)) :
      Iterated (sumAlong J K)

/-- At an intermediate stage the ideal need not contain every singleton. -/
structure WeakLaw (J : Set (Set ℕ)) : Prop where
  /-- Exclude the whole set. -/
  proper : univ ∉ J
  /-- Include the empty set. -/
  empty : ∅ ∈ J
  /-- Closed under taking subsets. -/
  lower : ∀ {s t : Set ℕ}, s ⊆ t → t ∈ J → s ∈ J
  /-- Closed under finite unions. -/
  union : ∀ {s t : Set ℕ}, s ∈ J → t ∈ J → s ∪ t ∈ J

variable {J : Set (Set ℕ)} {K : ℕ → Set (Set ℕ)}

/-- The sum is proper and closed under subsets and finite unions. -/
theorem weakLaw_sumAlong (hj : Law J) (hk : ∀ i, WeakLaw (K i)) :
    WeakLaw (sumAlong J K) where
  proper := by
    intro h
    exact hj.proper (hj.lower (fun i _ ↦ (hk i).proper) h)
  empty := hj.finite (finite_empty.subset fun i hi ↦ (hi (hk i).empty).elim)
  lower := by
    intro s t h he
    exact hj.lower (t := {i | t ∉ K i}) (fun i hi ht ↦ hi ((hk i).lower h ht)) he
  union := by
    intro s t h he
    refine hj.lower ?_ (hj.union h he)
    intro i hi
    by_cases hs : s ∈ K i
    · exact .inr fun ht ↦ hi ((hk i).union hs ht)
    exact .inl hs

/-- Every stage satisfies the weak ideal laws. -/
theorem Iterated.law (h : Iterated J) : WeakLaw J := by
  induction h with
  | leaf i =>
    exact ⟨fun h ↦ h (mem_univ _), notMem_empty _, fun he h hi ↦ h (he hi),
      fun hs ht hi ↦ hi.elim hs ht⟩
  | node hj _ _ ih => exact weakLaw_sumAlong hj ih

/-- The iteration is invariant under any map of the set of innings. -/
theorem Iterated.map (h : Iterated J) (f : ℕ → ℕ) : Iterated {S | f ⁻¹' S ∈ J} := by
  induction h with
  | leaf i => exact .leaf (f i)
  | node hj hp _ ih => exact .node hj hp ih

/-- One application of the rule, using each inning once. -/
theorem iterated_of_pPlus (hj : Law J) (hp : PPlus J) : Iterated J := by
  have he : sumAlong J omitAt = J := by
    ext s
    simp only [sumAlong, omitAt, mem_ofPred_eq, not_not, ofPred_mem_eq]
  exact he ▸ Iterated.node hj hp Iterated.leaf

/-- A Fubini sum with possibly different iterated rules in the columns. -/
theorem iterated_fubini (hj : Law J) (hp : PPlus J) (hk : ∀ i, Iterated (K i)) :
    Iterated {S | {i | {j | Nat.pair i j ∈ S} ∉ K i} ∈ J} :=
  .node hj hp fun i ↦ (hk i).map (Nat.pair i)

end TopologyByExample.Alpha.Timing
