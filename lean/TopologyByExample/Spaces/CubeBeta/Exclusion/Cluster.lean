/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems

/-!
# Cluster points of a sequence with no convergent subsequence

The established cardinality bound for non-sequentially-compact compact
Hausdorff spaces applies to the closure of the range. Only countably
many of its points can fail to be cluster points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

open CompactHausdorff
open scoped TopologyByExample

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

theorem cluster_lower_bound {u : ℕ → X}
    (h : ¬∃ (x : X) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x)) :
    2 ^ 𝔱 ≤ #{x | MapClusterPt x atTop u} := by
  let S := {x | MapClusterPt x atTop u}
  let K := closure (range u)
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have hn : ¬SeqCompactSpace K := by
    intro hk
    obtain ⟨x, _, φ, hφ, ht⟩ := isSeqCompact_iff_seqCompactSpace.mpr hk
      (x := u) fun n ↦ subset_closure (mem_range_self _)
    exact h ⟨x, φ, hφ, ht⟩
  have hle := two_pow_towerNumber_le_mk_of_compact_t2_not_seqCompact hn
  rw [lift_id] at hle
  have he : K ⊆ range u ∪ S := by
    intro x hx
    refine or_iff_not_imp_left.mpr fun hn ↦ mapClusterPt_iff_frequently.mpr ?_
    intro U hu
    refine frequently_atTop.mpr fun m ↦ ?_
    have ho := ((finite_Iio m).image u).isClosed.isOpen_compl
    have hx' : x ∈ (u '' Iio m)ᶜ := fun ⟨n, _, he⟩ ↦ hn ⟨n, he⟩
    obtain ⟨_, ⟨hy, hy'⟩, n, rfl⟩ := mem_closure_iff_nhds.mp hx _
      (inter_mem hu (ho.mem_nhds hx'))
    exact ⟨n, le_of_not_gt fun h ↦ hy' (mem_image_of_mem u h), hy⟩
  have hc : ℵ₀ < 2 ^ 𝔱 := aleph0_lt_towerNumber.trans (cantor _)
  refine le_of_not_gt fun hlt ↦ ?_
  apply (add_lt_of_lt hc.le (mk_range_le.trans_lt (mk_nat.trans_lt hc)) hlt).not_ge
  exact hle.trans ((mk_le_mk_of_subset he).trans (mk_union_le _ _))

end TopologyByExample.CubeBeta
