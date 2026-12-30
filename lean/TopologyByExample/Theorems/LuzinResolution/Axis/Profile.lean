/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Local
public import TopologyByExample.Theorems.LuzinResolution.MiddleSharp
public import TopologyByExample.Theorems.LuzinResolution.SigmaCriterion

/-!
# Countability obstructions on the axis

Every neighbourhood sees uncountably many fibres. Yet the
inclusion of the axis into the full resolution is nullhomotopic,
which rules out several compactness properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

variable {E : Set ℝ}

theorem meets_all (hu : Throughout E) : sites (line E interval) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  have hx := Ioo_subset_Icc_self (hu.sub x.property)
  exact ⟨_, mid_mem E hx (abs_le.mpr hx), rfl, rfl⟩

/-- No point has a second countable neighbourhood. -/
theorem every_locus (h : Thin E) (hu : Throughout E) (p : Points E) :
    p ∈ Components.locus (Points E) := by
  rw [Midpoint.locus h (meets_all hu) p, Components.locus_eq h hu,
    closure_Ioo (by norm_num : (-1 : ℝ) ≠ 1)]
  exact p.property.2

theorem no_network (h : Thin E) (hu : Throughout E) : ¬CountableNetwork (Points E) := by
  intro hn
  have hs := (h.sites_iff _).mpr ((h.network_iff _).mp hn)
  rw [meets_all hu] at hs
  apply uncountable hu
  simpa only [image_univ, Subtype.range_val] using hs.image Subtype.val

theorem nonsemi (h : Thin E) (hu : Throughout E) : ¬Develop.Semi (Points E) :=
  h.not_semiMetric (fun _ hx ↦ abs_le.mpr (Ioo_subset_Icc_self (hu.sub hx)))
    (uncountable hu) IsEmbedding.subtypeVal fun _ ha ↦ ⟨atPos _ _ ha, rfl⟩

/-- The inclusion into the resolution factors through the contractible
midpoint section. Its image is nonmetrizable. -/
theorem inclusion (h : Thin E) (hu : Throughout E) :
    ∃ f : C(Points E, Space E), f.Nullhomotopic ∧ ¬MetrizableSpace (range f) := by
  let i : C(Points E, Section E) :=
    ⟨Set.inclusion inter_subset_left, (IsEmbedding.inclusion inter_subset_left).continuous⟩
  refine ⟨⟨Subtype.val, continuous_subtypeVal⟩, (Midpoint.null E).comp_left i, ?_⟩
  change ¬MetrizableSpace (range (Subtype.val : Points E → Space E))
  rw [Subtype.range_val]
  exact nonmetric h (uncountable hu) (meets_all hu)

theorem no_pseudocompact (h : Thin E) (hu : Throughout E) : ¬PseudocompactSpace (Points E) := by
  intro hs
  obtain ⟨f, hf, hm⟩ := inclusion h hu
  exact hm ((h.null_iff_metrizable f).mp hf)

theorem no_sigma (h : Thin E) (hu : Throughout E) : ¬SigmaCompactSpace (Points E) := by
  intro hs
  obtain ⟨f, hf, hm⟩ := inclusion h hu
  exact hm ((h.sigma_null_iff f).mp hf)

theorem no_lindelofSigma (h : Thin E) (hu : Throughout E) : ¬LindelofSigma (Points E) := by
  intro hs
  obtain ⟨f, hf, hm⟩ := inclusion h hu
  exact hm ((h.lindelofSigma_null_iff hs f).mp hf)

/-- The countability and compactness properties excluded by sites throughout. -/
theorem smallness (h : Thin E) (hu : Throughout E) :
    (∀ p : Points E, p ∈ Components.locus (Points E)) ∧ ¬Develop.Semi (Points E) ∧
      ¬PseudocompactSpace (Points E) ∧ ¬LindelofSigma (Points E) :=
  ⟨every_locus h hu, nonsemi h hu, no_pseudocompact h hu, no_lindelofSigma h hu⟩

end Axis

end TopologyByExample.LuzinResolution
