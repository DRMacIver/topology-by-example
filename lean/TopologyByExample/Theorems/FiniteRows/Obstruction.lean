/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.FiniteRows.Pairing
import Mathlib.SetTheory.Cardinal.SchroederBernstein
import all TopologyByExample.Theorems.CoverGames

/-!
# A compact-cover obstruction from uncountably many rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open CoverGames

universe u v

variable {X : Type u} [TopologicalSpace X] {I : Type v}

/-- Suppose each row is a sequence with closed tails that eventually leaves
every compact set. If arbitrary finite selections in each row fit in a
single compact set, an uncountable family of rows with distinct binary
codes prevents k-Lindelöfness. The rows need not be disjoint. -/
theorem not_kLindelof_of_code [Uncountable I] (code : I ↪ (ℕ → Bool)) (p : I → ℕ → X)
    (closed : ∀ i n, IsClosed (p i '' Ici n))
    (escape : ∀ K : Set X, IsCompact K → ∀ i, (p i ⁻¹' K).Finite)
    (fit : ∀ s : I → Set ℕ, (∀ i, (s i).Finite) →
      ∃ K : Set X, IsCompact K ∧ ∀ i, p i '' s i ⊆ K) :
    ¬CountableSubcover .compact X := by
  classical
  obtain ⟨d, hd⟩ := pair_bounds code
  let U (i j : I) := (p i '' Ici (d i j) ∪ p j '' Ici (d i j))ᶜ
  let 𝒰 := {V | ∃ i j, i ≠ j ∧ U i j = V}
  have cov : Covers .compact 𝒰 := by
    intro K hk
    choose k hb using fun i ↦ (escape K hk i).bddAbove
    obtain ⟨i, j, hij, hi, hj⟩ := hd (fun i ↦ k i + 1)
    refine ⟨U i j, ⟨i, j, hij, rfl⟩, ?_⟩
    rintro _ hx (⟨n, hn, rfl⟩ | ⟨n, hn, rfl⟩)
    · exact (not_lt_of_ge (hb i hx)) (hi.trans hn)
    · exact (not_lt_of_ge (hb j hx)) (hj.trans hn)
  have leg : Legal .compact 𝒰 := by
    obtain ⟨V, hv, -⟩ := cov _ isCompact_empty
    refine ⟨⟨V, hv⟩, ?_, ?_, cov⟩
    · rintro _ ⟨i, j, -, rfl⟩
      exact ((closed i _).union (closed j _)).isOpen_compl
    · rintro _ ⟨i, j, -, he⟩
      have hx : p i (d i j) ∈ U i j := he.symm ▸ mem_univ _
      exact hx (Or.inl (mem_image_of_mem _ self_mem_Ici))
  intro h
  obtain ⟨V, hv, hc, hcov⟩ := h.out 𝒰 leg
  have : Countable V := hc.to_subtype
  choose a b hn he using (fun v : V ↦ show ∃ i j, i ≠ j ∧ U i j = v.val from hv v.property)
  obtain ⟨s, hf, hs⟩ := mark_countable d ((countable_range a).union (countable_range b))
  obtain ⟨K, hk, hK⟩ := fit s hf
  obtain ⟨W, hw, hw'⟩ := hcov _ hk
  let v : V := ⟨W, hw⟩
  have hu : K ⊆ U (a v) (b v) := (he v).symm ▸ hw'
  rcases hs (a v) (Or.inl (mem_range_self v)) (b v) (Or.inr (mem_range_self v)) (hn v)
    with hm | hm
  · exact hu (hK _ (mem_image_of_mem _ hm)) (Or.inl (mem_image_of_mem _ self_mem_Ici))
  · exact hu (hK _ (mem_image_of_mem _ hm)) (Or.inr (mem_image_of_mem _ self_mem_Ici))

/-- In a k-Lindelöf space only countably many sequences can have closed
tails, escape all compact sets, and admit simultaneous compact bounds on
the choices of arbitrarily many finite initial segments. -/
theorem countable_of_finite_selections (h : CountableSubcover .compact X) (p : I → ℕ → X)
    (closed : ∀ i n, IsClosed (p i '' Ici n))
    (escape : ∀ K : Set X, IsCompact K → ∀ i, (p i ⁻¹' K).Finite)
    (fit : ∀ s : I → Set ℕ, (∀ i, (s i).Finite) →
      ∃ K : Set X, IsCompact K ∧ ∀ i, p i '' s i ⊆ K) : Countable I := by
  by_contra hn
  have : Uncountable I := ⟨hn⟩
  rcases Embedding.total I (ℕ → Bool) with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
  · exact not_kLindelof_of_code e p closed escape fit h
  have : Uncountable (ℕ → Bool) := by
    constructor
    intro h
    obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
    obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
    have := congrFun hn n
    simp at this
  refine not_kLindelof_of_code (Embedding.refl _) (p ∘ e)
    (fun i ↦ closed (e i)) (fun K hk i ↦ escape K hk (e i)) ?_ h
  intro s hs
  obtain ⟨K, hk, hm⟩ := fit (s ∘ invFun e) fun _ ↦ hs _
  refine ⟨K, hk, fun i ↦ ?_⟩
  simpa only [Function.comp_apply, leftInverse_invFun e.injective i] using hm (e i)

end TopologyByExample.FiniteRows
