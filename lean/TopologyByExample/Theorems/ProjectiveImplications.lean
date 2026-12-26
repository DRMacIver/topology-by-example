/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveProperties
public import TopologyByExample.Theorems.FunctionallyCountableMetric
public import TopologyByExample.Theorems.FunctionallyCountableRothberger
import TopologyByExample.Theorems.DeltaRothberger
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.TelgarskyMenger
import TopologyByExample.Theorems.PseudocompactMeta

/-!
# Projective covering properties

Apply ordinary covering theorems to separable metrizable images.
The strategic Menger and pseudocompact cases give σ-compact images,
so the projective Rothberger condition suffices for countability there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample

open SelectionPrinciples CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A σ-compact space has σ-compact images. -/
theorem ProjectivelySigmaCompact.of_sigmaCompact [SigmaCompactSpace X] :
    ProjectivelySigmaCompact X := by
  intro Y _ _ _ f hf hs
  have h := isSigmaCompact_range hf
  rw [hs.range_eq] at h
  exact isSigmaCompact_univ_iff.mp h

/-- Pseudocompact spaces have compact metrizable images. -/
theorem ProjectivelySigmaCompact.of_pseudocompact [PseudocompactSpace X] :
    ProjectivelySigmaCompact X := by
  intro Y _ _ _ f hf hs
  have : ParacompactSpace Y := paracompactSpace_of_pseudoMetrizableSpace
  have := PseudocompactSpace.of_surjective hf hs
  have : CompactSpace Y := compactSpace_of_pseudocompact_metacompact
  infer_instance

/-- The strategic Menger property gives σ-compact metrizable images. -/
theorem ProjectivelySigmaCompact.of_strategicallyMenger (h : Wins .point .fin .history X) :
    ProjectivelySigmaCompact X := by
  intro Y _ _ _ f hf hs
  have : GDeltaSpace Y := ⟨fun _ hc ↦ hc.isGδ⟩
  exact SatE.sigmaCompact_of_strategicallyMenger (h.point_image hf hs)

/-- Menger selection passes to all separable metrizable images. -/
theorem ProjectivelyMenger.of_menger (h : Wins .point .fin .sequence X) :
    ProjectivelyMenger X :=
  fun _ _ _ _ _ hf hs ↦ h.point_image hf hs

/-- Rothberger selection passes to all separable metrizable images. -/
theorem ProjectivelyRothberger.of_rothberger (h : Wins .point .one .sequence X) :
    ProjectivelyRothberger X :=
  fun _ _ _ _ _ hf hs ↦ h.point_image hf hs

/-- Metrizable images of δ-spaces are Rothberger by metacompactness. -/
theorem ProjectivelyRothberger.of_delta (h : GerlitsNagyDelta X) : ProjectivelyRothberger X := by
  intro Y _ _ _ f hf hs
  have : ParacompactSpace Y := paracompactSpace_of_pseudoMetrizableSpace
  exact (h.image hf hs).rothberger inferInstance

/-- Hurewicz selection passes to all separable metrizable images. -/
theorem ProjectivelyHurewicz.of_hurewicz (h : Hurewicz X) : ProjectivelyHurewicz X :=
  fun _ _ _ _ _ hf hs ↦ h.image hf hs

/-- The γ property passes to all separable metrizable images. -/
theorem ProjectivelyGamma.of_gamma (h : OmegaGamma X) : ProjectivelyGamma X :=
  fun _ _ _ _ _ hf hs ↦ h.of_surjective hf hs

/-- Countability of the images suffices for σ-compactness. -/
theorem FunctionallyCountable.projectivelySigmaCompact (h : FunctionallyCountable X) :
    ProjectivelySigmaCompact X := by
  intro Y _ _ _ f hf hs
  have := (h.image hf hs).countable_of_metrizable
  exact sigmaCompactSpace_of_countable

/-- Countability of the images suffices for the γ property. -/
theorem FunctionallyCountable.projectivelyGamma (h : FunctionallyCountable X) :
    ProjectivelyGamma X := by
  intro Y _ _ _ f hf hs
  have := (h.image hf hs).countable_of_metrizable
  exact OmegaGamma.of_countable

/-- Projective σ-compactness implies projective Hurewicz selection. -/
theorem ProjectivelySigmaCompact.hurewicz (h : ProjectivelySigmaCompact X) :
    ProjectivelyHurewicz X := by
  intro Y _ _ _ f hf hs
  have := h Y f hf hs
  exact hurewicz_of_sigmaCompact

/-- The projective γ property implies projective Hurewicz selection. -/
theorem ProjectivelyGamma.hurewicz (h : ProjectivelyGamma X) : ProjectivelyHurewicz X :=
  fun _ _ _ _ _ hf hs ↦ (h _ _ hf hs).omegaHurewicz.hurewicz

/-- The projective γ property implies projective Rothberger selection. -/
theorem ProjectivelyGamma.rothberger (h : ProjectivelyGamma X) : ProjectivelyRothberger X := by
  intro Y _ _ _ f hf hs
  have : ParacompactSpace Y := paracompactSpace_of_pseudoMetrizableSpace
  exact (h _ _ hf hs).delta.rothberger inferInstance

/-- Projective Hurewicz selection implies projective Menger selection. -/
theorem ProjectivelyHurewicz.menger (h : ProjectivelyHurewicz X) : ProjectivelyMenger X :=
  fun _ _ _ _ _ hf hs ↦ (h _ _ hf hs).mengerSelection

/-- Projective Rothberger selection implies projective Menger selection. -/
theorem ProjectivelyRothberger.menger (h : ProjectivelyRothberger X) : ProjectivelyMenger X :=
  fun _ _ _ _ _ hf hs ↦ (h _ _ hf hs).finite

/-- Functional countability is the intersection of two projective properties. -/
theorem FunctionallyCountable.of_projectivelySigmaCompact_rothberger
    (h : ProjectivelySigmaCompact X) (hr : ProjectivelyRothberger X) :
    FunctionallyCountable X := by
  intro f hf
  have : SigmaCompactSpace (range f) := h.range_image hf
  exact countable_coe_iff.mp (hr.range_image hf).countable_of_sigmaCompact_metrizable

/-- Under Borel's conjecture projectively Rothberger spaces are functionally countable. -/
theorem FunctionallyCountable.of_projectiveRothberger_borel (hc : BorelConjecture)
    (h : ProjectivelyRothberger X) : FunctionallyCountable X :=
  fun _ hf ↦ countable_coe_iff.mp (countable_of_rothberger_borel hc (h.range_image hf))

/-- The projective γ property suffices for completely regular ω-Lindelöf spaces. -/
theorem ProjectivelyGamma.gamma [CompletelyRegularSpace X] (hl : CountableSubcover .omega X)
    (h : ProjectivelyGamma X) : OmegaGamma X :=
  omegaGamma_of_projective hl h

end TopologyByExample
