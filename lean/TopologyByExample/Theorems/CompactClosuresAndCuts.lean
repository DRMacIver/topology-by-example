/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountablyParacompactRelative
public import TopologyByExample.Theorems.OrbitIntervals
import Mathlib.Tactic.TypeStar

/-!
# Compact closures and orbits of cut points

In a countably paracompact space the closure of any compact set is
countably compact. Three covering properties turn this into compactness.
When path images have compact closure, a moving cut point would force a
compact set with nonempty interior under suitable orbit hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CountablyParacompactSpace

variable [CountablyParacompactSpace X] {K : Set X}

/-- Compact sets have countably compact closure in a countably paracompact space. -/
theorem countablyCompact_closure (hk : IsCompact K) : IsCountablyCompact (closure K) := by
  apply WayBelowOpen.isCountablyCompact_closure
  refine ⟨subset_univ _, fun U ho hc ↦ ?_⟩
  obtain ⟨F, hf, hfin, hcov⟩ := hk.elim_finite_subcover_image ho
    (by simpa only [sUnion_eq_biUnion] using (subset_univ K).trans hc)
  exact ⟨F, hf, hfin, by simpa only [sUnion_eq_biUnion] using hcov⟩

/-- Submetacompactness upgrades the closure to a compact set. -/
theorem compactClosure_of_submeta [SubmetacompactSpace X] (hk : IsCompact K) :
    IsCompact (closure K) :=
  compact_of_submeta isClosed_closure (countablyCompact_closure hk)

/-- Meta-Lindelöfness upgrades the closure to a compact set. -/
theorem compactClosure_of_meta [MetaLindelofSpace X] (hk : IsCompact K) :
    IsCompact (closure K) :=
  compact_of_meta isClosed_closure (countablyCompact_closure hk)

/-- The van Douwen D-space property upgrades the closure to a compact set. -/
theorem compactClosure_of_dSpace (h : VanDouwenDSpace X) (hk : IsCompact K) :
    IsCompact (closure K) :=
  h.compact_of_countablyCompact isClosed_closure (countablyCompact_closure hk)

end CountablyParacompactSpace

namespace OrbitIntervals

variable [AbelianHomeomorphismGroup X] [LocallyConnectedSpace X]
  [FinitelyManyOrbitsSpace X] [NowhereLocallyCompactSpace X] [PathPreconnectedSpace X]

/-- The closure of a crossing path would have nonempty interior if a cut point moved. -/
theorem fixes_cut_of_compactClosure {p : X}
    (hc : ∀ ⦃K : Set X⦄, IsCompact K → IsCompact (closure K))
    (hp : ¬ IsPreconnected ({p}ᶜ : Set X)) (g : X ≃ₜ X) : g p = p := by
  by_contra hg
  obtain ⟨b, D, ho, hd, -, dense⟩ := exists_interval hp hg
  obtain ⟨f⟩ := PathPreconnectedSpace.joined p b
  have hs : D ⊆ closure (range f) := by
    refine dense.trans (closure_mono fun x hx ↦ ?_)
    exact hx.2.2 _ (isPreconnected_range f.continuous) ⟨0, f.source⟩ ⟨1, f.target⟩
  exact (hd.mono (interior_maximal hs ho)).ne_empty
    (NowhereLocallyCompactSpace.out _ (hc (isCompact_range f.continuous)))

/-- A cut point gives a common fixed point when compact sets have compact closure. -/
theorem fixedPoint_of_compactClosure [HasCutPoint X]
    (hc : ∀ ⦃K : Set X⦄, IsCompact K → IsCompact (closure K)) :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  exact ⟨fun g ↦ ⟨p, fixes_cut_of_compactClosure hc hp g⟩⟩

end OrbitIntervals

end TopologyByExample
