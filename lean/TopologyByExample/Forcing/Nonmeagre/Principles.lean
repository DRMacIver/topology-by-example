/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Nonmeagre.Splitting
public import TopologyByExample.Vendor.TallIdealPart01

/-!
# Small splitting subfamilies of nonmeagre families

For each sequence of infinite sets of natural numbers, one member of the
subfamily must split every set in the sequence. The subfamily itself need
not be nonmeagre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample

namespace Alpha

open Cardinal TallIdeal

/-- Every sequence of infinite subsets of ℕ has a simultaneous splitter in `K`. -/
def OmegaSplitting (K : Set (Set ℕ)) : Prop :=
  ∀ A : ℕ → Set ℕ, (∀ n, (A n).Infinite) →
    ∃ B ∈ K, ∀ n, (A n ∩ B).Infinite ∧ (A n \ B).Infinite

/-- Every nonmeagre family has an `ω`-splitting subfamily of size at most `ℵ₁`. -/
def SmallNonmeagreSplitting : Prop :=
  ∀ I : Set (Set ℕ), ¬ IsMeagre (codes I) → ∃ K ⊆ I, #K ≤ ℵ₁ ∧ OmegaSplitting K

end Alpha

namespace Forcing.Nonmeagre

open TransitiveModel

/-- In `V`, every nonmeagre family has an `ω`-splitting subfamily of size at most `ℵ₁`. -/
def SplitIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ I ∈ V, I ⊆ powersetIn V ZFSet.omega → NonmeagreIn V I →
    ∃ K ∈ V, K ⊆ I ∧ HasInjectionIn V K (aleph1In V) ∧ OmegaSplittingIn V K

end Forcing.Nonmeagre

end TopologyByExample
