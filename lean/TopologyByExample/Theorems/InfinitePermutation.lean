/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.GroupTheory.Perm.ViaEmbedding
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A permutation of infinite order on an infinite type

An infinite type carries a permutation none of whose positive iterates is the identity: transport
the shift `n ↦ n + 1` of `ℤ` along an embedding `ℤ ↪ X` and fix every other point.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Function

namespace TopologyByExample

/-- An infinite type has a permutation with no positive iterate equal to the identity. -/
theorem exists_perm_iterate_ne_id (X : Type*) [Infinite X] :
    ∃ σ : Equiv.Perm X, ∀ n, 0 < n → (σ : X → X)^[n] ≠ id := by
  let ι : ℤ ↪ X := Equiv.intEquivNat.toEmbedding.trans (Infinite.natEmbedding X)
  let σ : Equiv.Perm X := (Equiv.addRight (1 : ℤ)).viaEmbedding ι
  have key : ∀ n : ℕ, (σ : X → X)^[n] (ι 0) = ι n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [iterate_succ_apply', ih, Equiv.Perm.viaEmbedding_apply]
      push_cast
      rfl
  refine ⟨σ, fun n hn h ↦ ?_⟩
  have := key n
  rw [h, id] at this
  have := ι.injective this
  omega

end TopologyByExample
