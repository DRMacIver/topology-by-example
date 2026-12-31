/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedTree.Levels

/-!
# Countable lists of representatives

For a given set of tips, consider the covering club for their heights. At a level
of ordinal coordinate `i` list the tips of the set which use this level and which
lie at or below the next club point after `i`. On a late level of a tip in the set
this list contains either the tip itself or a predecessor using the same word.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.MarkedTree.Labels

open Set Order

private theorem club_gap {D : Set Height} (hD : IsClub D) (e : Tip) (he : e.val ∉ D) :
    ∃ j < e.val, ∀ d ∈ D, j < d → e.val ≤ d := by
  by_contra! h
  have hn : (D ∩ Iio e.val).Nonempty := by
    obtain ⟨j, hj⟩ := e.property.nonempty_Iio
    obtain ⟨d, hd, -, hde⟩ := h j hj
    exact ⟨d, hd, hde⟩
  refine he (hD.isLUB_mem inter_subset_left hn ⟨fun _ hd ↦ le_of_lt hd.2, fun j hj ↦ ?_⟩)
  by_contra! hje
  obtain ⟨d, hd, hjd, hde⟩ := h j hje
  exact hjd.not_ge (hj ⟨hd, hde⟩)

variable (T : Labels)

/-- Each list is bounded by the next club point after the ordinal coordinate. -/
private def candidates (S : Set Tip) (D : Set Height) (l : Level) : Set Tip :=
  {a | a ∈ S ∧ l ∈ T.ladder a ∧ ∀ d ∈ D, l.1 < d → a.val ≤ d}

private theorem candidates_countable (S : Set Tip) {D : Set Height} (hD : IsClub D) (l : Level) :
    (T.candidates S D l).Countable := by
  obtain ⟨i, hi⟩ := exists_gt l.1
  obtain ⟨d, hd, hid⟩ := hD.isCofinal i
  exact ((countable_Iic d).preimage (Subtype.val_injective (p := IsSuccLimit))).mono
    fun _ h ↦ h.2.2 d hd (hi.trans_le hid)

private theorem candidates_cover (S : Set Tip) {D : Set Height} (hD : IsClub D)
    (hc : T.Covers (Subtype.val '' S) D) (a : Tip) (ha : a ∈ S) :
    ∃ k, ∀ l ∈ T.ladder a, k ≤ rank l →
      ∃ b ∈ T.candidates S D l, T.Prefix b.val a.val := by
  by_cases h : a.val ∈ D
  · obtain ⟨k, hk⟩ := hc a.val (mem_image_of_mem _ ha) a.property h
    refine ⟨k, fun l hl hn ↦ ?_⟩
    obtain ⟨_, ⟨b, hb, rfl⟩, -, -, hba, hi, hbd⟩ := hk _ hn l.1 hl.1.1 hl.1
    refine ⟨b, ⟨hb, ⟨hl.1.restrict hba hi, hl.2.trans (hl.1.word_eq hba hi).symm⟩,
      fun d hd hld ↦ (hbd d hd hld).le⟩, hba⟩
  · obtain ⟨j, hj, hd⟩ := club_gap hD a h
    refine ⟨T.val a.val j + 1, fun l hl hn ↦ ?_⟩
    have hji := hl.1.2.2 j hj hn
    exact ⟨a, ⟨ha, hl, fun d hdm hld ↦ hd d hdm (hji.trans hld)⟩, T.prefix_refl _⟩

/-- Countably many representatives at each level suffice for late coverage. -/
theorem exists_candidates (h : ∀ A, ∃ D, IsClub D ∧ T.Covers A D) (S : Set Tip) :
    ∃ R : Level → Set Tip, (∀ l, (R l).Countable) ∧
      (∀ l, R l ⊆ {b | b ∈ S ∧ l ∈ T.ladder b}) ∧
      ∀ a ∈ S, ∃ k, ∀ l ∈ T.ladder a, k ≤ rank l → ∃ b ∈ R l, T.Prefix b.val a.val := by
  obtain ⟨D, hD, hc⟩ := h (Subtype.val '' S)
  exact ⟨_, T.candidates_countable S hD, fun _ _ hb ↦ ⟨hb.1, hb.2.1⟩, T.candidates_cover S hD hc⟩

end TopologyByExample.MarkedTree.Labels
