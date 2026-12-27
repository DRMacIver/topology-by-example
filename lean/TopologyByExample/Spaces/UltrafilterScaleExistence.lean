/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleConstruction

/-!
# Complementary pairs exist at small dominating number

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

/-- When 𝔡 = ℵ₁ there are complementary families which grow rapidly
along two free ultrafilters. -/
theorem exists_pair (hd : dominatingNumber = ℵ₁) : Nonempty Pair := by
  obtain ⟨d, hd'⟩ := dominating_rows hd
  choose g hg using bound_to hd d
  obtain ⟨U, V, f, e, hu, hv, h⟩ := complementary hd g
  obtain ⟨A, ha, h₁, hf⟩ := quick_family hd hu hd' f (fun a ↦ (h a).1) (by
    intro a b hba
    filter_upwards [(hg a b hba).filter_mono hu, (h a).2.2.2.1] with n hn hm
    exact hn.trans_lt hm)
  obtain ⟨B, hb, h₂, he⟩ := quick_family hd hv hd' e (fun a ↦ (h a).2.1) (by
    intro a b hba
    filter_upwards [(hg a b hba).filter_mono hv, (h a).2.2.2.2] with n hn hm
    exact hn.trans_lt hm)
  refine ⟨⟨⟨A, h₁, U, hu, hf⟩, ⟨B, h₂, V, hv, he⟩, ?_, ?_⟩⟩
  · change A.Matched B
    unfold Family.Matched
    rw [ha, hb]
    rintro _ ⟨a, rfl⟩
    exact ⟨e a, mem_range_self _, (h a).2.2.1⟩
  · change B.Matched A
    unfold Family.Matched
    rw [hb, ha]
    rintro _ ⟨a, rfl⟩
    exact ⟨f a, mem_range_self _, by rw [(h a).2.2.1, compl_compl]⟩

end TopologyByExample.MichaelScale
