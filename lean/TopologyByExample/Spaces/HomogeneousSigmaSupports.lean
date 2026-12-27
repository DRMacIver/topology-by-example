/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaSectors

/-!
# Countable support of a separable image

A closed sector containing the values on a countable dense set also
contains the values on the whole domain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} {b : A → X}

/-- Countably many points are simultaneously supported on a countable set. -/
theorem countable_support {s : Set (sigmaSet b)} (hs : s.Countable) :
    ∃ C : Set A, C.Countable ∧ s ⊆ sector b C := by
  let C := ⋃ x ∈ s, support b x.val
  have hc : C.Countable := hs.biUnion fun x _ ↦ x.property
  refine ⟨C, hc, fun x hx i hi ↦ ?_⟩
  exact not_not.mp fun hn ↦ hi (mem_iUnion₂.mpr ⟨x, hx, hn⟩)

variable [TopologicalSpace X] [T1Space X]

/-- The image of a separable space is contained in a countable subproduct. -/
theorem separable_support {Y : Type*} [TopologicalSpace Y] [SeparableSpace Y]
    {f : Y → sigmaSet b} (hf : Continuous f) :
    ∃ C : Set A, C.Countable ∧ ∀ y, f y ∈ sector b C := by
  obtain ⟨s, hs, hd⟩ := exists_countable_dense Y
  obtain ⟨C, hc, he⟩ := countable_support (hs.image f)
  exact ⟨C, hc, fun y ↦ closure_minimal (image_subset_iff.mp he)
    ((closed_sector b C).preimage hf) (hd y)⟩

/-- A continuous selfmap carries any countable sector into a larger countable sector. -/
theorem enlarge [SeparableSpace X] {f : sigmaSet b → sigmaSet b} (hf : Continuous f)
    (C : Set A) (hc : C.Countable) :
    ∃ D : Set A, D.Countable ∧ C ⊆ D ∧ MapsTo f (sector b C) (sector b D) := by
  have : Countable C := hc.to_subtype
  obtain ⟨D, hd, he⟩ := separable_support (hf.comp (continuous_fill b hc))
  refine ⟨C ∪ D, hc.union hd, subset_union_left, fun x hx ↦ ?_⟩
  apply sector_mono subset_union_right
  simpa only [Function.comp_apply, fill_read hc hx] using he (read C x)

end TopologyByExample.HomogeneousSigma
