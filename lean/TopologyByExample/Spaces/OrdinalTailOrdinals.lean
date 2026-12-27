/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailSecond
public import TopologyByExample.Spaces.OrdinalTailNormal
public import TopologyByExample.Spaces.OrdinalTailExtent
public import TopologyByExample.Spaces.OrdinalTailWidth

/-!
# The first and second uncountable ordinal alphabets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open PLotsSpace

theorem middle_first : Middle OmegaOne := by
  constructor
  · rintro ⟨S, hs, hh⟩
    have := hs.to_subtype
    obtain ⟨b, hb⟩ := bound_countable (Subtype.val (p := (· ∈ S)))
    obtain ⟨i, hi, he⟩ := hh b
    exact (hb ⟨i, hi⟩).not_ge he
  intro h
  obtain ⟨b, hb⟩ := h.bound id
  exact (hb b).false

theorem short_top (I : Type) [LinearOrder I] : Short (WithTop I) :=
  ⟨{⊤}, countable_singleton _, fun _ ↦ ⟨⊤, rfl, le_top⟩⟩

theorem first_top_size : #(WithTop OmegaOne) = ℵ₁ := (withTop_card _).trans omega_card

theorem second_size : #OmegaTwo = Order.succ ℵ₁ := by
  change #(ordTwo.ToType) = _
  rw [mk_toType, ordTwo, card_ord]

theorem slim_second : Slim OmegaTwo := by
  intro b
  change #(Iio (b : ordTwo.ToType)) ≤ ℵ₁
  have h := mk_Iio_lt (α := ordTwo.ToType) b
    (by rw [mk_toType, ordTwo, card_ord, Ordinal.type_toType])
  exact Order.le_of_lt_succ (h.trans_eq second_size)

theorem first_lt_second : ℵ₁ < Order.succ ℵ₁ := Order.lt_succ _

instance : Uncountable OmegaTwo :=
  aleph0_lt_mk_iff.mp ((aleph0_lt_aleph_one.trans first_lt_second).trans_eq second_size.symm)

theorem second_top_size : #(WithTop OmegaTwo) = Order.succ ℵ₁ :=
  (withTop_card _).trans second_size

end TopologyByExample.OrdinalTail
