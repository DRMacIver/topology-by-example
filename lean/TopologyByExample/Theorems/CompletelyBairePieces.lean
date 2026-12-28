/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.CantorCopies
import TopologyByExample.Theorems.NodecCategory
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.LocalAtTarget
import Mathlib.Tactic.TypeStar

/-!
# Complete Baireness and Cantor copies in extensions

Consider a subspace and open neighbourhoods covering the remaining points.
Complete Baireness of all these pieces suffices for the whole space. A Cantor
copy in the whole space forces a Cantor copy in at least one piece.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

namespace CompletelyBaire

/-- A completely Baire subspace together with completely Baire open
neighbourhoods of all remaining points suffices for complete Baireness. -/
theorem of_open_outside (hf : IsEmbedding f) (h : CompletelyBaire X)
    (ho : ∀ y ∉ range f, ∃ V : Set Y, y ∈ V ∧ IsOpen V ∧ CompletelyBaire V) :
    CompletelyBaire Y := by
  intro F hc
  refine baire_of_open_secondCategory fun U hu hn hm ↦ ?_
  by_cases hs : ∀ x ∈ U, x.val ∈ range f
  · have : BaireSpace (f ⁻¹' F) := h _ (hc.preimage hf.continuous)
    have he := hf.restrictPreimage F
    have := (hu.preimage he.continuous).baireSpace
    have hq := he.restrictPreimage U
    have hsur : Surjective (U.restrictPreimage (F.restrictPreimage f)) := by
      rintro ⟨⟨y, hy⟩, hx⟩
      obtain ⟨x, rfl⟩ := hs _ hx
      exact ⟨⟨⟨x, hy⟩, hx⟩, rfl⟩
    have : BaireSpace U := IsOpenQuotientMap.baireSpace
      ⟨hsur, hq.continuous, (hq.isOpenEmbedding_of_surjective hsur).isOpenMap⟩
    have := hn.to_subtype
    exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty hm
  push Not at hs
  obtain ⟨x, hx, hy⟩ := hs
  obtain ⟨V, hv, hV, hb⟩ := ho _ hy
  have : BaireSpace ((Subtype.val : V → Y) ⁻¹' F) := hb _ (hc.preimage continuous_subtypeVal)
  have he := hV.isOpenEmbedding_subtypeVal.restrictPreimage F
  have hm' : IsMeagre U := by
    simpa only [image_univ, Subtype.range_val] using IsInducing.subtypeVal.isMeagre_image hm
  exact not_isMeagre_of_isOpen (hu.preimage he.continuous)
    ⟨⟨⟨x.val, hv⟩, x.property⟩, hx⟩ (hm'.preimage_of_isOpenMap he.continuous he.isOpenMap)

/-- Adding isolated points preserves and reflects complete Baireness. -/
theorem iff_isolated_complement (hf : IsClosedEmbedding f)
    (hi : ∀ y ∉ range f, IsOpen ({y} : Set Y)) :
    CompletelyBaire Y ↔ CompletelyBaire X :=
  ⟨fun h ↦ h.of_closedEmbedding hf, fun h ↦ of_open_outside hf.isEmbedding h fun y hy ↦
    ⟨{y}, rfl, hi y hy, fun _ _ ↦ baire_of_finite⟩⟩

/-- Adjoining a closed point preserves and reflects complete Baireness. -/
theorem iff_one_point (hf : IsOpenEmbedding f) (hs : (range f)ᶜ.Subsingleton) :
    CompletelyBaire Y ↔ CompletelyBaire X := by
  refine ⟨fun h ↦ h.of_openEmbedding hf, fun h ↦ ?_⟩
  have := hs.coe_sort
  refine of_open_outside (f := (Subtype.val : ((range f)ᶜ : Set Y) → Y)) IsEmbedding.subtypeVal
    (fun _ _ ↦ baire_of_finite) fun y hy ↦ ?_
  rw [Subtype.range_val, mem_compl_iff, not_not] at hy
  exact ⟨range f, hy, hf.isOpen_range, (invariant hf.isEmbedding.toHomeomorph).mp h⟩

end CompletelyBaire

namespace ContainsCantorSet

/-- Lift a Cantor copy lying entirely in an embedded subspace. -/
theorem of_subset_range (hf : IsEmbedding f) {g : (ℕ → Bool) → Y} (hg : IsEmbedding g)
    (hs : ∀ x, g x ∈ range f) : ContainsCantorSet X := by
  choose b hb using hs
  refine ⟨b, hf.of_comp_iff.mp ?_⟩
  rw [show f ∘ b = g from funext hb]
  exact hg

/-- An open subspace meeting a Cantor copy contains a Cantor copy. -/
theorem of_open_trace (hf : IsOpenEmbedding f) {g : (ℕ → Bool) → Y} (hg : IsEmbedding g)
    (hn : (g ⁻¹' range f).Nonempty) : ContainsCantorSet X := by
  have ho := hf.isOpen_range.preimage hg.continuous
  have : PolishSpace (ℕ → Bool) := {}
  have := ho.polishSpace
  have := hn.to_subtype
  have h : ContainsCantorSet (g ⁻¹' range f) := by
    refine of_polish fun hc ↦ ?_
    obtain ⟨x, hx⟩ := hasIsolatedPoint_of_countable_of_not_isMeagre_univ
      (X := g ⁻¹' range f) (not_isMeagre_of_isOpen isOpen_univ univ_nonempty)
    exact not_isOpen_singleton x.val (by
      simpa only [image_singleton] using ho.isOpenEmbedding_subtypeVal.isOpenMap {x} hx)
  exact (invariant hf.isEmbedding.toHomeomorph).mpr (h.embedding (hg.restrictPreimage _))

/-- Adding isolated points preserves and reflects the existence of a Cantor copy. -/
theorem iff_isolated_complement (hf : IsEmbedding f) (hi : ∀ y ∉ range f, IsOpen ({y} : Set Y)) :
    ContainsCantorSet Y ↔ ContainsCantorSet X := by
  refine ⟨?_, fun h ↦ h.embedding hf⟩
  rintro ⟨g, hg⟩
  refine of_subset_range hf hg fun x ↦ ?_
  by_contra hx
  apply not_isOpen_singleton x
  rw [← preimage_image_eq {x} hg.injective, image_singleton]
  exact (hi _ hx).preimage hg.continuous

/-- Adding a closed point preserves and reflects the existence of a Cantor copy. -/
theorem iff_one_point (hf : IsOpenEmbedding f) (hs : (range f)ᶜ.Subsingleton) :
    ContainsCantorSet Y ↔ ContainsCantorSet X := by
  refine ⟨?_, fun h ↦ h.embedding hf.isEmbedding⟩
  rintro ⟨g, hg⟩
  refine of_open_trace hf hg ?_
  by_contra hn
  obtain ⟨x, y, hne⟩ := exists_pair_ne (ℕ → Bool)
  exact hne (hg.injective (hs (fun h ↦ hn ⟨x, h⟩) (fun h ↦ hn ⟨y, h⟩)))

end ContainsCantorSet

end TopologyByExample
