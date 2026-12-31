/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Separation

/-!
# Successive closure points of an ordinal function

The ordinals closed under one function cut the first uncountable ordinal
into countable intervals. Taking the pointwise maximum of two functions
retains both closure conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

local notation "Ω" => OrdinalCombinatorics.OmegaOne

/-- A closure point of `h`. -/
def ClosedAt (h : Ω → Ω) (a : Ω) : Prop := ∀ b < a, h b < a

variable {g h : Ω → Ω} {a b : Ω}

theorem ClosedAt.left (ha : ClosedAt (fun i ↦ max (g i) (h i)) a) : ClosedAt g a :=
  fun i hi ↦ (max_lt_iff.mp (ha i hi)).1

theorem ClosedAt.right (ha : ClosedAt (fun i ↦ max (g i) (h i)) a) : ClosedAt h a :=
  fun i hi ↦ (max_lt_iff.mp (ha i hi)).2

theorem above (h : Ω → Ω) (a : Ω) : {b | a < b ∧ ClosedAt h b}.Nonempty :=
  exists_closed h a

/-- The first closure point strictly above `a`. -/
def after (h : Ω → Ω) (a : Ω) : Ω := wellFounded_lt.min _ (above h a)

theorem lt_after (h : Ω → Ω) (a : Ω) : a < after h a :=
  (wellFounded_lt.min_mem _ (above h a)).1

theorem closedAt_after (h : Ω → Ω) (a : Ω) : ClosedAt h (after h a) :=
  (wellFounded_lt.min_mem _ (above h a)).2

theorem ClosedAt.after_le (hb : ClosedAt h b) (hab : a < b) : after h a ≤ b :=
  not_lt.mp (wellFounded_lt.not_lt_min _ (show _ ∧ _ from ⟨hab, hb⟩))

theorem bounds (h : Ω → Ω) (b : Ω) :
    {x | ∀ a ≤ b, ClosedAt h a → a ≤ x}.Nonempty := ⟨b, fun _ ha _ ↦ ha⟩

/-- The greatest closure point no higher than `b`. -/
def before (h : Ω → Ω) (b : Ω) : Ω := wellFounded_lt.min _ (bounds h b)

theorem before_le (h : Ω → Ω) (b : Ω) : before h b ≤ b :=
  not_lt.mp (wellFounded_lt.not_lt_min _ fun _ ha _ ↦ ha)

theorem ClosedAt.le_before (ha : ClosedAt h a) (hab : a ≤ b) : a ≤ before h b :=
  wellFounded_lt.min_mem _ (bounds h b) a hab ha

theorem closedAt_before (h : Ω → Ω) (b : Ω) : ClosedAt h (before h b) := by
  intro c hc
  have he : ∃ a ≤ b, ClosedAt h a ∧ c < a := by
    by_contra! hn
    exact wellFounded_lt.not_lt_min _ hn hc
  obtain ⟨a, ha, ha', hca⟩ := he
  exact (ha' _ hca).trans_le (ha'.le_before ha)

theorem lt_after_before (h : Ω → Ω) (b : Ω) : b < after h (before h b) := by
  by_contra! h'
  exact (lt_after h _).not_ge ((closedAt_after _ _).le_before h')

end TopologyByExample.CoherentNormality.Punctures
