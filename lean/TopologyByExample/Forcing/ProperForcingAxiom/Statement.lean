/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CountableSupport
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# The proper forcing axiom inside a model

The proper forcing axiom in a transitive model. It implies Martin's axiom for `ℵ₁` dense sets.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ClubProperAndPFA

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Internal `PFAIn M`, `pfaIn_implies_martinAxiomAleph1In`, and `pfaSentence` -/

/-- There are filters of `Q` in `N` which meet all members of a family of `ℵ₁` dense sets. -/
def HasFiltersIn (N : Set ZFSet.{u}) [TransitiveModel N] (Q : ForcingPoset N) : Prop :=
  ∀ 𝒟 ∈ N, HasInjectionIn N 𝒟 (aleph1In N) → (∀ D ∈ 𝒟, Q.IsDense D) →
    ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D

/-- For every proper forcing poset `poset` in `M` and every family `𝒟 ∈ M` of `≤ ℵ₁^M`-many dense
subsets of `poset`, there exists a filter `H ∈ M` on `poset` meeting every `D ∈ 𝒟`. -/
def PFAIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), IsProperIn M poset →
    ∀ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) → (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

/-- `PFA` implies `MA(ℵ₁)` inside any transitive model `M` (via `isProperIn_of_hasCCC`). -/
theorem pfaIn_implies_martinAxiomAleph1In (hPFA : PFAIn M) : MartinAxiomAleph1In M :=
  fun poset hCCC _ 𝒟 h𝒟M h𝒟Inj h𝒟Dense =>
    hPFA poset (isProperIn_of_hasCCC poset hCCC) 𝒟 h𝒟M h𝒟Inj h𝒟Dense

end ClubProperAndPFA

end TopologyByExample.Forcing
