/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Basic.Countable.Basic
public import Mathlib.Basic.Finite.Prod
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Data.Fintype.Pi

/-!
# An independent family of continuum many Boolean functions on `ℕ`

We construct a family `χ A : ℕ → Bool`, indexed by the subsets `A` of `ℕ`, which is
*independent*: for finitely many distinct indices and arbitrary prescribed values there is a
point `n` at which every function of the family takes its prescribed value.

The construction is the classical one by codes. A *code* is a pair `(k, φ)` with `φ` a Boolean
function on the subsets of `{0, …, k - 1}` (given as characteristic functions); a set `A ⊆ ℕ`
evaluates the code `(k, φ)` to `φ (A ∩ {0, …, k - 1})`. Finitely many distinct sets have distinct
traces on some initial segment, so any finite pattern of values is realised by some code. The
codes form a countable set, and we transport the family to `ℕ` along an injection.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousED

/-- Boolean codes `(k, φ)`: a length `k` and a Boolean function on the subsets of
`{0, …, k - 1}`, given as characteristic functions. -/
abbrev BoolCode : Type := Σ k : ℕ, (Fin k → Bool) → Bool

open Classical in
/-- The trace of `A ⊆ ℕ` on `{0, …, k - 1}`, as a characteristic function. -/
def boolTrace (k : ℕ) (A : Set ℕ) : Fin k → Bool := fun i ↦ decide ((i : ℕ) ∈ A)

/-- The value of a Boolean code at a set `A ⊆ ℕ`. -/
def evalBoolCode (A : Set ℕ) (c : BoolCode) : Bool := c.2 (boolTrace c.1 A)

/-- Finitely many sets of naturals are separated by their traces on some initial segment. -/
theorem exists_boolTrace_injOn {I : Set (Set ℕ)} (hI : I.Finite) :
    ∃ k, ∀ A ∈ I, ∀ B ∈ I, boolTrace k A = boolTrace k B → A = B := by
  classical
  have hk : ∀ p : Set ℕ × Set ℕ, ∃ m : ℕ, p.1 ≠ p.2 → ¬ (m ∈ p.1 ↔ m ∈ p.2) := by
    intro p
    by_cases h : p.1 = p.2
    · exact ⟨0, fun h' ↦ (h' h).elim⟩
    · obtain ⟨m, hm⟩ : ∃ m, ¬ (m ∈ p.1 ↔ m ∈ p.2) := by
        by_contra hcon
        push Not at hcon
        exact h (Set.ext hcon)
      exact ⟨m, fun _ ↦ hm⟩
  choose m hm using hk
  obtain ⟨N, hN⟩ := ((hI.prod hI).image m).bddAbove
  refine ⟨N + 1, fun A hA B hB hAB ↦ ?_⟩
  by_contra hne
  have hle : m (A, B) ≤ N := hN ⟨(A, B), ⟨hA, hB⟩, rfl⟩
  have := congrFun hAB ⟨m (A, B), Nat.lt_succ_of_le hle⟩
  simp only [boolTrace, decide_eq_decide] at this
  exact hm (A, B) hne this

/-- Every finite pattern of values on finitely many sets is realised by some code. -/
theorem exists_boolCode (P : Finset (Set ℕ)) (s : Set ℕ → Bool) :
    ∃ c : BoolCode, ∀ A ∈ P, evalBoolCode A c = s A := by
  classical
  obtain ⟨k, hk⟩ := exists_boolTrace_injOn P.finite_toSet
  let φ : (Fin k → Bool) → Bool := fun t ↦
    if h : ∃ A ∈ P, boolTrace k A = t then s h.choose else false
  refine ⟨⟨k, φ⟩, fun A hA ↦ ?_⟩
  have hex : ∃ B ∈ P, boolTrace k B = boolTrace k A := ⟨A, hA, rfl⟩
  have hB : hex.choose = A := hk _ hex.choose_spec.1 _ hA hex.choose_spec.2
  change φ (boolTrace k A) = s A
  simp only [φ, dite_eq_left hex, hB]

/-- **An independent family.** There are Boolean functions `χ A` on `ℕ`, one for each `A ⊆ ℕ`,
such that for every finite set `P` of indices and every assignment `s` of values some point `n`
has `χ A n = s A` for all `A ∈ P`. -/
theorem exists_independent :
    ∃ χ : Set ℕ → ℕ → Bool, ∀ (P : Finset (Set ℕ)) (s : Set ℕ → Bool), ∃ n, ∀ A ∈ P,
      χ A n = s A := by
  obtain ⟨e, he⟩ := exists_injective_nat BoolCode
  have : Nonempty BoolCode := ⟨⟨0, fun _ ↦ false⟩⟩
  refine ⟨fun A n ↦ evalBoolCode A (invFun e n), fun P s ↦ ?_⟩
  obtain ⟨c, hc⟩ := exists_boolCode P s
  exact ⟨e c, fun A hA ↦ by simp only [leftInverse_invFun he c, hc A hA]⟩

end TopologyByExample.OpenProblems.Solutions.HomogeneousED
