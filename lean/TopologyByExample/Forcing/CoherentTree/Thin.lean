/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Poset.Basic

/-!
# The countable chain condition in a larger model

* `ThinIn K Q`: every set of pairwise incompatible conditions of `Q` which belongs to `K` is
  countable in `K`. The poset `Q` may belong to a smaller model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Every set of pairwise incompatible conditions of `Q` which belongs to `K` is countable in `K`.
Here `K` may be larger than the model containing `Q`. -/
@[expose] def ThinIn (K : Set ZFSet.{u}) {M : Set ZFSet.{u}} [TransitiveModel M]
    (Q : ForcingPoset M) : Prop :=
  ∀ A ∈ K, A ⊆ Q.P → (∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ Q.Compat p q) → IsCountableIn K A

end TopologyByExample.Forcing
