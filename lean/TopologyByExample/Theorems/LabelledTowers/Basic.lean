/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Theorems.QSetExtent

/-!
# Labelling the gaps of a tower by a Q-set

On each gap of a club a sequence of subsets of the integers reads the bits of
the label of the lower endpoint, modulo finite errors. A second sequence can
pick out every subinterval of a gap, with the same allowance for finite errors.
Both sequences work simultaneously on all the gaps of the club.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OrdinalCombinatorics

local notation "W₁" => TopologyByExample.OmegaOne

/-- On the gap from `γ` to `δ`, the set `W` selects the trace of `(a,b]`. -/
def SelectsInterval (A : W₁ → Set ℕ) (γ δ a b : W₁) (W : Set ℕ) : Prop :=
  (∀ᶠ m in atTop, m ∈ A b \ A a → m ∈ W) ∧
    (∀ᶠ m in atTop, m ∈ A a \ A γ → m ∉ W) ∧
    (∀ᶠ m in atTop, m ∈ A δ \ A b → m ∉ W)

/-- Every club admits a subclub (with zero added) on which countable families read
the labels and select the subintervals of the gaps. -/
def ExistsLabelledTower : Prop :=
  ∃ A : W₁ → Set ℕ, IsIncreasingOmega1Tower A ∧
    ∃ x : W₁ ↪ (ℕ → Bool), IsQSubset (range x) ∧
      ∀ C : Set W₁, IsClub C →
        ∃ D : Set W₁, IsClub D ∧ ⊥ ∈ D ∧ D ⊆ insert ⊥ C ∧
          ∃ H W : ℕ → Set ℕ, ∀ γ ∈ D, ∀ δ ∈ D, γ < δ → (∀ ξ ∈ D, γ < ξ → ¬ξ < δ) →
            (∀ n, ∀ᶠ m in atTop, m ∈ A δ \ A γ → (m ∈ H n ↔ x γ n = true)) ∧
            ∀ a b, γ ≤ a → a < b → b ≤ δ → ∃ k, SelectsInterval A γ δ a b (W k)

end TopologyByExample.OrdinalCombinatorics
