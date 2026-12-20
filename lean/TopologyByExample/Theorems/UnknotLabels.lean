/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotJoin
import Mathlib.Tactic.Linarith

/-!
# A dense set of endpoints with distinguishable segments

Choose positive points with prescribed tails. On every segment from a deleted
cube to such a point, the tail determines the affine parameter. Off the initial
point it also determines the endpoint. Hence two segments from distinct roots
can meet only at a common terminal point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.VanMillCubes

open TopologyByExample.Unknot

private theorem gauge_le (n) : gauge n ≤ 1 := by
  unfold gauge
  apply one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 1) (by simp)
    |>.trans_eq (one_div_one)

private theorem gauge_injective : Injective gauge := by
  intro n m h
  unfold gauge at h
  simpa only [one_div, inv_inj, add_left_inj, Nat.cast_inj] using h

private def densePoint (n : ℕ) : Cube :=
  let : Nonempty positive := dense_positive.nonempty.to_subtype
  (denseSeq positive n).val

private theorem densePoint_positive (n) : densePoint n ∈ positive :=
  let : Nonempty positive := dense_positive.nonempty.to_subtype
  (denseSeq positive n).property

private theorem denseRange_densePoint : DenseRange densePoint := by
  let : Nonempty positive := dense_positive.nonempty.to_subtype
  exact dense_positive.denseRange_subtypeVal.comp (denseRange_denseSeq _) continuous_subtypeVal

/-- The points of the dense sequence whose incidences will determine them. -/
def endpoint (n : ℕ) : Cube := fun i ↦
  if i < n then densePoint n.unpair.1 i
  else if i % 6 = 0 then 1 else ⟨gauge n, (gauge_pos n).le, gauge_le n⟩

theorem endpoint_positive (n) : endpoint n ∈ positive := by
  intro i
  unfold endpoint
  split
  · exact densePoint_positive _ _
  split
  · exact zero_lt_one
  exact gauge_pos _

theorem denseRange_endpoint : DenseRange endpoint := by
  intro x
  apply mem_closure_iff_nhds.mpr
  intro V hv
  obtain ⟨D, ε, hε, hd⟩ := exists_box hv
  obtain ⟨k, hk⟩ := D.exists_nat_subset_range
  have ho : IsOpen {y | Close D ε y x} := isOpen_close continuous_id continuous_const _ _
  obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff.mp (denseRange_densePoint x) _ ho (Close.refl D hε x)
  refine ⟨endpoint (Nat.pair n k), hd _ fun i hi ↦ ?_, mem_range_self _⟩
  have hl := (Finset.mem_range.mp (hk hi)).trans_le (Nat.right_le_pair n k)
  simpa only [endpoint, ite_eq_left hl, Nat.unpair_pair] using hy i hi

private theorem recover_t {n : ℕ} {i : Index} (t : I) {k : ℕ} (hi : i.2 ≤ k) (hn : n ≤ k) :
    (line (root i) (endpoint n) t (6 * k) : ℝ) = t := by
  have hz : root i (6 * k) = 0 := by
    rw [show 6 * k = 3 * (2 * k) by omega]
    exact zero_in_block (mem_block i) (by omega)
  simp [line, hz, endpoint, show ¬6 * k < n by omega]

private theorem recover_n {n : ℕ} {i : Index} (t : I) {k : ℕ} (hi : i.2 ≤ k) (hn : n ≤ k) :
    (line (root i) (endpoint n) t (6 * k + 3) : ℝ) = t * gauge n := by
  have hz : root i (6 * k + 3) = 0 := by
    rw [show 6 * k + 3 = 3 * (2 * k + 1) by omega]
    exact zero_in_block (mem_block i) (by omega)
  simp [line, hz, endpoint, show ¬6 * k + 3 < n by omega, Nat.add_mod]

private theorem recover {n m : ℕ} {i j : Index} {s t : I} (hs : s ≠ 0)
    (he : line (root i) (endpoint n) s = line (root j) (endpoint m) t) :
    s = t ∧ n = m := by
  let k := i.2 + j.2 + n + m
  have hi : i.2 ≤ k := by unfold k; omega
  have hj : j.2 ≤ k := by unfold k; omega
  have hn : n ≤ k := by unfold k; omega
  have hm : m ≤ k := by unfold k; omega
  have e₁ := congrArg Subtype.val (congrFun he (6 * k))
  rw [recover_t s hi hn, recover_t t hj hm] at e₁
  have e₂ := congrArg Subtype.val (congrFun he (6 * k + 3))
  rw [recover_n s hi hn, recover_n t hj hm, ← e₁] at e₂
  exact ⟨Subtype.ext e₁, gauge_injective (mul_left_cancel₀ (coe_ne_zero.mpr hs) e₂)⟩

/-- The incidence of an endpoint identifies its index. -/
theorem endpoint_mem_iff (n m : ℕ) (i : Index) :
    endpoint n ∈ range (line (root i) (endpoint m)) ↔ n = m := by
  constructor
  · rintro ⟨t, ht⟩
    exact (recover (i := i) (n := n) one_ne_zero ((line_one _ _).trans ht.symm)).2
  · rintro rfl
    exact ⟨1, line_one _ _⟩

/-- Two segments from distinct roots cannot meet in the remainder except
at a common prescribed endpoint. -/
theorem meet_endpoint {n m : ℕ} {i j : Index} (hij : i ≠ j) {x : Cube} (hx : x ∈ remainder)
    (hi : x ∈ range (line (root i) (endpoint n)))
    (hj : x ∈ range (line (root j) (endpoint m))) : x = endpoint n := by
  obtain ⟨s, hs⟩ := hi
  obtain ⟨t, ht⟩ := hj
  have hs' : s ≠ 0 := by
    rintro rfl
    rw [line_zero] at hs
    exact block_missing (mem_block i) (hs.symm ▸ hx)
  have he := hs.trans ht.symm
  obtain ⟨rfl, rfl⟩ := recover hs' he
  by_cases h : s = 1
  · rw [← hs, h, line_one]
  exfalso
  apply hij
  apply root_injective
  funext l
  have he' := congrArg Subtype.val (congrFun he l)
  simp only [line, add_left_inj] at he'
  exact Subtype.ext (mul_left_cancel₀ (sub_ne_zero.mpr (coe_ne_one.mpr h).symm) he')

end TopologyByExample.VanMillCubes
