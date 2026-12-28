/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopies
import Mathlib.Tactic.TypeStar

/-!
# A Cantor copy in every infinite Cantor cube

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Topology

namespace TopologyByExample.ContainsCantorSet

/-- A surjection onto the natural numbers lets us repeat each coordinate of
a binary sequence on an entire fibre. -/
theorem boolPower {ι : Type*} [Infinite ι] : ContainsCantorSet (ι → Bool) := by
  let e := Infinite.natEmbedding ι
  have h : LeftInverse (invFun e) e := leftInverse_invFun e.injective
  let f : (ℕ → Bool) → ι → Bool := fun x ↦ x ∘ invFun e
  have hc : Continuous f := continuous_pi fun i ↦ continuous_apply (invFun e i)
  have hi : Injective f := by
    intro x y hx
    funext n
    simpa only [f, comp_apply, h n] using congrFun hx (e n)
  exact ⟨f, (hc.isClosedEmbedding hi).isEmbedding⟩

end TopologyByExample.ContainsCantorSet
