/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleThin
public import TopologyByExample.Spaces.UltrafilterScaleBounded
public import TopologyByExample.Spaces.UltrafilterScaleImplications
public import TopologyByExample.Spaces.MichaelScaleProductive

/-!
# Testing finite selections along an ultrafilter by Michael families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

/-- It suffices to test the Lindelöf property of products with families
of isolated enumerations which eventually exceed every bound along U,
with countably many exceptions. -/
theorem chooses_of_products [LindelofSpace X] (hd : dominatingNumber = ℵ₁)
    (U : Ultrafilter ℕ) (hu : (U : Filter ℕ) ≤ atTop)
    (h : ∀ A : Family, A.FastAlong U → LindelofSpace (X × A.space)) :
    Chooses U X := by
  refine BoundedAlong.chooses fun f hf ↦ ?_
  obtain ⟨g, hm, hg, ho⟩ := increasing_majorant hf
  have he : ¬Escapes (U : Filter ℕ) (range g) := by
    intro he
    obtain ⟨A, ha, hc, hq⟩ := thin_along hd U hu (F := range g)
      (by rintro _ ⟨x, rfl⟩; exact hm x) he
    have := h A hq
    refine hc (Set.Countable.mono ?_ (A.countable_dominated ho))
    intro t ht
    obtain ⟨x, rfl⟩ := ha ht
    exact ⟨ht, x, fun _ ↦ le_rfl⟩
  obtain ⟨b, hb⟩ := not_not.mp he
  refine ⟨b, fun x ↦ ?_⟩
  filter_upwards [hb _ (mem_range_self x)] with n hn
  exact (hg x n).trans hn

end TopologyByExample.MichaelScale
