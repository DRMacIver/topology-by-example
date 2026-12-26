/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Covering a limit cardinal by strict bounds

At an uncountable limit cardinal that fails strong inaccessibility, the
number of bounds needed for a cofinal sequence is at most a smaller power
set cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase


open Order

/-- A cofinal family of bounds small enough for the trace colouring argument. -/
theorem limit_bounds {κ : Cardinal.{0}} (hk : ℵ₀ < κ) (hl : IsSuccPrelimit κ)
    (hi : ¬IsInaccessible κ) :
    ∃ ν < κ, ∃ I : Type, #I ≤ 2 ^ ν ∧ ∃ g : I → Cardinal.{0},
      (∀ i, g i < κ) ∧ ∀ θ < κ, ∃ i, θ < g i := by
  have h : ∃ ν < κ, κ.ord.cof ≤ 2 ^ ν := by
    rcases lt_or_ge κ.ord.cof κ with hc | hc
    · exact ⟨_, hc, (cantor _).le⟩
    · obtain ⟨ν, hν, hn⟩ := not_isStrongPrelimit_iff.mp (fun h ↦ hi ⟨hk, hc, h⟩)
      exact ⟨ν, hν, (Ordinal.cof_ord_le _).trans hn⟩
  obtain ⟨ν, hν, hc⟩ := h
  obtain ⟨I, hI, he⟩ := Order.exists_cof_eq κ.ord.ToType
  rw [Ordinal.cof_toType] at he
  refine ⟨ν, hν, I, he.trans_le hc, fun i ↦ i.val.toOrd.val.card,
    fun i ↦ Cardinal.lt_ord.mp i.val.toOrd.property, ?_⟩
  intro θ hθ
  let a : Iio κ.ord := ⟨(succ θ).ord, ord_lt_ord.mpr (hl.succ_lt hθ)⟩
  obtain ⟨i, hi, hai⟩ := hI (Ordinal.ToType.mk a)
  refine ⟨⟨i, hi⟩, succ_le_iff.mp (Cardinal.ord_le.mp ?_)⟩
  change a ≤ i.toOrd
  exact Ordinal.ToType.mk.le_iff_le.mp (by simpa using hai)


end TopologyByExample.NoetherianBase
