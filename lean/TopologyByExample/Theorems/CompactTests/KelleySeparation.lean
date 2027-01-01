/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.Kelleyfication
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.Theorems.K3Pairs
import TopologyByExample.Theorems.LeafBundle027

/-!
# Hausdorff separation and compact probes

The equalizers of compact Hausdorff probes are unchanged by Kelleyfication.
Consequently the Kelleyfication is weak Hausdorff exactly when the original
space is k₂-Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.CondensedTopology

open CompactTests

universe u v

variable (X : Type u) [TopologicalSpace X]

/-- Kelleyfication preserves and reflects the closed-equalizer test for k₂-Hausdorffness. -/
theorem kTwoHausdorff_kelleyfication_iff :
    KTwoHausdorff (Kelleyfication X) ↔ KTwoHausdorff X := by
  constructor
  · exact fun h ↦ ⟨fun K _ _ _ f g hf hg ↦ h.out K _ _
      (Kelleyfication.continuous_iff.mpr hf) (Kelleyfication.continuous_iff.mpr hg)⟩
  · exact fun h ↦ ⟨fun K _ _ _ f g hf hg ↦ h.out K _ _
      (Kelleyfication.continuous_equiv.comp hf) (Kelleyfication.continuous_equiv.comp hg)⟩

/-- The Kelleyfication is weak Hausdorff exactly when compact Hausdorff probes into the
original space have closed equalizers. -/
theorem weakHausdorffSpace_kelleyfication_iff :
    WeakHausdorffSpace (Kelleyfication X) ↔ KTwoHausdorff X := by
  rw [← kTwoHausdorff_kelleyfication_iff]
  exact ⟨fun h ↦ Classical.byContradiction (ForbiddenTriples.f15_1 _ h),
    fun _ ↦ two_k2h_cgwh.2⟩

/-- A weak Hausdorff space covered by a single compact Hausdorff probe is compact Hausdorff. -/
theorem compactSpace_t2Space_of_surjective {X : Type u} [TopologicalSpace X]
    [WeakHausdorffSpace X] {K : Type v} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → X} (hf : Continuous f) (hs : Function.Surjective f) :
    CompactSpace X ∧ T2Space X := by
  have h := hausdorff_image hf
  rw [Set.range_eq_univ.mpr hs] at h
  exact ⟨hs.compactSpace hf, (Homeomorph.Set.univ X).t2Space⟩

end TopologyByExample.CondensedTopology
