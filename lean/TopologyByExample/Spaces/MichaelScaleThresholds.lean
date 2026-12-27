/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleDominating
public import TopologyByExample.Spaces.MichaelScaleInfinite
public import TopologyByExample.Spaces.MichaelScalePowers

/-!
# The exact thresholds for productive Hurewicz and Menger selection

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics CoverGames SelectionPrinciples MichaelModification ScaleSets

/-- We use a dominating scale whenever 𝔟 = 𝔡. -/
def standard : Scale :=
  open Classical in
  if h : boundingNumber = dominatingNumber then Scale.dominating h else Scale.exampleScale

/-- Domination is part of the choice when the numbers agree. -/
theorem standard_dominates (h : boundingNumber = dominatingNumber) :
    IsDominating (range standard.seq) := by
  unfold standard
  rw [dite_eq_left h]
  exact Scale.dominates h

namespace Scale

variable (s : Scale)

/-- The ordinary subspace consisting of the range codes is uncountable. -/
theorem codes_large : ¬s.family.codes.Countable := by
  intro h
  exact s.large (MapsTo.countable_of_injOn (mapsTo_image _ _) s.family.inj h)

/-- With the ordinary topology on the codes the diagonal is closed discrete
in the product. -/
theorem ordinary_product : ¬LindelofSpace (s.family.codes × s.Space) :=
  product_not_lindelof s.family.disjoint (by rw [inter_self]; exact s.codes_large)

/-- If 𝔟 is strictly smaller than 𝔡, the ordinary codes form a Menger witness. -/
theorem menger_codes (h : boundingNumber < dominatingNumber) :
    Wins .point .fin .sequence s.family.codes :=
  menger_iff_selection.mpr (menger_of_cardinal_lt_dominatingNumber
    (s.cardinal_codes.trans_lt h))

/-- Testing even the weaker conclusion of Lindelöfness of products
with Menger spaces forces 𝔡 = ℵ₁. -/
theorem dominating_eq (h : ∀ (Y : Type) [TopologicalSpace Y], Wins .point .fin .sequence Y →
    LindelofSpace (s.Space × Y)) : dominatingNumber = ℵ₁ := by
  have := h Unit markov_of_countable.strategic.selection.finite
  have hb : boundingNumber = ℵ₁ := s.lindelof.mp
    (LindelofSpace.of_continuous_surjective (continuous_fst (Y := Unit))
      (fun x ↦ ⟨(x, ()), rfl⟩))
  rcases boundingNumber_le_dominatingNumber.eq_or_lt with he | he
  · exact he.symm.trans hb
  have := h _ (s.menger_codes he)
  exact (s.ordinary_product (LindelofSpace.of_continuous_surjective
    continuous_swap (Homeomorph.prodComm s.Space s.family.codes).surjective)).elim

end Scale

/-- The chosen modification preserves Menger precisely at 𝔡 = ℵ₁. -/
theorem Scale.productive_menger_iff (s : Scale)
    (hs : boundingNumber = dominatingNumber → IsDominating (range s.seq)) :
    (∀ (Y : Type) [TopologicalSpace Y], Wins .point .fin .sequence Y →
      Wins .point .fin .sequence (s.Space × Y)) ↔ dominatingNumber = ℵ₁ := by
  refine ⟨fun h ↦ s.dominating_eq fun Y _ hy ↦ menger_lindelof (h Y hy), ?_⟩
  intro hd Y _ hy
  have hb : boundingNumber = ℵ₁ :=
    le_antisymm (boundingNumber_le_dominatingNumber.trans_eq hd) aleph_one_le_boundingNumber
  exact s.preserves_menger hb (hs (hb.trans hd.symm)) hy

/-- Every Michael scale preserves Hurewicz precisely at 𝔟 = ℵ₁. -/
theorem Scale.productive_hurewicz_iff (s : Scale) :
    (∀ (Y : Type) [TopologicalSpace Y], Hurewicz Y → Hurewicz (s.Space × Y)) ↔
      boundingNumber = ℵ₁ := by
  refine ⟨fun h ↦ ?_, fun hb _ _ hy ↦ s.preserves hb hy⟩
  have := (h Unit (Hurewicz.of_strategicallyMenger
    markov_of_countable.strategic.finite)).lindelof
  exact s.lindelof.mp (LindelofSpace.of_continuous_surjective
    (continuous_fst (Y := Unit)) (fun x ↦ ⟨(x, ()), rfl⟩))

end TopologyByExample.MichaelScale
