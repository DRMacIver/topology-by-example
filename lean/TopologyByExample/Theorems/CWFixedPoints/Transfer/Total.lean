/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.IntervalIndex
public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Sector
public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Attachment

/-!
# Finite sums of prescribed fixed point indices

For a finite family of disjoint realized models covering the fixed points
of a region, the index is the sum of the weights. A compact subset of the
open cell can be enclosed in the stationary part of a suitable disk collar.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

open Lefschetz

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  [CWComplexSpace X] [CompactSpace X] {ι : Type}

theorem index_sum (J : Index X) (s : Finset ι) {M : ι → IntervalModel X}
    (hd : Pairwise fun i j ↦ Disjoint (M i).locus (M j).locus)
    {f : C(X, X)} (hf : ∀ i, (M i).Realized f) {W : Set X}
    (hW : ∀ i ∈ s, (M i).locus ⊆ W)
    (h : ∀ x ∈ W, f x = x → ∃ i ∈ s, x ∈ (M i).locus) :
    J.eval W f = ∑ i ∈ s, ((M i).weight : ℚ) := by
  classical
  induction s using Finset.induction_on generalizing W with
  | empty =>
    rw [Finset.sum_empty]
    exact J.zero fun x hx he ↦ by simpa using h x hx he
  | @insert i t hi ih =>
    have he : (M i).locus ∪ (W \ (M i).locus) = W :=
      union_sdiff_cancel (hW i (Finset.mem_insert_self _ _))
    rw [← he, J.union _ disjoint_sdiff_right, (hf i).index J, Finset.sum_insert hi]
    congr 1
    refine ih ?_ ?_
    · intro j hj x hx
      exact ⟨hW j (Finset.mem_insert_of_mem hj) hx, disjoint_left.mp
        (hd (show j ≠ i by rintro rfl; contradiction)) hx⟩
    intro x hx hx'
    obtain ⟨j, hj, he'⟩ := h x hx.1 hx'
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact (hx.2 he').elim
    exact ⟨j, hj, he'⟩

namespace DiskAttachment

variable {m : ℕ} [T2Space Z] (D : DiskAttachment m Y Z)

theorem collar_for {K : Set Z} (hk : IsCompact K) (hs : K ⊆ range D.chart) :
    ∃ C : Collar, K ⊆ D.disk '' closedBall 0 C.core := by
  let P := insert 0 (closedBall 0 1 ∩ D.disk ⁻¹' K)
  have hP : IsCompact P :=
    ((isCompact_closedBall _ _).inter_right (hk.isClosed.preimage D.disk.continuous)).insert _
  obtain ⟨x, hx, hmax⟩ := hP.exists_isMaxOn (insert_nonempty _ _) continuous_norm.continuousOn
  have hx' : ‖x‖ < 1 := by
    rcases hx with (rfl : x = 0) | ⟨hx, hx'⟩
    · simp
    refine (mem_closedBall_zero_iff.mp hx).lt_of_ne fun he ↦ ?_
    let s : sphere (0 : Fin m → ℝ) 1 := ⟨x, mem_sphere_zero_iff_norm.mpr he⟩
    have hm : D.disk s.val ∈ range D.chart := hs hx'
    rw [D.range_chart, D.cover, D.seam] at hm
    exact hm (mem_range_self _)
  obtain ⟨a, ha, ha'⟩ := exists_between hx'
  obtain ⟨b, hb, hb'⟩ := exists_between ha'
  obtain ⟨c, hc, hc'⟩ := exists_between hb'
  refine ⟨⟨a, b, c, (norm_nonneg _).trans_lt ha, hb, hc, hc'⟩, ?_⟩
  rw [D.range_chart] at hs
  intro z hz
  obtain ⟨y, hy, rfl⟩ := hs hz
  exact ⟨y, mem_closedBall_zero_iff.mpr
    ((hmax (show y ∈ P from Or.inr ⟨ball_subset_closedBall hy, hz⟩)).trans ha.le), rfl⟩

end DiskAttachment

end TopologyByExample.FixedPointIndex
