/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import TopologyByExample.Crosswalk.AssertDecl

public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# Finite selection from countable ω-covers below the dominating number

The lower bound in Scheepers and Tsaban, *The combinatorics of Borel covers*,
Theorem 27(3), applies to countable ω-covers with any prescribed property of
their members. Enumerate each row and record, for each finite subset, a sequence
of indices covering it. Below 𝔡 one can choose lengths of initial segments escaping
all these sequences. The selected sets still form an ω-cover.

When 𝔡 > ℵ₁ this gives uncountable sets of reals with the Borel selection property.
Thus we obtain the negative consistency direction of TBE-OP-0772.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set Cardinal Filter
open TopologyByExample.CardinalCharacteristics TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.SmallOmegaCovers

/-- Countable ω-covers by sets satisfying the predicate `P`. -/
@[expose] public def covers {X : Type} (P : Set X → Prop) : Set (Set (Set X)) :=
  {𝒰 | IsOmegaCover 𝒰 ∧ 𝒰.Countable ∧ ∀ U ∈ 𝒰, P U}

/-- Each infinite space of size below 𝔡 has finite selection for countable
ω-covers, with any common condition on the covering sets. -/
public theorem sfin_of_small {X : Type} [Infinite X]
    (hX : #X < CardinalCharacteristics.dominatingNumber) (P : Set X → Prop) :
    SelectionSfin (covers P) (covers P) := by
  classical
  intro 𝒰 h
  choose e he using fun n => (h n).2.1.exists_eq_range (h n).1.nonempty
  have hs (F : Finset X) (n : ℕ) : ∃ k, (F : Set X) ⊆ e n k := by
    obtain ⟨U, hu, hsub⟩ := (h n).1.finite_subset F
    rw [he n] at hu
    obtain ⟨k, rfl⟩ := hu
    exact ⟨k, hsub⟩
  choose f hf using hs
  have hsmall : #(range f) < CardinalCharacteristics.dominatingNumber :=
    mk_range_le.trans_lt ((mk_finset_of_infinite X).trans_lt hX)
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt hsmall
  let 𝒱 (n : ℕ) := e n '' Iio (g n)
  have hfin (n : ℕ) : (𝒱 n).Finite := (finite_Iio (g n)).image _
  have hsub (n : ℕ) : 𝒱 n ⊆ 𝒰 n := by rw [he n]; exact image_subset_range _ _
  have hω (F : Finset X) : ∃ V ∈ ⋃ n, 𝒱 n, (F : Set X) ⊆ V := by
    have hex : ∃ n, f F n < g n := by
      by_contra! hle
      exact hg (f F) (mem_range_self _) (Eventually.of_forall hle)
    obtain ⟨n, hn⟩ := hex
    exact ⟨e n (f F n), mem_iUnion.mpr ⟨n, f F n, hn, rfl⟩, hf F n⟩
  refine ⟨𝒱, fun n => ⟨hfin n, hsub n⟩, ⟨⟨?_, ?_, ?_⟩, hω⟩,
    countable_iUnion fun n => (hfin n).countable, ?_⟩
  · obtain ⟨V, hv, -⟩ := hω ∅
    exact ⟨V, hv⟩
  · intro x
    obtain ⟨V, hv, hx⟩ := hω {x}
    exact ⟨V, hv, hx (by simp)⟩
  · intro hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact (h n).1.not_univ (hsub n hn)
  · intro V hv
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact (h n).2.2 V (hsub n hn)

/-- If 𝔡 differs from ℵ₁, every ℵ₁-sized set of reals is a counterexample
to the countability conclusion in TBE-OP-0772. -/
public theorem not_borel_conjecture (h : ¬ CardinalCharacteristics.dominatingNumber = aleph 1) :
    ¬ SelectionAndReals.BorelConjectureForSfinBorelOmega := by
  have hd : ℵ₁ < CardinalCharacteristics.dominatingNumber :=
    lt_of_le_of_ne (aleph_one_le_boundingNumber.trans boundingNumber_le_dominatingNumber)
      (Ne.symm h)
  obtain ⟨S, hs⟩ := le_mk_iff_exists_set.mp (aleph_one_le_continuum.trans mk_real.ge)
  have : Infinite S := infinite_iff.mpr (aleph0_lt_aleph_one.le.trans hs.ge)
  intro hc
  have hct := hc S (sfin_of_small (hs.trans_lt hd) _)
  exact aleph0_lt_aleph_one.not_ge (hs.ge.trans hct.le_aleph0)

assert_standard_axioms not_borel_conjecture

end TopologyByExample.OpenProblems.Resolved.SmallOmegaCovers
