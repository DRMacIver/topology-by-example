/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Club

/-!
# Stationarily many ordinals admitting ladders

Any club in an ordinal of uncountable cofinality contains
the limit of a strictly increasing sequence of its members.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set Order Cardinal

variable {Γ : Type} [LinearOrder Γ]

/-- A cofinal increasing ladder below an ordinal. -/
structure Ladder (a : Γ) where
  /-- The successive rungs. -/
  rung : ℕ → Γ
  /-- Increasing order. -/
  strict : StrictMono rung
  /-- The ladder lies below the tip. -/
  below (n : ℕ) : rung n < a
  /-- Any point below the tip is passed by some rung. -/
  cofinal (b : Γ) : b < a → ∃ n, b < rung n

/-- The ordinals of countable cofinality. -/
def limits (Γ : Type) [LinearOrder Γ] : Set Γ := {a | Nonempty (Ladder a)}

theorem bounded {S : Set Γ} (h : #S < Order.cof Γ) :
    ∃ b, ∀ a ∈ S, a < b := by
  by_contra! hn
  exact h.not_ge (Order.cof_le (show IsCofinal S from fun x ↦ by
    obtain ⟨a, ha, he⟩ := hn x
    exact ⟨a, ha, he⟩))

theorem noMaxOrder_of_cof (hc : ℵ₀ < Order.cof Γ) : NoMaxOrder Γ := by
  constructor
  intro x
  by_contra! hn
  have h : Order.cof Γ = 1 := Order.cof_eq_one_iff.mpr ⟨x, hn⟩
  exact hc.not_ge (h.trans_le one_le_aleph0)

theorem limits_stationary [WellFoundedLT Γ] [Nonempty Γ] (hc : ℵ₀ < Order.cof Γ) :
    IsStationary (limits Γ) := by
  have := noMaxOrder_of_cof hc
  intro C hC
  have : Nonempty C := hC.nonempty.to_subtype
  have := hC.isCofinal.noMaxOrder
  obtain ⟨s, hs⟩ := Nat.exists_strictMono C
  let f (n : ℕ) := (s n).val
  have hf : StrictMono f := fun i j h ↦ hs h
  obtain ⟨b, hb⟩ := bounded ((le_aleph0_iff_set_countable.mpr (countable_range f)).trans_lt hc)
  have hm : (upperBounds (range f)).Nonempty := ⟨b, fun _ h ↦ (hb _ h).le⟩
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min _ hm
  have hu : IsLUB (range f) a :=
    ⟨ha, fun x hx ↦ le_of_not_gt (hmin x hx)⟩
  refine ⟨a, ⟨⟨f, hf, ?_, ?_⟩⟩, hC.isLUB_mem (range_subset_iff.mpr fun n ↦ (s n).property)
    (range_nonempty _) hu⟩
  · intro n
    exact (hf (Nat.lt_succ_self n)).trans_le (ha (mem_range_self _))
  intro x hx
  by_contra! hn
  exact hmin x (by rintro _ ⟨n, rfl⟩; exact hn n) hx

end TopologyByExample.LadderSystems
