/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters

/-!
# Extending infinite nowhere MAD families

Hrušák's definition of an almost disjoint family in Chapter 19 of *Open Problems
in Topology II* requires the family itself to be infinite. This condition rules out
the obstruction from the singleton family containing all of ℕ in TBE-OP-2998.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.NowhereMadExtension

open Set BetaNatAndUltrafilters TopologyByExample.CardinalCharacteristics

/-- Under RPC(ω), does every infinite nowhere MAD family extend to a completely
separable MAD family? This is Problem 4 of Hrušák's chapter. -/
@[expose] public def infiniteFamilyExtension : Prop :=
  EveryMadFamilyIplusAdRefinement →
    ∀ ℬ : Set (Set ℕ), ℬ.Infinite → CardinalCharacteristics.IsAlmostDisjointFamily ℬ →
      (∀ X : Set ℕ,
        (∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ ℬ → (X \ ⋃ a ∈ F, a).Infinite) →
        ∃ Y ⊆ X, Y.Infinite ∧ ∀ b ∈ ℬ, AlmostDisjoint Y b) →
      ∃ 𝒜 : Set (Set ℕ), ℬ ⊆ 𝒜 ∧ IsCompletelySeparableMAD 𝒜

end TopologyByExample.OpenProblems.NowhereMadExtension
