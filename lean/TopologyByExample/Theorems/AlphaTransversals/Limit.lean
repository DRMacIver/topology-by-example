/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTransversals.Fubini
public import TopologyByExample.Theorems.AlphaSums.Powers

/-!
# One rule strictly above all the finite powers

Use Fin as outer ideal with a different finite power in each column.
Each fixed finite power reduces to every sufficiently late column and
therefore to the sum. This sum is still a well-founded iteration, so it
does not dominate the tree rule.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal

namespace TopologyByExample.Alpha.Timing

/-- The Fubini sum of countably many timing ideals over Fin. -/
def limit (K : ℕ → Set (Set ℕ)) : Set (Set ℕ) :=
  {S | {i | {j | Nat.pair i j ∈ S} ∉ K i}.Finite}

variable {I : Set (Set ℕ)} {K : ℕ → Set (Set ℕ)}

/-- A proper ideal containing all finite sets. -/
theorem law_limit (h : ∀ i, Law (K i)) : Law (limit K) where
  proper := fun he ↦ infinite_univ (Set.Finite.subset he fun i _ ↦ (h i).proper)
  lower := fun hs ht ↦ Set.Finite.subset ht fun i he hm ↦
    he ((h i).lower (preimage_mono (f := Nat.pair i) hs) hm)
  union := by
    intro S T hs ht
    refine (Set.Finite.union hs ht).subset ?_
    intro i hm
    by_cases he : {j | Nat.pair i j ∈ S} ∈ K i
    · exact .inr fun hh ↦ hm ((h i).union he hh)
    exact .inl he
  finite := by
    intro S hs
    refine finite_empty.subset fun i hi ↦ hi ((h i).finite ?_)
    exact hs.preimage (show Function.Injective (Nat.pair i) from
      fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2).injOn

/-- Each eventual lower bound reduces to the sum. -/
theorem below_limit (h : ∃ N, ∀ i ≥ N, Below I (K i)) : Below I (limit K) := by
  obtain ⟨N, he⟩ := h
  choose g hg using fun i ↦ he (max i N) (le_max_right i N)
  let f (k : ℕ) := g k.unpair.1 k.unpair.2
  refine ⟨f, fun S hs ↦ (finite_Iio N).subset fun i hi ↦ ?_⟩
  apply mem_Iio.mpr
  by_contra! hle
  apply hi
  simpa only [max_eq_left hle, preimage, f, Nat.unpair_pair, mem_ofPred_eq] using hg i S hs

/-- Stability of each of the finite powers. -/
theorem stable_stage (n : ℕ) : StableSelectors (stage n) := by
  cases n with
  | zero => exact stable_fin
  | succ n => exact stable_fubini (law_stage n)

/-- All the finite powers lie strictly below their sum. -/
theorem stage_lt_limit (n : ℕ) :
    Below (stage n) (limit stage) ∧ ¬ Below (limit stage) (stage n) := by
  have he (m) : Below (stage m) (limit stage) :=
    below_limit ⟨m, fun _ h ↦ stage_below_iff.mpr h⟩
  exact ⟨he n, fun h ↦ not_below_previous n ((he _).trans h)⟩

/-- The sum belongs to both classes used for the selection theorems. -/
theorem limit_stage :
    Law (limit stage) ∧ Iterated (limit stage) ∧ StableSelectors (limit stage) :=
  ⟨law_limit law_stage,
    iterated_finite.product (K := stage) iterated_stage,
    stable_fubini_sum law_fin law_stage stable_stage⟩

end TopologyByExample.Alpha.Timing
