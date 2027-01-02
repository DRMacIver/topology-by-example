/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Theorems.QuasiPolish
public import TopologyByExample.Theorems.QuasiStrategy

/-!
# The double origin plane is quasi-Polish

Each origin has an open neighbourhood modelled on an open Euclidean half-plane
with a single boundary point. These two charts and the punctured plane give
an open cover by Polish subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set

namespace TopologyByExample.DoubleOriginPlane

private theorem chart {S : Set (ℝ × ℝ)} {g : ℝ × ℝ → DoubleOriginPlane}
    (hg : ContinuousOn g S) (hj : ∀ z, proj (g z) = z) (hs : IsGδ S) :
    ConvergentlyStronglyChoquetSpace (range (S.domRestrict g)) := by
  have he : IsEmbedding (S.domRestrict g) := by
    refine .of_comp (continuousOn_iff_continuous_domRestrict.mp hg) continuous_proj ?_
    have h : proj ∘ S.domRestrict g = Subtype.val := funext fun z ↦ hj z
    rw [h]
    exact .subtypeVal
  have hc : CompletelyQuasiMetrizableSpace (ℝ × ℝ) := .of_completelyMetrizable
  exact (ConvergentlyStronglyChoquetSpace.invariant he.toHomeomorph).mp
    (hc.convergentlyStronglyChoquet.isGδ hs)

private theorem upper_chart : ConvergentlyStronglyChoquetSpace upper := by
  have h : range (upperPlane.domRestrict pt) = upper := by
    ext x
    constructor
    · rintro ⟨⟨z, hz⟩, rfl⟩
      exact ⟨z, rfl, hz⟩
    · rintro ⟨z, rfl, hz⟩
      exact ⟨⟨z, hz⟩, rfl⟩
  rw [← h]
  exact chart continuousOn_pt_upperPlane proj_pt
    (isClosed_singleton.isGδ.union (isOpen_lt continuous_const continuous_snd).isGδ)

private theorem lower_chart : ConvergentlyStronglyChoquetSpace lower := by
  have h : range (lowerPlane.domRestrict ptLower) = lower := by
    ext x
    constructor
    · rintro ⟨⟨z, hz⟩, rfl⟩
      change ptLower z ∈ lower
      by_cases h : z = 0
      · simpa only [ptLower, ite_eq_left h] using origin'_mem_lower
      rw [ptLower, ite_eq_right h, pt_mem_lower]
      exact Or.resolve_left hz h
    · rintro (rfl | ⟨z, rfl, hz⟩)
      · exact ⟨⟨0, Or.inl rfl⟩, by simp [ptLower]⟩
      have h : z ≠ 0 := by rintro rfl; exact lt_irrefl (0 : ℝ) hz
      exact ⟨⟨z, Or.inr hz⟩, by simp [ptLower, h]⟩
  rw [← h]
  exact chart continuousOn_ptLower_lowerPlane proj_ptLower
    (isClosed_singleton.isGδ.union (isOpen_lt continuous_snd continuous_const).isGδ)

/-- The two half-plane charts and the punctured plane supply local convergent strategies. -/
theorem quasiPolishSpace : QuasiPolishSpace DoubleOriginPlane := by
  have := t2Space
  refine QuasiPolishSpace.game_iff.mpr ⟨secondCountableTopology, inferInstance,
    ConvergentlyStronglyChoquetSpace.of_openCover fun x ↦ ?_⟩
  rcases eq_origin'_or_eq_pt x with rfl | ⟨z, rfl⟩
  · exact ⟨lower, origin'_mem_lower, isOpen_lower, lower_chart⟩
  by_cases h : z = 0
  · exact ⟨upper, pt_mem_upper.mpr (.inl h), isOpen_upper, upper_chart⟩
  exact ⟨range away, ⟨⟨z, h⟩, rfl⟩, isOpenEmbedding_away.isOpen_range,
    chart continuousOn_pt_punctured proj_pt isOpen_punctured.isGδ⟩

end TopologyByExample.DoubleOriginPlane
