/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Closeds
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

/-!
# A Whitney size on the hyperspace of a compact metric space

We sum the oscillations of distances from the points of a fixed dense sequence.
A point outside a compact set has a neighborhood in which these distances separate the set
from every compact superset containing the point.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

variable {X : Type*} [MetricSpace X]

private theorem dist_le_radius (z : X) (K : NonemptyCompacts X) {x : X} (hx : x ∈ K) :
    dist x z ≤ dist K {z} := by
  change dist x z ≤ hausdorffDist (K : Set X) {z}
  rw [← infDist_singleton]
  exact infDist_le_hausdorffDist_of_mem hx (edist_ne_top K ({z} : NonemptyCompacts X))

private theorem radius_le (z : X) (K : NonemptyCompacts X) {r : ℝ}
    (hr : 0 ≤ r) (h : ∀ x ∈ K, dist x z ≤ r) : dist K {z} ≤ r := by
  change hausdorffDist (K : Set X) {z} ≤ r
  apply hausdorffDist_le_of_mem_dist hr
  · exact fun x hx ↦ ⟨z, rfl, h x hx⟩
  · rintro y (rfl : y = z)
    obtain ⟨x, hx⟩ := K.nonempty
    exact ⟨x, hx, (dist_comm _ _).trans_le (h x hx)⟩

private noncomputable def osc (z : X) (K : NonemptyCompacts X) : ℝ :=
  dist K {z} - infDist z K

private theorem osc_continuous (z : X) : Continuous (osc z) :=
  (continuous_id.dist continuous_const).sub (NonemptyCompacts.lipschitz_infDist_const z).continuous

private theorem osc_nonneg (z : X) (K : NonemptyCompacts X) : 0 ≤ osc z K := by
  obtain ⟨x, hx⟩ := K.nonempty
  exact sub_nonneg.mpr ((infDist_le_dist_of_mem hx).trans <|
    (dist_comm z x).trans_le (dist_le_radius z K hx))

private theorem radius_mono (z : X) {K L : NonemptyCompacts X} (h : K ≤ L) :
    dist K {z} ≤ dist L {z} :=
  radius_le _ _ dist_nonneg fun _ hx ↦ dist_le_radius z L (h hx)

private theorem osc_mono (z : X) : Monotone (osc z) := fun K _ h ↦
  sub_le_sub (radius_mono z h) (infDist_le_infDist_of_subset h K.nonempty)

private theorem osc_singleton (z x : X) : osc z {x} = 0 := by
  change hausdorffDist {x} {z} - infDist z {x} = 0
  simp [dist_comm]

private theorem osc_le_diam [CompactSpace X] (z : X) (K : NonemptyCompacts X) :
    osc z K ≤ diam (univ : Set X) := by
  apply (sub_le_self _ infDist_nonneg).trans
  exact radius_le _ _ diam_nonneg fun x _ ↦
    dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ x) (mem_univ z)

private theorem exists_osc_lt [SeparableSpace X] [Nonempty X] {K L : NonemptyCompacts X}
    (h : K < L) : ∃ n, osc (denseSeq X n) K < osc (denseSeq X n) L := by
  obtain ⟨y, hyL, hyK⟩ := Set.not_subset.mp (show ¬ (L : Set X) ⊆ K from h.not_ge)
  have hpos := (K.isCompact.isClosed.notMem_iff_infDist_pos K.nonempty).mp hyK
  obtain ⟨n, hn⟩ := Metric.denseRange_iff.mp (denseRange_denseSeq X) y
    (infDist y K / 2) (half_pos hpos)
  have hnear : infDist (denseSeq X n) L ≤ dist y (denseSeq X n) :=
    (infDist_le_dist_of_mem hyL).trans_eq (dist_comm _ _)
  have hfar := infDist_le_infDist_add_dist (x := y) (y := denseSeq X n) (s := (K : Set X))
  refine ⟨n, ?_⟩
  dsimp only [osc]
  linarith [radius_mono (denseSeq X n) h.le]

/-- Every nonempty compact metric space admits a continuous Whitney size on its nonempty
compact subsets, vanishing on singletons and increasing strictly under proper inclusion. -/
theorem exists_whitney_size (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X] :
    ∃ w : NonemptyCompacts X → ℝ, Continuous w ∧ (∀ x : X, w {x} = 0) ∧
      (∀ K, 0 ≤ w K) ∧ StrictMono w := by
  let f (n : ℕ) (K : NonemptyCompacts X) := ((1 : ℝ) / 2) ^ n * osc (denseSeq X n) K
  let u (n : ℕ) := ((1 : ℝ) / 2) ^ n * diam (univ : Set X)
  have hu : Summable u := summable_geometric_two.mul_right _
  have hf (n : ℕ) (K : NonemptyCompacts X) : 0 ≤ f n K :=
    mul_nonneg (by positivity) (osc_nonneg _ _)
  have hle (n : ℕ) (K : NonemptyCompacts X) : f n K ≤ u n :=
    mul_le_mul_of_nonneg_left (osc_le_diam _ _) (by positivity)
  have hs (K : NonemptyCompacts X) : Summable (fun n ↦ f n K) :=
    .of_nonneg_of_le (fun n ↦ hf n K) (fun n ↦ hle n K) hu
  refine ⟨fun K ↦ ∑' n, f n K, continuous_tsum (fun n ↦ ?_) hu ?_, ?_, ?_, ?_⟩
  · exact continuous_const.mul (osc_continuous _)
  · exact fun n K ↦ (Real.norm_of_nonneg (hf n K)).trans_le (hle n K)
  · intro x
    simp [f, osc_singleton]
  · exact fun K ↦ tsum_nonneg (fun n ↦ hf n K)
  · intro K L h
    obtain ⟨n, hn⟩ := exists_osc_lt h
    exact (hs K).tsum_lt_tsum (i := n)
      (fun k ↦ mul_le_mul_of_nonneg_left (osc_mono _ h.le) (by positivity))
      (mul_lt_mul_of_pos_left hn (by positivity)) (hs L)

end TopologyByExample.OpenProblems.Solutions.TbeOp0932
