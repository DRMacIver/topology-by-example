/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Rank
public import TopologyByExample.Theorems.AlphaOverlap.Cost

/-!
# Incidence ranks below an additively principal threshold

The levels realized by the game construction have first failure
ω · κ, where κ itself is infinite and additively principal. Grouping
ranks into consecutive blocks of length ω lets the game treat any
finite number of incidences in a single move.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

/-- An infinite, countable, additively indecomposable ordinal. -/
structure Scale where
  /-- The supremum of the available budgets. -/
  bound : Ordinal.{0}
  /-- Every finite budget is available. -/
  omega_le : ω ≤ bound
  /-- There are only countably many budgets. -/
  countable : bound < ω₁
  /-- Two available budgets can be added. -/
  principal : Ordinal.IsPrincipal (· + ·) bound

variable {δ : Scale} {X : Type*} {s t : ℕ → Set X}

/-- All finite ordinals are available. -/
theorem Scale.nat_lt (δ : Scale) (n : ℕ) : (n : Ordinal) < δ.bound :=
  (Ordinal.natCast_lt_omega0 _).trans_le δ.omega_le

/-- The scale is nontrivial. -/
theorem Scale.one_lt (δ : Scale) : 1 < δ.bound :=
  Ordinal.one_lt_omega0.trans_le δ.omega_le

/-- Increasing an available budget by one leaves it available. -/
theorem Scale.succ_lt {α : Ordinal.{0}} (h : α < δ.bound) : Order.succ α < δ.bound :=
  (Ordinal.isSuccLimit_of_isPrincipal_add δ.one_lt δ.principal).succ_lt h

/-- Arrays with incidence rank strictly below the first failure. -/
def Short (δ : Scale) (s : ℕ → Set X) : Prop :=
  ∃ β < δ.bound, Ranked (ω * β) s

/-- Every smaller incidence rank fits into the indicated class. -/
theorem short_iff :
    Short δ s ↔ ∃ α < ω * δ.bound, Ranked α s := by
  constructor
  · rintro ⟨β, hb, hs⟩
    exact ⟨_, mul_lt_mul_of_pos_left hb Ordinal.omega0_pos, hs⟩
  rintro ⟨α, ha, hs⟩
  exact ⟨_, Scale.succ_lt ((Ordinal.lt_mul_iff_div_lt Ordinal.omega0_ne_zero).mp ha),
    hs.mono (Ordinal.lt_mul_succ_div _ Ordinal.omega0_ne_zero).le⟩

/-- Shrinking rows preserves shortness. -/
theorem Short.subset (h : Short δ s) (ht : t ≤ s) : Short δ t := by
  obtain ⟨β, hb, hs⟩ := h
  exact ⟨β, hb, hs.subset ht⟩

/-- Short arrays have compact incidence. -/
theorem Short.compactIncidence (h : Short δ s) : CompactIncidence s := by
  obtain ⟨β, hb, hs⟩ := h
  exact hs.compactIncidence

/-- Rank ω always belongs to the allowed class. -/
theorem short_of_omega (δ : Scale) (hs : Ranked ω s) : Short δ s :=
  ⟨1, δ.one_lt, by rwa [mul_one]⟩

end TopologyByExample.Alpha.Overlap
