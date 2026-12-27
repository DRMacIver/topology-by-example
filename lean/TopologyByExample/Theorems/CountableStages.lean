/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialAronszajnCountablyParacompact

/-!
# Countable stages and closure under countable requests

A diagonal intersection lets one prescribe countably many indices at
each earlier stage and keep them below a common limit for a club of
limits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CountableStages

open Set Cardinal Order SpecialAronszajn

theorem stages : #Stage = ℵ₁ := by rw [mk_toType, card_ord]

theorem countable_Iio (i : Stage) : (Iio i).Countable :=
  le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp (CompactHausdorff.mk_Iio_ord_lt_wf i))

theorem bounded {S : Set Stage} (hc : S.Countable) : ∃ b, S ⊆ Iio b := by
  apply not_isCofinal_iff.mp
  intro he
  have h := (Order.cof_le he).trans (le_aleph0_iff_set_countable.mpr hc)
  rw [cof_stage] at h
  exact aleph0_lt_aleph_one.not_ge h

theorem closed_club (B : Stage → Set Stage) (hc : ∀ i, (B i).Countable) :
    ∃ E : Set Stage, IsClub E ∧ ∀ a ∈ E, ∀ i < a, B i ⊆ Iio a := by
  choose f hf using fun i ↦ bounded (hc i)
  have h : IsClub {a : Stage | ∀ i < a, a ∈ Ioi (f i)} :=
    IsClub.diag (by rw [cof_stage]; exact aleph0_lt_aleph_one.ne') fun i ↦ isClub_Ioi (f i)
  exact ⟨_, h, fun _ ha i hi ↦ (hf i).trans (Iio_subset_Iio (mem_Ioi.mp (ha i hi)).le)⟩

end TopologyByExample.CountableStages
