/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleContraction
public import TopologyByExample.Theorems.LuzinResolution.MiddleLocus
public import TopologyByExample.Theorems.LuzinResolution.Criterion

/-!
# A nullhomotopic embedding with nonmetrizable image

The inclusion of the midpoint section is nullhomotopic, but its image
meets every site. Uncountably many thin sites force nonmetrizability
and exclude pseudocompactness and σ-compactness of the section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

variable {E : Set ℝ}

/-- The midpoint section is dense because it contains every point
at positive height. -/
theorem dense (E : Set ℝ) : Dense (core E) := by
  intro p
  refine mem_closure_iff.mpr fun U hu hp ↦ ?_
  obtain ⟨q, hq, hq'⟩ := above_nonempty hu ⟨p, hp⟩
  exact ⟨q, hq', positive hq⟩

/-- The entire section contracts inside the resolution. -/
theorem null (E : Set ℝ) :
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(Section E, Space E)).Nullhomotopic := by
  have := contractible E
  exact (id_nullhomotopic (Section E)).comp_right
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(Section E, Space E))

/-- No set meeting uncountably many thin sites can be metrizable. -/
theorem nonmetric (h : Thin E) (hu : ¬E.Countable) {K : Set (Space E)}
    (hk : sites K = univ) : ¬MetrizableSpace K := by
  intro hm
  have hc := (h.sites_metrizable_iff K).mpr hm
  rw [hk] at hc
  apply hu
  simpa only [image_univ, Subtype.range_val] using hc.image Subtype.val

/-- Thus the nullhomotopic embedding has dense nonmetrizable image. -/
theorem sharp (h : Thin E) (hb : ∀ x ∈ E, |x| ≤ 1) (hu : ¬E.Countable) :
    ∃ f : C(Section E, Space E), ⇑f = Subtype.val ∧ IsEmbedding f ∧ DenseRange f ∧
      f.Nullhomotopic ∧ ¬MetrizableSpace (range f) := by
  refine ⟨⟨Subtype.val, continuous_subtypeVal⟩, rfl, IsEmbedding.subtypeVal,
    (dense E).denseRange_subtypeVal, null E, ?_⟩
  change ¬MetrizableSpace (range (Subtype.val : Section E → Space E))
  rw [Subtype.range_val]
  exact nonmetric h hu (meets hb)

theorem not_sigma (h : Thin E) (hb : ∀ x ∈ E, |x| ≤ 1) (hu : ¬E.Countable) :
    ¬SigmaCompactSpace (Section E) := by
  intro hs
  obtain ⟨f, -, -, -, hn, hm⟩ := sharp h hb hu
  exact hm ((h.sigma_null_iff f).mp hn)

theorem not_pseudocompact (h : Thin E) (hb : ∀ x ∈ E, |x| ≤ 1) (hu : ¬E.Countable) :
    ¬PseudocompactSpace (Section E) := by
  intro hs
  obtain ⟨f, -, -, -, hn, hm⟩ := sharp h hb hu
  exact hm ((h.null_iff_metrizable f).mp hn)

/-- Every compact subspace is nevertheless metrizable. -/
theorem compact_metrizable (h : Thin E) {K : Set (Space E)}
    (hk : IsCompact K) (hs : K ⊆ core E) : MetrizableSpace K := by
  have := isCompact_iff_compactSpace.mp hk
  let i : C(K, Section E) := ⟨inclusion hs, (IsEmbedding.inclusion hs).continuous⟩
  let j : C(Section E, Space E) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hm := (h.null_iff_metrizable (j.comp i)).mp ((null E).comp_left i)
  change MetrizableSpace (range (Subtype.val : K → Space E)) at hm
  rwa [Subtype.range_val] at hm

end Midpoint

end TopologyByExample.LuzinResolution
