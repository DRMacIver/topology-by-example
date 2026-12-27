/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleObstruction
public import TopologyByExample.Spaces.MichaelScaleSublevels
public import TopologyByExample.Spaces.MichaelScaleThinning
import all TopologyByExample.Theorems.HurewiczGroupable

/-!
# The Hurewicz property of productively Lindelöf spaces when 𝔡 is small

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- Under 𝔡 = ℵ₁, Lindelöf products with Lindelöf Michael families suffice to
bound every map to Baire space whose coordinate sublevels are open. -/
theorem bounded (hd : dominatingNumber = ℵ₁)
    (h : ∀ A : Family, LindelofSpace A.space → LindelofSpace (X × A.space))
    {f : X → ℕ → ℕ} (hf : ∀ n k, IsOpen {x | f x n ≤ k}) :
    IsEventuallyBounded (range f) := by
  obtain ⟨g, hm, hg, ho⟩ := increasing_majorant hf
  have he : IsEventuallyBounded (range g) := by
    by_contra hu
    obtain ⟨A, ha, hc, hl⟩ := thin hd (F := range g)
      (by rintro _ ⟨x, rfl⟩; exact hm x) hu
    have := h A hl
    refine hc (Set.Countable.mono ?_ (A.countable_dominated ho))
    intro t ht
    obtain ⟨x, rfl⟩ := ha ht
    exact ⟨ht, x, fun _ ↦ le_rfl⟩
  obtain ⟨b, hb⟩ := he
  refine ⟨b, ?_⟩
  rintro _ ⟨x, rfl⟩
  filter_upwards [hb _ (mem_range_self x)] with n hn
  exact (hg x n).trans hn

/-- For Lindelöf spaces the same product test yields the Hurewicz property. -/
theorem hurewicz_of_products [LindelofSpace X] (hd : dominatingNumber = ℵ₁)
    (h : ∀ A : Family, LindelofSpace A.space → LindelofSpace (X × A.space)) :
    Hurewicz X := by
  refine hurewicz_iff_lindelof_boundedCovers.mpr ⟨inferInstance, fun U ho hc ↦ ?_⟩
  obtain ⟨f, hf, hp⟩ := sublevels ho hc
  obtain ⟨b, hb⟩ := bounded hd h hf
  refine ⟨b, fun x ↦ ?_⟩
  filter_upwards [hb _ (mem_range_self x)] with n hn
  exact ⟨_, hn, hp x n⟩

/-- The Hurewicz conclusion holds for arbitrary productively Lindelöf spaces. -/
theorem hurewicz (hd : dominatingNumber = ℵ₁) (h : ProductivelyLindelof X) :
    Hurewicz X := by
  have := h.lindelof
  exact hurewicz_of_products hd (fun _ _ ↦ h.prod_lindelof)

end TopologyByExample.MichaelScale
