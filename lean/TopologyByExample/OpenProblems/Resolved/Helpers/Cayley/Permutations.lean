/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.List.Basic
public import Mathlib.GroupTheory.Perm.Fin

/-!
# Transpositions in the symmetric group on three letters

The same elementary facts about transpositions are used by the two-way
contact graphs and the three-way contact hypergraphs.

These facts are adapted from Evgenii Pavlov's `HomeomorphismProfilesPart03`,
`HomeomorphismProfilesPart04` and `HomeomorphismProfilesPart06Engine`, written by
Antigravity (Google's Gemini 4 Neon) working under their direction.

This file was factored out and revised by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups

/-- The symmetric group on three letters. -/
public abbrev S3 := Equiv.Perm (Fin 3)

/-- The nonidentity involutions of the symmetric group on three letters. -/
public abbrev IsTransp (σ : S3) : Prop := σ ≠ 1 ∧ σ * σ = 1

/-- Conjugation preserves the set of transpositions. -/
public theorem isTransp_conj (π σ : S3) : IsTransp (π⁻¹ * σ * π) ↔ IsTransp σ := by
  revert π σ; decide

/-- There are three transpositions. -/
public theorem isTransp_card : (Finset.univ.filter IsTransp).card = 3 := by decide

/-- The swap of zero and one is a transposition. -/
public theorem isTransp_swap01 : IsTransp (Equiv.swap (0 : Fin 3) 1) := by decide

/-- Every permutation is a product of at most two transpositions. -/
public theorem s3_gen_transp (σ : S3) :
    σ = 1 ∨ IsTransp σ ∨ ∃ τ₁ τ₂, IsTransp τ₁ ∧ IsTransp τ₂ ∧ σ = τ₁ * τ₂ := by
  revert σ; decide

/-- A product of two transpositions is not a transposition. -/
public theorem isTransp_mul_not_transp {σ τ : S3} (hσ : IsTransp σ) (hτ : IsTransp τ) :
    ¬IsTransp (σ * τ) := by
  revert σ τ; decide

/-- Every permutation of three letters has order dividing six. -/
public theorem s3_order_div_6 (σ : S3) : σ ^ 6 = 1 := by
  revert σ; decide

/-- A product with the symmetric group on three letters is noncommutative. -/
public theorem not_comm_prod (G : Type) [Group G] :
    ¬∀ a b : S3 × G, a * b = b * a := by
  intro h
  have he := congrArg Prod.fst (h (Equiv.swap 0 1, 1) (Equiv.swap 0 2, 1))
  change (Equiv.swap 0 1 : S3) * Equiv.swap 0 2 = Equiv.swap 0 2 * Equiv.swap 0 1 at he
  exact absurd he (by decide)

/-- The three transpositions as a finite set. -/
@[expose] public def s3TranspSet : Finset S3 := Finset.univ.filter IsTransp

/-- Write each permutation as a word in the transpositions. -/
public theorem s3_gen_by_transp (σ : S3) :
    ∃ l : List S3, (∀ τ ∈ l, IsTransp τ) ∧ l.prod = σ := by
  rcases s3_gen_transp σ with rfl | h | ⟨τ, ρ, ht, hr, rfl⟩
  · exact ⟨[], by simp, rfl⟩
  · exact ⟨[σ], by simpa using h, by simp⟩
  · exact ⟨[τ, ρ], by simpa using And.intro ht hr, by simp⟩

end TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups
