/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HISpanZero.Confluence

/-!
# Two forms of span zero

A component of a compact set away from the diagonal cannot project onto the whole
second factor if the space has span zero and nested subcontinua. The proof first
gives the semispan conclusion for arbitrary subcontinua with nested projections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

variable (X : Type*) [TopologicalSpace X]

/-- Lelek's span-zero condition, expressed using compact connected subsets of the square. -/
def SpanZero : Prop :=
  ∀ Z : Set (X × X), IsCompact Z → IsConnected Z → Prod.fst '' Z = Prod.snd '' Z →
    ∃ p ∈ Z, p.1 = p.2

/-- Surjective semispan zero asks for coincidence when the second projection is onto. -/
def SurjectiveSemispanZero : Prop :=
  ∀ Z : Set (X × X), IsCompact Z → IsConnected Z → Prod.snd '' Z = univ →
    ∃ p ∈ Z, p.1 = p.2

variable {X} [T2Space X]

/-- For a hereditarily indecomposable compactum, equal projections in the span-zero
condition can be weakened to nested projections. -/
theorem SpanZero.coincidence (hs : SpanZero X) (hn : HasNestedSubcontinua X)
    {Z : Set (X × X)} (hk : IsCompact Z) (hc : IsConnected Z)
    (h : Prod.fst '' Z ⊆ Prod.snd '' Z) : ∃ p ∈ Z, p.1 = p.2 := by
  have : CompactSpace Z := isCompact_iff_compactSpace.mp hk
  have : ConnectedSpace Z := isConnected_iff_connectedSpace.mp hc
  let v : Z → X × X := Subtype.val
  have hv : Continuous v := continuous_subtypeVal
  have hi : range (Prod.fst ∘ v) ⊆ range (Prod.snd ∘ v) := by
    rintro _ ⟨a, rfl⟩
    obtain ⟨b, hb, he⟩ := h (mem_image_of_mem _ a.property)
    exact ⟨⟨b, hb⟩, he⟩
  obtain ⟨K, hK, hK', he⟩ := exists_equal_images hn (continuous_fst.comp hv)
    (continuous_snd.comp hv) hi
  obtain ⟨p, hp, he'⟩ := hs (v '' K) (hK.image hv) (hK'.image _ hv.continuousOn) (by
    rw [image_image, image_image]
    exact he)
  exact ⟨p, Subtype.coe_image_subset Z K hp, he'⟩

/-- The weaker hypothesis on projections needed in the separator construction. -/
theorem SpanZero.surjectiveSemispanZero (hs : SpanZero X) (hn : HasNestedSubcontinua X) :
    SurjectiveSemispanZero X :=
  fun _ hk hc he ↦ hs.coincidence hn hk hc ((subset_univ _).trans he.ge)

end TopologyByExample.HISpanZero
