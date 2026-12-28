/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Hits

/-!
# A trace system for each fixed deletion budget

Use Moore's concrete lower trace and coherent sequence. Intersections of countably
many clubs yield simultaneous hits for any countable list of unbounded sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

/-- A prescribed budget at each minimum, without a global budget. -/
theorem local_system (k : Ω → ℕ) :
    ∃ A : Ω → Set Ω, (∀ b, A b ⊆ Iio b) ∧ ∀ U : Set Ω, ¬BddAbove U →
      OnClub fun b ↦ HitsIf A (LocalBudget lowerTrace k) b U := by
  obtain ⟨z, hz⟩ := exists_linearIndependent_omegaOne
  choose I ho hn hg using fun y ↦ exists_window (k y)
  exact ⟨selected OmegaOne.coherentSeq lowerTrace z I, fun _ _ ha ↦ ha.2.1,
    fun _ hu ↦ local_hits coherentFTO_coherentSeq lowerTraceAxioms hz ho hn hg hu⟩

/-- For each fixed bound on the size of a deletion, one trace system hits every
unbounded set on a club. -/
theorem fixed_budget (k : ℕ) :
    ∃ A : Ω → Set Ω, (∀ b, A b ⊆ Iio b) ∧ ∀ U : Set Ω, ¬BddAbove U →
      OnClub fun b ↦ HitsUpTo A k b U := by
  obtain ⟨A, ha, hu⟩ := local_system fun _ ↦ k
  refine ⟨A, ha, fun U hU ↦ (hu U hU).mono fun b hb θ ht F hF hk ↦ ?_⟩
  exact hb θ ht F hF fun _ ↦ (Finset.card_filter_le _ _).trans hk

/-- Countably many unbounded sets can be met at the same limits with a common budget. -/
theorem fixed_budget_simultaneous (k : ℕ) :
    ∃ A : Ω → Set Ω, (∀ b, A b ⊆ Iio b) ∧
      ∀ U : ℕ → Set Ω, (∀ n, ¬BddAbove (U n)) →
        ∃ C : Set Ω, IsClub C ∧ ∀ b ∈ C, IsSuccLimit b ∧ ∀ n, ∀ θ < b,
          ∀ F : Finset Ω, (∀ t ∈ F, b < t) → F.card ≤ k →
            ∃ a ∈ U n, θ < a ∧ a ∈ A b ∧ ∀ t ∈ F, a ∉ A t := by
  obtain ⟨A, ha, hh⟩ := fixed_budget k
  exact ⟨A, ha, fun U hu ↦ OnClub.all (fun i ↦ hh (U i) (hu i))⟩

end TopologyByExample.DowkerBounded
