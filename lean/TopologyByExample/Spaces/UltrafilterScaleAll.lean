/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleEscape
public import TopologyByExample.Spaces.UltrafilterScaleSingle
import all TopologyByExample.Theorems.HurewiczGroupable

/-!
# Testing the Hurewicz property with all free ultrafilters

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- Under 𝔡 = ℵ₁, being U-Menger for every free ultrafilter is
equivalent to the Hurewicz property. -/
theorem all_iff (hd : dominatingNumber = ℵ₁) :
    (∀ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ atTop → Chooses U X) ↔ Hurewicz X := by
  refine ⟨fun h ↦ ?_, fun hh _ hu ↦ Chooses.of_hurewicz hu hh⟩
  have hl := (h (Ultrafilter.of atTop) (Ultrafilter.of_le _)).scheepers.lindelof
  refine hurewicz_iff_lindelof_boundedCovers.mpr ⟨hl, fun V ho hc ↦ ?_⟩
  obtain ⟨f, hf, hp⟩ := sublevels ho hc
  obtain ⟨g, hm, hg, hg'⟩ := increasing_majorant hf
  have he : IsEventuallyBounded (range g) := by
    by_contra he
    obtain ⟨U, hu, he'⟩ := capture hd (F := range g)
      (by rintro _ ⟨x, rfl⟩; exact hm x) he
    obtain ⟨b, hb⟩ := (h U hu).bounded g hg'
    exact he' ⟨b, by rintro _ ⟨x, rfl⟩; exact hb x⟩
  obtain ⟨b, hb⟩ := he
  refine ⟨b, fun x ↦ ?_⟩
  filter_upwards [hb _ (mem_range_self x)] with n hn
  exact ⟨_, (hg x n).trans hn, hp x n⟩

end TopologyByExample.MichaelScale
