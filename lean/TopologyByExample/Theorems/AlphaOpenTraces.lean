/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOpenCodes
public import Mathlib.Topology.Compactness.SigmaCompact
import all TopologyByExample.Theorems.AlphaOpenCodes

/-!
# Changing the enumeration of a coded topology

Traces on smaller enumerated supports are continuous images of traces
on the larger support. In the compact Cantor cube this preserves the
Fσ property as well as analyticity, even with repetitions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {f g : ℕ → X}

/-- Reading an enumeration along any sequence of indices takes the
continuous image of the family of open codes. -/
theorem openCodes_comp (f : ℕ → X) (r : ℕ → ℕ) :
    openCodes (f ∘ r) = (fun z ↦ z ∘ r) '' openCodes f := by
  classical
  ext z
  constructor
  · rintro ⟨U, hu, he⟩
    let w (i) := decide (f i ∈ U)
    have hw : decode w = f ⁻¹' U := by
      ext i
      simp only [decode, mem_ofPred_eq, w, decide_eq_true_eq, mem_preimage]
    refine ⟨w, ⟨U, hu, hw⟩, funext fun n ↦ Bool.eq_iff_iff.mpr ?_⟩
    change (r n ∈ decode w) ↔ n ∈ decode z
    rw [he, hw]
    rfl
  rintro ⟨w, ⟨U, hu, he⟩, rfl⟩
  exact ⟨U, hu, congrArg (preimage r) he⟩

/-- An analytic topology induces analytic traces on every smaller support. -/
theorem analytic_openCodes_of_subset (ha : AnalyticSet (openCodes f)) (h : range g ⊆ range f) :
    AnalyticSet (openCodes g) := by
  choose r hr using fun n ↦ h (mem_range_self n)
  rw [← show f ∘ r = g from funext hr, openCodes_comp]
  exact ha.image_of_continuous (continuous_pi fun i ↦ continuous_apply (r i))

/-- Analogous restriction for a countable union of compact families of opens. -/
theorem sigmaCompact_openCodes_of_subset (ha : IsSigmaCompact (openCodes f))
    (h : range g ⊆ range f) : IsSigmaCompact (openCodes g) := by
  choose r hr using fun n ↦ h (mem_range_self n)
  rw [← show f ∘ r = g from funext hr, openCodes_comp]
  exact ha.image (continuous_pi fun i ↦ continuous_apply (r i))

/-- A countable union of compact families of open sets is analytic. -/
theorem analytic_openCodes_of_sigmaCompact (ha : IsSigmaCompact (openCodes f)) :
    AnalyticSet (openCodes f) := by
  have : PolishSpace (ℕ → Bool) := {}
  obtain ⟨K, hk, he⟩ := ha
  rw [← he]
  exact AnalyticSet.iUnion fun n ↦ (hk n).isClosed.analyticSet

/-- In the subspace topology the coded traces are unchanged. -/
theorem openCodes_inducing {Y : Type*} [TopologicalSpace Y] {e : X → Y}
    (he : IsInducing e) (f : ℕ → X) : openCodes (e ∘ f) = openCodes f := by
  ext z
  constructor
  · rintro ⟨U, hu, hz⟩
    exact ⟨e ⁻¹' U, hu.preimage he.continuous, hz⟩
  rintro ⟨U, hu, hz⟩
  obtain ⟨V, hv, rfl⟩ := he.isOpen_iff.mp hu
  exact ⟨V, hv, hz⟩

end TopologyByExample.Alpha
