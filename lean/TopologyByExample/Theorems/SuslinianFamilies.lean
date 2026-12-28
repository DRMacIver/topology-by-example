/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitelySuslinianFamilies
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Positivity

/-!
# Counting disjoint subcontinua

The diameter thresholds 1/(n+1) convert finite Suslinianity to
countability for arbitrary disjoint collections of nondegenerate
subcontinua.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {S : Set X}

/-- An indexed family of pairwise disjoint nondegenerate subcontinua in
a finitely Suslinian set has countably many indices. -/
theorem IsFinitelySuslinian.countable_of_pairwiseDisjoint (h : IsFinitelySuslinian S)
    {ι : Type*} {s : Set ι} {A : ι → Set X} (hd : s.PairwiseDisjoint A)
    (ha : ∀ i ∈ s, A i ⊆ S ∧ IsCompact (A i) ∧ IsConnected (A i) ∧ (A i).Nontrivial) :
    s.Countable := by
  let t (n : ℕ) := {i ∈ s | 1 / ((n : ℝ) + 1) ≤ diam (A i)}
  have ht (n : ℕ) : (t n).Finite := by
    refine h.finite_of_pairwiseDisjoint (r := 1 / ((n : ℝ) + 1))
      (by positivity) (hd.subset (sep_subset _ _)) ?_
    intro i hi
    obtain ⟨hs, hk, hc, -⟩ := ha i hi.1
    exact ⟨hs, hk, hc, hi.2⟩
  apply (countable_iUnion fun n ↦ (ht n).countable).mono
  intro i hi
  obtain ⟨-, hk, -, hn⟩ := ha i hi
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (diam_pos hn hk.isBounded)
  exact mem_iUnion.mpr ⟨n, hi, hn.le⟩

/-- An unindexed family of disjoint nondegenerate subcontinua in the
space itself is countable. -/
theorem IsFinitelySuslinian.countable_subcontinua (h : IsFinitelySuslinian S)
    (𝒜 : Set (Set S)) (ha : ∀ A ∈ 𝒜, IsCompact A ∧ IsConnected A ∧ A.Nontrivial)
    (hd : 𝒜.PairwiseDisjoint id) : 𝒜.Countable :=
  h.univ.countable_of_pairwiseDisjoint hd fun A hA ↦ ⟨subset_univ _, ha A hA⟩

end TopologyByExample
