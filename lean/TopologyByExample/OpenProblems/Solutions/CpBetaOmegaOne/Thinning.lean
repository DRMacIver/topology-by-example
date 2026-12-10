/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# A thinning lemma for finite sets of countable ordinals

Given a finite set `L α` of countable ordinals for every countable ordinal `α`, there is a
threshold `γ` such that above any countable ordinal there are arbitrarily large `α` whose set
`L α` has no element in the interval `(γ, b]`, for any prescribed `b`.

If not, iterating the failure along `ℕ` gives an increasing sequence `γ₀ < γ₁ < ⋯` and, for an
`α` beyond countably many thresholds, an element of `L α` in each interval `(γₘ, γₘ₊₁]`, so
`L α` would be infinite. This is a standard argument, written up here by the agents.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

/-- For every assignment of finite sets `L α` of countable ordinals there is a threshold `γ`
such that for every `b` and `c` some `α > c` has no element of `L α` in `(γ, b]`. -/
theorem exists_thinning (L : OmegaOne → Finset OmegaOne) :
    ∃ γ, ∀ b c : OmegaOne, ∃ α, c < α ∧ ∀ x ∈ L α, γ < x → b < x := by
  by_contra! h
  choose B C hBC using h
  obtain ⟨γ₀⟩ : Nonempty OmegaOne := inferInstance
  let γ : ℕ → OmegaOne := fun m ↦ B^[m] γ₀
  obtain ⟨α, -, hα⟩ := OmegaOne.exists_gt_and_forall_gt γ₀ fun m ↦ C (γ m)
  have hx : ∀ m, ∃ x ∈ L α, γ m < x ∧ x ≤ γ (m + 1) := fun m ↦ by
    obtain ⟨x, hx, h1, h2⟩ := hBC (γ m) α (hα m)
    exact ⟨x, hx, h1, by simpa [γ, Function.iterate_succ_apply'] using h2⟩
  choose x hxL hx1 hx2 using hx
  have hmono : StrictMono x := strictMono_nat_of_lt_succ fun m ↦ (hx2 m).trans_lt (hx1 (m + 1))
  exact (Set.infinite_range_of_injective hmono.injective).not_finite
    ((L α).finite_toSet.subset (range_subset_iff.2 hxL))

end TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne
