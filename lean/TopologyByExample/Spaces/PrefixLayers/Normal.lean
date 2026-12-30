/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrefixLayers.Example
public import TopologyByExample.Theorems.PiExtent

/-!
# Normality and countable paracompactness for the same binary diagram

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

open SuslinDoubleArrow MrowkaQSetConstruction Cardinal WeakPPoints

namespace Example

variable (ht : SuslinLine.ExistsBinarySouslinTree)

theorem ultra (hma : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnch : Cardinal.continuum.{0} ≠ ℵ₁) : UltranormalSpace (Space ht) := by
  have := Conditional.zeroDimensionalSpace (h := ht)
  have := Conditional.compactSpace (h := ht)
  have := Conditional.perfectlyNormalSpace (h := ht)
  have := MrowkaQSet.completelyNormalSpace hma hnch cantorQ_card.le
  exact (data ht).ultranormal (dominated_of_ma hma hnch (mk_index ℵ₁).le)
    ((choose_diagram ht).choose_spec.2 inferInstance)

theorem positive (hma : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnch : Cardinal.continuum.{0} ≠ ℵ₁) :
    CechCompleteSpace (Space ht) ∧ PerfectlyNormalSpace (Space ht) ∧
      WeaklyLindelofSpace (Space ht) ∧ ¬StarCover.StronglyStarLindelof (Space ht) := by
  have := Conditional.perfectlyNormalSpace (h := ht)
  exact ⟨cech ht, (data ht).perfect (ultra ht hma hnch), WeaklyLindelofSpace.of_ccc (ccc ht),
    not_star ht⟩

theorem pi : CountablePiCharacter (Space ht) := by
  have := cech ht
  have := points_closed ht
  have : FirstCountableTopology (Space ht) :=
    firstCountable_of_cech_of_gdelta fun _ ↦ (gdelta ht).out isClosed_singleton
  exact CountablePiCharacter.of_first

theorem continuum_tips (hch : Cardinal.continuum.{0} = ℵ₁) :
    ∃ D : Set (Space ht), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  refine ⟨_, ?_, (data ht).discrete_tips, ?_⟩
  · simpa only [image_univ] using (data ht).closed_tips univ
  rw [mk_range_eq _ (fun _ _ ↦ Diagram.Space.tip.inj), hch]
  exact (mk_index ℵ₁).ge

theorem not_normal (hch : Cardinal.continuum.{0} = ℵ₁) : ¬NormalSpace (Space ht) := by
  intro h
  have := pi ht
  exact PiExtent.normal (ccc ht) (continuum_tips ht hch)

theorem not_ultra (hch : Cardinal.continuum.{0} = ℵ₁) : ¬UltranormalSpace (Space ht) := by
  intro h
  exact not_normal ht hch normal_of_ultranormal

theorem not_paracompact (hch : Cardinal.continuum.{0} = ℵ₁) :
    ¬CountablyParacompactSpace (Space ht) := by
  intro h
  have := pi ht
  exact PiExtent.countablyParacompact (ccc ht) (continuum_tips ht hch)

/-- Under CH the space is neither countably paracompact nor normal. -/
theorem ch_failures (hch : Cardinal.continuum.{0} = ℵ₁) :
    ¬CountablyParacompactSpace (Space ht) ∧ ¬NormalSpace (Space ht) :=
  ⟨not_paracompact ht hch, not_normal ht hch⟩

end Example

end

end TopologyByExample.PrefixLayers
