/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen, Related Result 64: a chain of continuum many infinite sets of naturals

This file records the claims of the Related Result that builds, from an enumeration of the rationals, a family
of `𝔠` infinite subsets of `ω` that is a chain under strict inclusion, and then states the general remark that
every infinite set has a chain of strict inclusions in its power set larger than itself. The cut sets are the
local definition `rationalCut`: the set of indices of enumerated rationals that lie below a given real. The
enumeration is a parameter of each claim, and the claims are stated for every bijection from `ω` onto the
rationals, which covers the book's fixed enumeration. The book's "one can show" remark is stated as a claim,
with its proof left out, as in the book. Nothing here is proved in this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 64 (local notion). For an enumeration `q` of the rationals and a real `r`, the
set of indices `n` with `q n ≤ r`; this is the book's set `C_r`. -/
def rationalCut (q : ℕ → ℚ) (r : ℝ) : Set ℕ :=
  {n | (q n : ℝ) ≤ r}

/-- Halbeisen, Related Result 64, first claim. For an enumeration of the rationals and reals `r₀ < r₁`, the
cut set at `r₀` is strictly contained in the cut set at `r₁`, and the difference of the two is countably
infinite. -/
def RelatedResult.rationalCut_strict_subset_and_difference_countably_infinite : Prop :=
  ∀ q : ℕ → ℚ, Function.Bijective q → ∀ r₀ r₁ : ℝ, r₀ < r₁ →
    rationalCut q r₀ ⊂ rationalCut q r₁ ∧
      Cardinal.mk ↥(rationalCut q r₁ \ rationalCut q r₀) = Cardinal.aleph0

/-- Halbeisen, Related Result 64, second claim. For an enumeration of the rationals, the family of all cut
sets consists of infinite subsets of `ω`, is totally ordered by strict inclusion, and has exactly `𝔠`
members. -/
def RelatedResult.rationalCut_family_chain_in_infSubsets_of_size_continuum : Prop :=
  ∀ q : ℕ → ℚ, Function.Bijective q →
    Set.range (rationalCut q) ⊆ infSubsets (Set.univ : Set ℕ) ∧
      IsChain (· ⊂ ·) (Set.range (rationalCut q)) ∧
        Cardinal.mk ↥(Set.range (rationalCut q)) = 𝔠

/-- Halbeisen, Related Result 64, general remark. For every infinite set `M`, the power set of `M` ordered by
strict inclusion contains a chain whose cardinality is strictly greater than that of `M`. -/
def RelatedResult.powerset_chain_larger_than_base : Prop :=
  ∀ (M : Type u) [Infinite M], ∃ L : Set (Set M),
    IsChain (· ⊂ ·) L ∧ Cardinal.mk M < Cardinal.mk ↥L

end Halbeisen
