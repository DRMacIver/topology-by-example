/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CohenAlpha.Model
public import TopologyByExample.Theorems.Transversal.Profile.Ninth
public import TopologyByExample.Theorems.Transversal.Profile.Exact

/-!
# Exactly ten profiles in the Cohen model

Of the eleven assignments permitted by the formal rules, the first
gap alone disappears. The three possible spectra are linearly ordered
under inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Alpha.Transversal.Profile

open SetTheory.CohenRowTraces CardinalCharacteristics
open scoped Cardinal

/-- Exclude only the profile of α₁.₅ with failure of α₁. -/
def ten : Finset Bits := allowed.filter fun s ↦ s.2.1 → s.1

/-- Number of assignments after excluding the first gap. -/
theorem card_ten : ten.card = 10 := by decide

/-- Every realised assignment satisfies the compatibility conditions. -/
theorem spectrum_subset : spectrum ⊆ allowed := by
  intro s hs
  exact (mem_allowed s).mpr ((mem_spectrum s).mp hs).compatible

/-- The lower bound can be attained only by the nine unconditional profiles. -/
theorem spectrum_eq_nine (h : spectrum.card = 9) : spectrum = nine := by
  symm
  exact Finset.eq_of_subset_of_card_le
    (fun s hs ↦ (mem_spectrum s).mpr (nine_zfc.2 s hs)) (h.trans card_nine.symm).le

/-- The first gap is absent when exactly ten profiles occur. -/
theorem spectrum_eq_ten (h : spectrum.card = 10) : spectrum = ten := by
  have he := (ten_iff.mp h).1
  apply Finset.eq_of_subset_of_card_le _ (card_ten.trans h.symm).le
  intro s hs
  refine Finset.mem_filter.mpr ⟨spectrum_subset hs, ?_⟩
  obtain ⟨X, t, hx, -, -⟩ := (occurs_iff_space s).mp ((mem_spectrum s).mp hs)
  exact fun hh ↦ (hx .one).mp (he X ((hx .half).mpr hh))

/-- At the upper bound all compatible profiles occur. -/
theorem spectrum_eq_eleven (h : spectrum.card = 11) : spectrum = allowed :=
  Finset.eq_of_subset_of_card_le spectrum_subset (card_allowed.trans h.symm).le

/-- There are at most three distinct sets of joint truth assignments. -/
theorem alternatives : spectrum = nine ∨ spectrum = ten ∨ spectrum = allowed := by
  obtain ⟨hl, hu, -⟩ := sharp_bounds
  rcases show spectrum.card = 9 ∨ spectrum.card = 10 ∨ spectrum.card = 11 by omega with h | h | h
  · exact .inl (spectrum_eq_nine h)
  · exact .inr (.inl (spectrum_eq_ten h))
  exact .inr (.inr (spectrum_eq_eleven h))

/-- The intermediate case occurs under the Cohen trace hypothesis. -/
theorem ten_cohen (h : Hypothesis) : spectrum = ten ∧ spectrum.card = 10 := by
  have he := ten_iff.mpr h.implications
  exact ⟨spectrum_eq_ten he, he⟩

/-- The largest set of profiles occurs under 𝔭 = 𝔠. -/
theorem eleven_p (h : pseudoIntersectionNumber = 𝔠) :
    spectrum = allowed ∧ spectrum.card = 11 := by
  have he : spectrum = allowed := by
    ext s
    exact (mem_spectrum s).trans ((possible_iff h).trans (mem_allowed s).symm)
  exact ⟨he, he.symm ▸ card_allowed⟩

end TopologyByExample.Alpha.Transversal.Profile
