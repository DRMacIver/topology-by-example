/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactAction.StairLimit
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Tactic.Linarith

/-!
# A singular staircase for a separable metric range

Given v with separable metric range, choose a continuous real function
f separating 0 and 1. Every map constant on the fibers of f whose
distances are dominated by the corresponding distances for v must
identify 0 and 1. Each refinement reduces the available distance by
a factor of two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Banach.Staircase

variable {B D : Type*} [MetricSpace B] [MetricSpace D] {v : ℝ → B}
  (h : IsSeparable (range v)) {g : ℝ → D}

private theorem dist_bound (hg : ∀ s t, dist (g s) (g t) ≤ dist (v s) (v t))
    (n : ℕ) (I : Cell v)
    (hf : ∀ s ∈ Icc I.a I.b, ∀ t ∈ Icc I.a I.b, value h I s = value h I t → g s = g t) :
    dist (g I.a) (g I.b) ≤ I.bound * (1 / 2 : ℝ) ^ n := by
  induction n generalizing I with
  | zero => simpa using (hg I.a I.b).trans I.close
  | succ n ih =>
    let L := I.left h
    let R := I.right h
    obtain ⟨ha, hm, hb, hl, hr⟩ := I.split_spec h
    have ha' : I.a < L.a := ha
    have hm' : L.b < R.a := hm
    have hb' : R.b < I.b := hb
    have hL : Icc L.a L.b ⊆ Icc I.a I.b :=
      Icc_subset_Icc ha'.le (hm'.trans (R.lt.trans hb')).le
    have hR : Icc R.a R.b ⊆ Icc I.a I.b :=
      Icc_subset_Icc (ha'.trans (L.lt.trans hm')).le hb'.le
    have vl (t : ℝ) (ht : t ≤ L.b) : value h I t = value h L t / 2 := by
      rw [value_eq, value_zero h (I.right h) (ht.trans hm'.le), add_zero]
    have vr (t : ℝ) (ht : R.a ≤ t) : value h I t = (1 + value h R t) / 2 := by
      rw [value_eq, value_one h (I.left h) (hm'.le.trans ht)]
    have gl := ih L fun s hs t ht he ↦ hf s (hL hs) t (hL ht) (by
      rw [vl _ hs.2, vl _ ht.2, he])
    have gr := ih R fun s hs t ht he ↦ hf s (hR hs) t (hR ht) (by
      rw [vr _ hs.1, vr _ ht.1, he])
    have ga : g I.a = g L.a := hf _ (left_mem_Icc.mpr I.lt.le) _
      (hL (left_mem_Icc.mpr L.lt.le)) (by
        rw [value_zero h I le_rfl, vl _ L.lt.le, value_zero h L le_rfl, zero_div])
    have gb : g I.b = g R.b := hf _ (right_mem_Icc.mpr I.lt.le) _
      (hR (right_mem_Icc.mpr R.lt.le)) (by
        rw [value_one h I le_rfl, vr _ R.lt.le, value_one h R le_rfl]
        norm_num)
    have gm : g L.b = g R.a := hf _ (hL (right_mem_Icc.mpr L.lt.le)) _
      (hR (left_mem_Icc.mpr R.lt.le)) (by
        rw [vl _ le_rfl, vr _ le_rfl, value_one h L le_rfl, value_zero h R le_rfl, add_zero])
    rw [ga, gb, pow_succ]
    rw [gm, show L.bound = _ from hl] at gl
    rw [show R.bound = _ from hr] at gr
    exact (dist_triangle _ (g R.a) _).trans ((add_le_add gl gr).trans (by linarith))

/-- A continuous scalar staircase separating zero and one and precluding
simultaneous separation by a map controlled by v and constant on its fibers. -/
theorem exists_staircase (hv : IsSeparable (range v)) (D : Type*) [MetricSpace D] :
    ∃ f : C(ℝ, ℝ), f 0 = 0 ∧ f 1 = 1 ∧
      ∀ g : ℝ → D, (∀ s t, dist (g s) (g t) ≤ dist (v s) (v t)) →
        (∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, f s = f t → g s = g t) →
        g 0 = g 1 := by
  let I : Cell v := ⟨0, 1, zero_lt_one, dist (v 0) (v 1) + 1, by positivity, by linarith⟩
  refine ⟨⟨value hv I, continuous_value hv I⟩, value_zero hv I le_rfl, value_one hv I le_rfl,
    fun g hg hf ↦ dist_le_zero.mp ?_⟩
  have ht : Tendsto (fun n : ℕ ↦ I.bound * (1 / 2 : ℝ) ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one
      (by norm_num : (0 : ℝ) ≤ 1 / 2) one_half_lt_one).const_mul I.bound
  exact ge_of_tendsto ht (Eventually.of_forall fun n ↦ dist_bound hv hg n I hf)

end TopologyByExample.Banach.Staircase
