/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Prod
public import Mathlib.GroupTheory.Perm.Fin

/-!
# Transpositions in the symmetric group on three letters

The same elementary facts about transpositions are used by the two-way
contact graphs and the three-way contact hypergraphs.

The facts about transpositions are adapted from Evgenii Pavlov's `HomeomorphismProfilesPart03`,
`HomeomorphismProfilesPart04` and `HomeomorphismProfilesPart06Engine`, written by
Antigravity (Google's Gemini 4 Neon) working under their direction. The induction principle
replaces their use of words in the transpositions, and the connectedness of product graphs
generalises their arguments for the two products in the first two files.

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

/-- Starting at the identity, right multiplication by transpositions reaches every
permutation. -/
public theorem s3_induction {P : S3 → Prop} (base : P 1)
    (step : ∀ σ τ, IsTransp τ → P σ → P (σ * τ)) (σ : S3) : P σ := by
  have first (τ) (h : IsTransp τ) : P τ := by simpa using step 1 τ h base
  rcases s3_gen_transp σ with rfl | h | ⟨τ, ρ, ht, hr, rfl⟩
  · exact base
  · exact first _ h
  · exact step τ ρ hr (first _ ht)

/-- A product graph is connected if it contains all edges within each copy of the
connected second factor and the transposition edges over the identity. -/
public theorem s3_connected_prod {G : Type} [Group G] {S : G → Prop} {T : S3 × G → Prop}
    (connected : ∀ P : G → Prop, (∀ x y, S (x⁻¹ * y) → (P x ↔ P y)) → ∀ x y, P x ↔ P y)
    (vert : ∀ g, S g → T (1, g)) (horiz : ∀ τ, IsTransp τ → T (τ, 1))
    (P : S3 × G → Prop) (hP : ∀ x y, T (x⁻¹ * y) → (P x ↔ P y)) (x y) : P x ↔ P y := by
  have fiber (σ : S3) (v : G) : P (σ, v) ↔ P (σ, 1) := by
    refine connected (fun w ↦ P (σ, w)) ?_ v 1
    intro a b h
    apply hP
    simpa only [Prod.inv_mk, Prod.mk_mul_mk, inv_mul_cancel] using vert _ h
  have row : ∀ σ, P (σ, 1) ↔ P (1, 1) := by
    refine s3_induction Iff.rfl ?_
    intro σ τ ht ih
    refine (hP _ _ ?_).symm.trans ih
    simpa only [Prod.inv_mk, Prod.mk_mul_mk, inv_mul_cancel, inv_mul_cancel_left] using horiz _ ht
  exact ((fiber x.1 x.2).trans (row x.1)).trans ((fiber y.1 y.2).trans (row y.1)).symm

end TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups
