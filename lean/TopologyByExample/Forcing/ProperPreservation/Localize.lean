/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# The Laver property between transitive models

Let `M ⊆ V ⊆ W` be transitive models. The extension `W` of `V` has the Laver property when every
function of `W` on the natural numbers whose values lie in given finite sets of `V` is captured by
a slalom of `V`, whose widths form a sequence tending to infinity given in advance. Here the
widths and the set containing all values are taken from `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing

variable {M M' V W : Set ZFSet.{u}}

/-- Functions of `W` with values in the finite sections of a relation of `V` are captured by
slaloms of `V` of any width in `M` tending to infinity. -/
@[expose] def Localizes (M V W : Set ZFSet.{u}) : Prop :=
  ∀ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width M c γ → Grows c → (∀ n, 1 ≤ c n) →
    ∀ X ∈ M, ∀ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega X → (∀ n, (slice F n).Finite) →
      ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ⊆ F → ∃ S, Slim V X c S ∧ f ⊆ S

/-- An extension without new functions on the natural numbers has the Laver property. -/
theorem Localizes.of_no_new (h : ∀ X ∈ M, ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ∈ V) :
    Localizes M V W := by
  intro c γ _ _ h1 X hX _ _ _ _ f hf hfun _
  refine ⟨f, ⟨h X hX f hf hfun, hfun.1, fun n ↦ ?_⟩, fun _ h ↦ h⟩
  have : slice f n ⊆ {apply f (zfNat n)} := fun x hx ↦
    (apply_eq_of_mem (isFunction_of_isFunc hfun) hx).symm
  refine (Set.encard_le_encard this).trans ?_
  rw [Set.encard_singleton]
  exact_mod_cast h1 n

/-- A model has the Laver property over itself. -/
theorem Localizes.refl : Localizes M V V := .of_no_new fun _ _ _ hf _ ↦ hf

/-- The widths and the sets of values may be taken from a smaller model. -/
theorem Localizes.of_subset (hM : M ⊆ M') (h : Localizes M' V W) : Localizes M V W :=
  fun c γ hc hg h1 X hX ↦ h c γ ⟨hM hc.mem, hc.func, hc.val⟩ hg h1 X (hM hX)

end TopologyByExample.Forcing.ProperPreservation
