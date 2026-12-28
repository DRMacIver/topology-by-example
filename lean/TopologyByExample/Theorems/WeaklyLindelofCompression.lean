/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle010
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Separable metrizable compressions from covering properties

Weak Lindelöfness and pseudocompactness both pass to a coarser metric
topology, where either condition implies separability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.SeparableCompression

/-- A weakly Lindelöf submetrizable space has a separable metrizable compression. -/
public theorem of_weaklyLindelof {X : Type*} [τ : TopologicalSpace X]
    [hm : SubmetrizableSpace X] [hw : WeaklyLindelofSpace X] : SeparableCompression X := by
  obtain ⟨t, ht, hm'⟩ := hm.exists_metrizable_le
  have hc := @continuous_id_of_le X τ t ht
  let := τ
  refine ⟨t, ht, hm', ?_⟩
  have := @WeaklyLindelofSpace.image X X τ t hw id hc Function.surjective_id
  let : TopologicalSpace X := t
  let := metrizableSpaceMetric X
  have : LindelofSpace X := WeaklyLindelofSpace.lindelof
  infer_instance

/-- A pseudocompact submetrizable space has a separable metrizable compression. -/
public theorem of_pseudocompact {X : Type*} [τ : TopologicalSpace X]
    [hm : SubmetrizableSpace X] [hp : PseudocompactSpace X] : SeparableCompression X := by
  obtain ⟨t, ht, hm'⟩ := hm.exists_metrizable_le
  let := τ
  refine ⟨t, ht, hm', ?_⟩
  let : TopologicalSpace X := t
  have : PseudocompactSpace X := ⟨fun g ↦
    @PseudocompactSpace.bddAbove_and_bddBelow_range X τ hp
      (@ContinuousMap.mk X ℝ τ _ g (continuous_iff_le_induced.mpr
        (ht.trans (continuous_iff_le_induced.mp g.continuous))))⟩
  let := metrizableSpaceMetric X
  have : LindelofSpace X := by
    refine ⟨isLindelof_of_countable_subcover fun U ho hu ↦ ?_⟩
    obtain ⟨V, hVo, hV, hVf, hVU⟩ := precise_refinement U ho (univ_subset_iff.mp hu)
    refine ⟨_, (finite_nonempty_locallyFinite_open hVf hVo).countable, fun x _ ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hV.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
    exact mem_iUnion₂.mpr ⟨i, ⟨x, hi⟩, hVU i hi⟩
  infer_instance

end TopologyByExample.SeparableCompression
