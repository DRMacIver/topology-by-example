/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementBaire
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ParacompactRelative
import TopologyByExample.Theorems.TinyBundle048

/-!
# Pseudocompactness and the levels of principal ultrafilters

A dense relatively compact set suffices for pseudocompactness.
An infinite small set of isolated points precludes it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement

/-- Every continuous real function is bounded on a dense relatively compact set
and hence on its whole domain. -/
theorem pseudocompact_of_dense_relative {X : Type*} [TopologicalSpace X] {A : Set X}
    (hd : Dense A) (ha : WayBelowOpen A univ) : PseudocompactSpace X := by
  refine ⟨fun f ↦ ?_⟩
  have hi : WayBelowOpen (f '' A) univ :=
    WayBelowOpen.mono Subset.rfl (ha.image f.continuous) (subset_univ _)
  have hc := hi.isCompact_closure_of_paracompact
  have hs : range f ⊆ closure (f '' A) := by
    rw [← image_univ, ← hd.closure_eq]
    exact image_closure_subset_closure_image f.continuous
  exact ⟨hc.bddAbove.mono hs, hc.bddBelow.mono hs⟩

namespace Beta

open NovakAccumulation

variable {h : Ultrafilter ℕ → ℕ}

/-- Bounded principal heights give a dense relatively compact set. -/
theorem pseudocompact (hp : (h '' principals).Finite) : PseudocompactSpace (Space h) :=
  pseudocompact_of_dense_relative (dense_principals hp)
    (relative_of_finite_levels (hp.subset (image_mono (image_preimage_subset _ _))))

/-- Unbounded principal heights give an infinite closed set of isolated points. -/
theorem not_pseudocompact (hp : (h '' principals).Infinite) :
    ¬PseudocompactSpace (Space h) := by
  obtain ⟨S, hs, hsmall, hinf⟩ := infinite_small hp
  apply not_pseudocompactSpace_of_isClosed_of_isOpen_singleton _ hsmall.isClosed
    (fun p hp ↦ isolated (hs hp))
  exact fun hf ↦ hinf ((hf.image Space.val).subset fun y hy ↦ ⟨⟨y⟩, hy, rfl⟩)

/-- The height test for pseudocompactness. -/
theorem pseudocompact_iff : PseudocompactSpace (Space h) ↔ (h '' principals).Finite :=
  ⟨fun hc ↦ not_not.mp fun hp ↦ not_pseudocompact hp hc, pseudocompact⟩

end Beta

end TopologyByExample.LevelRefinement
