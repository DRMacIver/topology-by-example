/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV

/-!
# Towers whose differences can be uniformised

Let `A` be an increasing tower of length `ω₁` and let `C` be a club. The differences `A δ \ A γ`
for consecutive points `γ < δ` of `C` are almost disjoint. The principle of this file asks for a
tower such that, for every club without consecutive ordinals and all sets `h γ`, one set of natural
numbers agrees with `h γ` at almost all points of `A δ \ A γ`, for all consecutive points `γ < δ`
of the club.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OrdinalCombinatorics

/-- The set `W` agrees with `h γ` at almost all points of `A δ \ A γ`, for all consecutive points
`γ < δ` of `C`. -/
def UniformisesTower (A : TopologyByExample.OmegaOne → Set ℕ) (C : Set TopologyByExample.OmegaOne)
    (h : TopologyByExample.OmegaOne → Set ℕ) (W : Set ℕ) : Prop :=
  ∀ γ ∈ C, ∀ δ ∈ C, γ < δ → (∀ ξ ∈ C, γ < ξ → ¬ξ < δ) →
    ∀ᶠ n in atTop, n ∈ A δ → n ∉ A γ → (n ∈ W ↔ n ∈ h γ)

/-- There is an increasing tower `A` of length `ω₁` such that, for each club `C` which does not
contain consecutive ordinals, all families of sets on the differences of `A` along `C` can be
uniformised. -/
def ExistsUniformisingTower : Prop :=
  ∃ A : TopologyByExample.OmegaOne → Set ℕ, IsIncreasingOmega1Tower A ∧
    ∀ C : Set TopologyByExample.OmegaOne, IsClub C →
      (∀ γ ∈ C, ∀ δ ∈ C, γ < δ → ∃ ξ, γ < ξ ∧ ξ < δ) →
      ∀ h : TopologyByExample.OmegaOne → Set ℕ, ∃ W, UniformisesTower A C h W

end TopologyByExample.OrdinalCombinatorics
