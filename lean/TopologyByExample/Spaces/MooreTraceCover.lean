/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceEmbedding
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Countable covering properties of integer extensions

A closed copy of the original space together with countably many points
gives two immediate characterizations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem partition : (univ : Set M.Space) = range old ∪ range added := by
  refine Subset.antisymm ?_ (subset_univ _)
  rintro (x | n) _
  · exact Or.inl (mem_range_self x)
  exact Or.inr (mem_range_self n)

instance [LindelofSpace X] : LindelofSpace M.Space := by
  rw [← isLindelof_univ_iff, M.partition]
  exact (isLindelof_range M.old_continuous).union (countable_range _).isLindelof

theorem lindelof_iff : LindelofSpace M.Space ↔ LindelofSpace X :=
  ⟨fun _ ↦ M.embedding.LindelofSpace, fun _ ↦ inferInstance⟩

instance [SigmaCompactSpace X] : SigmaCompactSpace M.Space := by
  obtain ⟨K, hc, he⟩ := isSigmaCompact_univ (X := X)
  refine ⟨fun n ↦ old '' K n ∪ {added n},
    fun n ↦ ((hc n).image M.old_continuous).union isCompact_singleton, ?_⟩
  refine Subset.antisymm (subset_univ _) ?_
  rintro (x | n) _
  · obtain ⟨m, hm⟩ := mem_iUnion.mp (show x ∈ ⋃ j, K j from he.symm ▸ mem_univ x)
    exact mem_iUnion.mpr ⟨m, Or.inl (mem_image_of_mem _ hm)⟩
  exact mem_iUnion.mpr ⟨n, Or.inr rfl⟩

theorem sigma_compact_iff : SigmaCompactSpace M.Space ↔ SigmaCompactSpace X :=
  ⟨fun _ ↦ M.embedding.sigmaCompactSpace, fun _ ↦ inferInstance⟩

end TopologyByExample.MooreTraces.Data
