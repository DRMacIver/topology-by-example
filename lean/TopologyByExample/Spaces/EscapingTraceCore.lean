/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceEmbedding
public import TopologyByExample.Spaces.MooreTraceEmbedding

/-!
# Deleting the extra limit points

The old copy and the integers form a dense subspace carrying exactly
the original trace topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology Filter

variable {X : Type} [TopologicalSpace X] (M : Data X)

/-- The inclusion of the original trace extension. -/
def includeCore : M.core.Space → M.Space
  | .old x => old x
  | .added n => added n

theorem core_injective : Function.Injective M.includeCore := by
  rintro (x | n) (y | m) h <;> simp_all [includeCore]

theorem preimage_patch (i : M.core.base) (k : ℕ) :
    M.includeCore ⁻¹' M.patch i k = M.core.patch i k := by
  ext p
  cases p <;> rfl

theorem core_continuous : Continuous M.includeCore := by
  refine continuous_def.mpr fun U ho ↦ MooreTraces.Data.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨i, k, hi, hs⟩ := patch_of_open ho (show old x ∈ U from hx)
  refine ⟨i, k, hi, ?_⟩
  rw [← M.preimage_patch]
  exact preimage_mono hs

theorem core_embedding : IsEmbedding M.includeCore := by
  apply IsEmbedding.mk' _ M.core_injective
  intro p
  refine le_antisymm ?_ (tendsto_iff_comap.mp (M.core_continuous.tendsto p))
  intro U hu
  apply mem_comap.mpr
  cases p with
  | old x =>
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨i, k, hi, hs⟩ := MooreTraces.Data.patch_of_open ho hx
    exact ⟨M.patch i k, (M.patch_open i k).mem_nhds (old_patch.mpr hi),
      by rw [M.preimage_patch]; exact hs.trans hv⟩
  | added n =>
    refine ⟨{added n}, (M.singleton_open n).mem_nhds rfl, fun q hq ↦ ?_⟩
    have he : q = .added n := M.core_injective (mem_singleton_iff.mp hq)
    exact he.symm ▸ mem_of_mem_nhds hu

theorem core_dense : DenseRange M.includeCore :=
  M.integers_dense.mono (range_subset_iff.mpr fun n ↦ ⟨.added n, rfl⟩)

end TopologyByExample.EscapingTraces.Data
