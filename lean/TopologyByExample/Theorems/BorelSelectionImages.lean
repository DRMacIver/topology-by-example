/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelSelectionBalls
import TopologyByExample.Theorems.PolishSpacesOrderDim
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Countability detected by continuous real functions

If every real image of a separable metrizable space is countable, its
distance functions give a clopen base. The space embeds in the line, so it
is countable. This gives countability of all metrizable images of δ and
Rothberger spaces under Borel's conjecture.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Metric TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

/-- Borel's conjecture on subsets of the real line. -/
@[expose] def BorelConjecture : Prop :=
  ∀ S : Set ℝ, StrongMeasureZero S → S.Countable

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Real-valued continuous maps detect uncountability of separable
metrizable spaces. -/
theorem countable_of_real_images [SeparableSpace X] [MetrizableSpace X]
    (h : ∀ f : X → ℝ, Continuous f → (range f).Countable) : Countable X := by
  let := metrizableSpaceMetric X
  have : ZeroDimensionalSpace X := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsClopen.isOpen hs) ?_
    intro x U hx ho
    obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.mp ho x hx
    let f := fun y : X ↦ dist y x
    have hc : Continuous f := continuous_id.dist continuous_const
    obtain ⟨t, ht, hrt⟩ := ((h f hc).dense_compl ℝ).exists_mem_open isOpen_Ioo
      (nonempty_Ioo.mpr hr)
    have he : ball x t = closedBall x t := by
      ext y
      rw [mem_ball, mem_closedBall]
      exact ⟨fun e ↦ le_of_lt e, fun e ↦ lt_of_le_of_ne e (fun eq ↦ ht ⟨y, eq⟩)⟩
    exact ⟨ball x t, ⟨he.symm ▸ isClosed_closedBall, isOpen_ball⟩, mem_ball_self hrt.1,
      (ball_subset_ball hrt.2.le).trans hrU⟩
  have := PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine (X := X)
  obtain ⟨f, hf⟩ := EmbeddableInRealLine.out (X := X)
  refine countable_univ_iff.mp (((h f hf.continuous).preimage hf.injective).mono ?_)
  exact fun x _ ↦ ⟨x, rfl⟩

/-- It suffices to test continuous real images for countability of any
separable metrizable image. -/
theorem countable_range_of_real_images [MetrizableSpace Y]
    (h : ∀ g : X → ℝ, Continuous g → (range g).Countable)
    {f : X → Y} (hf : Continuous f) [SeparableSpace (range f)] : (range f).Countable := by
  refine countable_coe_iff.mp (countable_of_real_images fun g hg ↦ ?_)
  simpa only [range_comp, rangeFactorization_surjective.range_eq, image_univ] using
    h (g ∘ rangeFactorization f) (hg.comp hf.rangeFactorization)

private theorem countable_image {M : Type*} [MetricSpace M] (hc : BorelConjecture)
    (h : ∀ g : X → ℝ, Continuous g → StrongMeasureZero (range g))
    {f : X → M} (hf : Continuous f)
    (hs : Nonempty (range f) → StrongMeasureZero (range (rangeFactorization f))) :
    (range f).Countable := by
  rcases isEmpty_or_nonempty (range f) with hem | hne
  · exact countable_coe_iff.mp inferInstance
  have h' := hs hne
  rw [rangeFactorization_surjective.range_eq] at h'
  have := h'.separableSpace
  exact countable_range_of_real_images (fun g hg ↦ hc _ (h g hg)) hf

/-- Under Borel's conjecture, metrizable continuous images of δ spaces
are countable. -/
theorem GerlitsNagyDelta.countable_range [MetrizableSpace Y]
    (h : GerlitsNagyDelta X) (hc : BorelConjecture) {f : X → Y} (hf : Continuous f) :
    (range f).Countable := by
  let := metrizableSpaceMetric Y
  exact countable_image hc (fun _ hg ↦ h.strongMeasureZero_range hg) hf
    (fun _ ↦ h.strongMeasureZero_range hf.rangeFactorization)

/-- Under Borel's conjecture, metrizable continuous images of Rothberger
spaces are countable. -/
theorem Rothberger.countable_range [MetrizableSpace Y]
    (h : Rothberger X) (hc : BorelConjecture) {f : X → Y} (hf : Continuous f) :
    (range f).Countable := by
  let := metrizableSpaceMetric Y
  exact countable_image hc (fun _ hg ↦ h.strongMeasureZero_range hg) hf
    (fun _ ↦ h.strongMeasureZero_range hf.rangeFactorization)

/-- Under Borel's conjecture, every metrizable δ space is countable. -/
theorem GerlitsNagyDelta.countable [MetrizableSpace X] (h : GerlitsNagyDelta X)
    (hc : BorelConjecture) : Countable X :=
  countable_univ_iff.mp (by simpa only [range_id] using h.countable_range hc continuous_id)

/-- Under Borel's conjecture, every metrizable Rothberger space is countable. -/
theorem Rothberger.countable [MetrizableSpace X] (h : Rothberger X)
    (hc : BorelConjecture) : Countable X :=
  countable_univ_iff.mp (by simpa only [range_id] using h.countable_range hc continuous_id)

/-- Under Borel's conjecture, every metrizable γ space is countable. -/
theorem GerlitsNagy.countable [MetrizableSpace X] (h : GerlitsNagy X)
    (hc : BorelConjecture) : Countable X :=
  (omegaGamma_of_selectionS1 h).delta.countable hc

end TopologyByExample.SelectionPrinciples
