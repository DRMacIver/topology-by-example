/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# Weak separation of orthogonal families

List two orthogonal families of subsets of `ℕ` together and mark the indices of the rows to
avoid. A weak separator is almost disjoint from the marked rows and meets each infinite row
almost disjoint from them infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

/-- Any two orthogonal families of subsets of `ℕ` of size at most `ℵ₁` can be weakly separated.
The rows indexed by `d` form the family to be avoided. -/
def WeakSeparation : Prop :=
  ∀ (X : OmegaOne → Set ℕ) (d : Set OmegaOne), ∃ H : Set ℕ,
    (∀ i ∈ d, (H ∩ X i).Finite) ∧
    ∀ i, (X i).Infinite → (∀ j ∈ d, (X i ∩ X j).Finite) → (H ∩ X i).Infinite

end TopologyByExample
