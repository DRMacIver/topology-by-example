/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialProducts.Factors
public import TopologyByExample.Theorems.DistributivityCompactum

/-!
# Small products of sequentially compact spaces

For each coordinate, the infinite sets of indices along which that coordinate
converges form a dense open family under almost inclusion. Fewer than 𝔥 of
these families have dense intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.SequentialProducts

open CardinalCharacteristics EncyclopediaAndHandbook

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)]

private def good (x : ℕ → ∀ i, X i) (i : I) : Set (Set ℕ) :=
  {A | A.Infinite ∧ ∃ p : X i, ∀ U ∈ 𝓝 p, {n ∈ A | x n i ∉ U}.Finite}

private theorem good_dense (x : ℕ → ∀ i, X i) (i : I) (h : SeqCompactSpace (X i)) :
    DenseOpenFamily (good x i) := by
  refine ⟨fun _ ha ↦ ha.1, ?_, ?_⟩
  · rintro A ⟨-, p, hp⟩ B hB hBA
    refine ⟨hB, p, fun U hU ↦ ((hp U hU).union hBA).subset ?_⟩
    rintro n ⟨hn, hnu⟩
    by_cases ha : n ∈ A
    · exact Or.inl ⟨ha, hnu⟩
    · exact Or.inr ⟨hn, ha⟩
  · intro A hA
    obtain ⟨φ, hφ, hmem⟩ := increasing hA
    obtain ⟨p, -, ψ, hψ, hp⟩ := isSeqCompact_univ
      (x := fun k ↦ x (φ k) i) fun _ ↦ mem_univ _
    refine ⟨range (φ ∘ ψ), ⟨infinite_range_of_injective (hφ.comp hψ).injective,
      p, fun U hU ↦ ?_⟩, range_subset_iff.mpr fun n ↦ hmem (ψ n)⟩
    have he := hp.eventually hU
    rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at he
    refine (he.image (φ ∘ ψ)).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, hn, rfl⟩

/-- A product of fewer than 𝔥 sequentially compact spaces is sequentially compact. -/
theorem product_seqCompact (hI : #I < distributivityNumber)
    (hs : ∀ i, SeqCompactSpace (X i)) : SeqCompactSpace (∀ i, X i) := by
  constructor
  intro x _
  have hex : ∃ A : Set ℕ, A.Infinite ∧ ∀ i, A ∈ good x i := by
    by_contra! hn
    apply hI.not_ge
    refine le_trans (csInf_le' ⟨range (good x), ?_, ⟨univ, infinite_univ, ?_⟩, rfl⟩)
      mk_range_le
    · rintro _ ⟨i, rfl⟩
      exact good_dense x i (hs i)
    · intro A _ hA
      obtain ⟨i, hi⟩ := hn A hA
      exact ⟨_, mem_range_self i, hi⟩
  obtain ⟨A, hA, hg⟩ := hex
  choose p hp using fun i ↦ (hg i).2
  obtain ⟨φ, hφ, hmem⟩ := increasing hA
  refine ⟨p, mem_univ _, φ, hφ, tendsto_pi_nhds.mpr fun i ↦ ?_⟩
  intro U hU
  change ∀ᶠ n in atTop, x (φ n) i ∈ U
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
  exact ((hp i U hU).preimage hφ.injective.injOn).subset fun n hn ↦ ⟨hmem n, hn⟩

end TopologyByExample.OpenProblems.Resolved.SequentialProducts
