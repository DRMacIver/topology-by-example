/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeletionChoquetReplies
import all TopologyByExample.Theorems.PointGames

/-!
# Winning the strong Choquet game after an ideal refinement

Closed envelopes trap late marks whenever the limit lies in an
exception. The marked points must then be eventually constant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.DeletionChoquet

open Set Filter Topology TopologicalSpace IdealRefinement


variable {X : Type*} {J : Order.Ideal (Set X)}

namespace Plan

theorem wins [MetricSpace X] [CompleteSpace X] (L : Plan J) :
    StronglyChoquetSpace (IdealRefinement J) := by
  classical
  choose R hr using L.reply_exists
  refine ⟨R, fun n t p h ↦ ⟨(hr n t p).legal h, (hr n t p).sub⟩, ?_⟩
  intro p hp hn
  let x (n : ℕ) := toBase (p n).1
  let V (n : ℕ) := R n (past p n) (p n)
  have hv (n : ℕ) : L.Reply n (past p n) (p n) (V n) := hr _ _ _
  have hd : Antitone V :=
    antitone_nat_of_succ_le fun n ↦ (hv (n + 1)).sub.trans (hn n)
  have ht {n m : ℕ} (h : n ≤ m) : (p m).1 ∈ V n :=
    hd h (mem_of_mem_nhds ((hv m).legal (hp m)))
  have hc : CauchySeq x := by
    refine Metric.cauchySeq_iff'.mpr fun ε he ↦ ?_
    obtain ⟨n, hs⟩ := exists_nat_one_div_lt he
    exact ⟨n, fun m hm ↦ ((hv n).small _ (ht hm)).trans hs⟩
  obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete hc
  have hcl (n : ℕ) : y ∈ closure (toBase '' V n) :=
    isClosed_closure.mem_of_tendsto hy <|
      (eventually_ge_atTop n).mono fun _ hm ↦ subset_closure (mem_image_of_mem _ (ht hm))
  refine ⟨toBase.symm y, fun i ↦ ?_⟩
  by_contra ho
  obtain ⟨m, hm⟩ := L.cover (p i) (hp i) (toBase.symm y) ((hv i).kept (hcl i)) ho
  let N := max i m + 1
  have hi : i < N := Nat.lt_succ_of_le (le_max_left _ _)
  have hj : m < N := Nat.lt_succ_of_le (le_max_right _ _)
  have hs : x =ᶠ[atTop] (fun _ ↦ x N) := by
    filter_upwards [eventually_ge_atTop N] with n hn'
    have hm' : x n ∈ L.part (p i) m :=
      (hv n).mark ⟨i, hi.trans_le hn'⟩ ⟨m, hj.trans_le hn'⟩ y (hcl n) hm
    exact congrArg toBase ((hv N).unique ⟨i, hi⟩ ⟨m, hj⟩ _ (ht hn') hm')
  have he : y = x N := tendsto_nhds_unique hy (tendsto_const_nhds.congr' hs.symm)
  apply ho
  rw [he]
  exact (hv i).sub (ht hi.le)

end Plan

/-- A completely metrizable space remains strongly Choquet upon
refinement by an ideal admitting countable closed covers. -/
theorem strongly_choquet [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
    (h : Covered J) : StronglyChoquetSpace (IdealRefinement J) := by
  let := upgradeIsCompletelyMetrizable X
  obtain ⟨L⟩ := plan_exists h
  exact L.wins

end TopologyByExample.DeletionChoquet
