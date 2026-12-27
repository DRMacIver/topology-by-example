/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.BorelGamma
import TopologyByExample.Theorems.MetaLindelofPoints
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.Paracompactness

/-!
# Metrizable images of functionally countable spaces

A metrizable image has countable extent by normality, so is separable.
Real-valued functions then detect its countability. In particular every
continuous image in a submetrizable space is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.FunctionallyCountable

open SelectionPrinciples CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A metrizable functionally countable space is countable. -/
theorem countable_of_metrizable [MetrizableSpace X] (h : FunctionallyCountable X) :
    Countable X := by
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  have : MetaLindelofSpace X := meta_of_metacompact
  have : LindelofSpace X := lindelof_of_meta_countableExtent_closedPoints
    countable_empty (fun x ↦ ⟨x, subset_closure rfl, Or.inl isClosed_singleton⟩) h.countableExtent
  exact countable_of_real_images h

/-- A metrizable image is countable, without a separability hypothesis on the target. -/
theorem metric_image (h : FunctionallyCountable X) [MetrizableSpace Y]
    {f : X → Y} (hf : Continuous f) : (range f).Countable :=
  countable_coe_iff.mp (h.range_image hf).countable_of_metrizable

/-- Every submetrizable image of a functionally countable space is countable. -/
theorem submetrizable_image (h : FunctionallyCountable X) [hs : SubmetrizableSpace Y]
    {f : X → Y} (hf : Continuous f) : (range f).Countable := by
  obtain ⟨τ, hτ, he⟩ := hs.exists_metrizable_le
  exact @metric_image X Y _ τ h he f (continuous_iff_coinduced_le.mpr (hf.coinduced_le.trans hτ))

/-- A submetrizable functionally countable space is countable. -/
theorem countable_of_submetrizable [SubmetrizableSpace X] (h : FunctionallyCountable X) :
    Countable X :=
  countable_univ_iff.mp (by simpa only [range_id] using h.submetrizable_image continuous_id)

/-- A countable family of continuous real functions takes only countably many joint values. -/
theorem joint_image (h : FunctionallyCountable X) {ι : Type*} [Countable ι] {f : ι → X → ℝ}
    (hf : ∀ i, Continuous (f i)) : (range fun x i ↦ f i x).Countable :=
  h.metric_image (continuous_pi hf)

/-- Countability of real images implies strong zero-dimensionality. -/
theorem stronglyZeroDimensional (h : FunctionallyCountable X) : StronglyZeroDimensionalSpace X :=
  strong_of_countable_nonisolated_image fun f hf ↦ (h f hf).mono (image_subset_range _ _)

/-- Under Borel's conjecture every Rothberger space is functionally countable. -/
theorem of_rothberger (hc : BorelConjecture) (h : Wins .point .one .sequence X) :
    FunctionallyCountable X :=
  fun _ hf ↦ (rothberger_of_wins h).countable_range hc hf

/-- Under Borel's conjecture every Gerlits–Nagy δ-space is functionally countable. -/
theorem of_delta (hc : BorelConjecture) (h : GerlitsNagyDelta X) : FunctionallyCountable X :=
  fun _ hf ↦ h.countable_range hc hf

/-- Countable metrizable images suffice for γ selection in a completely regular
ω-Lindelöf space. -/
theorem gamma [CompletelyRegularSpace X] (h : FunctionallyCountable X)
    (hl : CountableSubcover .omega X) : OmegaGamma X := by
  apply omegaGamma_of_projective hl
  intro Y _ _ _ f hf hs
  have := (h.image hf hs).countable_of_metrizable
  exact OmegaGamma.of_countable

end TopologyByExample.FunctionallyCountable
