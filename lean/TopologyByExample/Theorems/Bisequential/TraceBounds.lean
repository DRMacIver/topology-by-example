/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Local
public import TopologyByExample.Theorems.RelativeCompactTraces
import all TopologyByExample.Theorems.CompactGameBounds

/-!
# Compact bounds from large compact traces under PFA

An injective sequence escaping every compact set cannot lie in a relatively
compact set of a σ-compact or hereditarily Lindelöf space. Under PFA this
gives compact bounds from the k-Menger property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Bisequential

open CoverGames

universe u

variable {X : Type u} [TopologicalSpace X] (h : Wins .compact .fin .sequence X)
  (hp : SetTheory.PFAFor.{u})

include h hp

/-- Under PFA, either hereditary Lindelöfness or σ-compactness ensures
compact bounds for relatively compact subsets in a k-Menger space. -/
theorem bounds_of_cover (hx : HereditarilyLindelofSpace X ∨ SigmaCompactSpace X) :
    CompactBounds X := by
  intro B hb
  refine compact_of_sequence_bounds h.countable fun f hf ↦ ?_
  by_contra hn
  obtain ⟨D, hd, hi, hm⟩ := escape hp h _ (countable_range f) hn
  let g (n) := (hi.natEmbedding D n).val
  have hg (n) : g n ∈ D := (hi.natEmbedding D n).property
  have hs (n) : g n ∈ B := range_subset_iff.mpr hf (hd (hg n))
  have hgi : Function.Injective g :=
    Subtype.val_injective.comp (hi.natEmbedding D).injective
  rcases hx with hl | hk
  · obtain ⟨x, φ, hφ, ht⟩ := SequenceLimits.subsequence_of_hereditarilyLindelof hb hs
    apply infinite_range_of_injective (hgi.comp hφ.injective)
    exact (hm _ ht.isCompact_insert_range).subset
      (subset_inter (range_subset_iff.mpr fun n ↦ hg (φ n)) (subset_insert _ _))
  obtain ⟨s, -, hsi, K, hc, hK⟩ := compactTraces.tall_sigmaCompact hs hb univ infinite_univ
  exact (hsi.image hgi.injOn) ((hm K hc).subset
    (subset_inter (image_subset_iff.mpr fun n _ ↦ hg n) hK))

/-- Enlarge the members of a countable relatively compact cover. -/
theorem sigma_hereditarilyLindelof [HereditarilyLindelofSpace X] [SigmaRelative X] :
    SigmaCompactSpace X :=
  (bounds_of_cover h hp (.inl inferInstance)).sigma

/-- Enlarge relatively compact neighbourhoods in a hereditarily Lindelöf space. -/
theorem core_hereditarilyLindelof [HereditarilyLindelofSpace X] [CoreCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  (bounds_of_cover h hp (.inl inferInstance)).localCompact

/-- Enlarge relatively compact neighbourhoods in a σ-compact space. -/
theorem core_sigmaCompact [SigmaCompactSpace X] [CoreCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  (bounds_of_cover h hp (.inr inferInstance)).localCompact

end TopologyByExample.Bisequential
