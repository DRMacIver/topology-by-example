/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceDevelopment
public import TopologyByExample.Theorems.TinyBundle067

/-!
# Size and weight of split sequence fans

Countable graphs code the directions. Bounding the alphabet and fibre
by the continuum bounds the whole fan by the same cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space TopologicalSpace Cardinal Function

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

theorem tip_injective : Injective (tip (M := M)) := fun _ _ h ↦ Space.tip.inj h

theorem limit_injective : Injective (limit (M := M)) := fun _ _ h ↦ Space.limit.inj h

theorem upper (hx : #X ≤ 𝔠) (hf : #F ≤ 𝔠) : #M.Space ≤ 𝔠 := by
  let f : X ⊕ Direction X ⊕ ((X × ℕ) × F) → M.Space :=
    Sum.elim tip (Sum.elim limit fun p ↦ site p.1 p.2)
  have hs : Surjective f := by
    rintro (x | d | ⟨u, a⟩)
    · exact ⟨Sum.inl x, rfl⟩
    · exact ⟨Sum.inr (.inl d), rfl⟩
    exact ⟨Sum.inr (.inr (u, a)), rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  simp only [mk_sum, mk_prod, lift_id, mk_nat]
  exact add_le_of_le aleph0_le_continuum hx (add_le_of_le aleph0_le_continuum
    (Direction.size hx) (mul_le_of_le aleph0_le_continuum
      (mul_le_of_le aleph0_le_continuum hx aleph0_le_continuum) hf))

theorem exact_size (hx : #X = 𝔠) (hf : #F ≤ 𝔠) : #M.Space = 𝔠 :=
  (M.upper hx.le hf).antisymm (hx.ge.trans (mk_le_of_injective M.tip_injective))

theorem weight [Develop.Developable F] (hx : #X ≤ 𝔠) (hf : #F ≤ 𝔠) :
    WeightAtMostContinuum M.Space := by
  have := M.first
  exact firstCountable_cardAtMostContinuum_weightAtMostContinuum (M.upper hx hf)

end TopologyByExample.SplitSequences.Data
