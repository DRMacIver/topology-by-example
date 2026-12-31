/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionFinite

/-!
# Finiteness criteria for regular spaces with open abelian orbits

Countable pracompactness supplies clustering sequences on a dense
subset. For separable feebly compact spaces we use the separate
continuity result for open accumulation. Both routes give compatible
group structures on all orbits, hence finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Pointwise

namespace TopologyByExample.Alpha.SemitopologicalGroups

open CdhLocallyCompact HomeoGroups SeparateContinuity

variable {X : Type*} [TopologicalSpace X] [RegularSpace X]

/-- In the separable case, feeble compactness gives the two hypotheses
of the continuity criterion. -/
theorem topological_of_feeble [Group X] [SeparatelyContinuousMul X]
    [SeparableSpace X] (h : FeeblyCompactSpace X) : IsTopologicalGroup X := by
  have ha : HasOpenAccumulation X := by
    intro M ho hn
    obtain ⟨x, hx⟩ := h M ho hn
    exact ⟨x, fun V hv ↦ frequently_atTop.mp (hx V hv)⟩
  have := ha.baireSpace
  refine isTopologicalGroup_of_deltaNonmeager ha.deltaNonmeager ?_
  rintro A ho ⟨a, hm⟩
  have hq := stronglyQuasicontinuousAt_of_hasOpenAccumulation
    (f := fun x y : X ↦ y * x) ha continuous_const_mul continuous_mul_const a 1
  obtain ⟨W, hw, hn, hs, V, hv, hmul⟩ :=
    hq A (ho.mem_nhds hm) A (by simpa only [one_mul] using ho.mem_nhds hm)
  refine ⟨W, interior V, hw, hn, hs, isOpen_interior, mem_interior_iff_mem_nhds.mpr hv, ?_⟩
  rintro _ ⟨v, hv, w, hw, rfl⟩
  exact hmul w hw v (interior_subset hv)

variable [OpenOrbitsSpace X] [AbelianHomeomorphismGroup X]

/-- Countable pracompactness, or feeble compactness with separability,
suffices in a regular space. -/
theorem finite_of_regular (h : CountablyPracompactSpace X ∨
    (FeeblyCompactSpace X ∧ SeparableSpace X)) : Finite X := by
  have : PseudocompactSpace X := Or.elim h
    (fun hc ↦ hc.selectivelyPseudocompact.feeblyCompact.pseudocompact)
    (fun hc ↦ hc.1.pseudocompact)
  refine finite_of_orbit_groups fun x ↦ ?_
  have : Nonempty (orbit x) := ⟨x, mem_orbit_self x⟩
  have := abelianHomeomorphismGroup_of_isClopen (clopen_orbit x)
  have := CdhOrbits.homogeneous_orbit x
  obtain ⟨g, _⟩ := has_separate_mul (X := orbit x)
  obtain ⟨f, hf, hs⟩ := onto_orbit x
  refine ⟨g, ?_⟩
  rcases h with h | ⟨h, hsep⟩
  · exact (ClusterCovers.of_pracompact (h.dense_image hf hs.denseRange)).topological
  have := (clopen_orbit x).isOpen.isOpenEmbedding_subtypeVal.separableSpace
  exact topological_of_feeble (h.dense_image hf hs.denseRange)

end TopologyByExample.Alpha.SemitopologicalGroups
