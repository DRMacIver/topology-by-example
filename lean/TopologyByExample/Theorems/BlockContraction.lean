/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBlocks
public import Mathlib.Topology.Homotopy.Contractible
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Tactic.Positivity

/-!
# Contracting compact sets of labelled blocks

The levels of points in a compact set are bounded by some `M`. Truncate
each word to level `M + 2`, then switch blocks one at a time, using the
spare slot `M + 1` to keep each block occupied. The moving block affects
at most two adjacent pairs, within the allowance at the new level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.CompactBlocks

variable {G : Type*} {K : Set (Total G)}

private theorem bounded (hk : IsCompact K) :
    ∃ M : ℕ, ∀ x : K, ∃ m ≤ M, Valid x.val.val m := by
  let U (n : ℕ) : Set (Total G) := ⋃ i, ⋃ g, slice n i g
  have hu (n) : IsOpen (U n) := isOpen_iUnion fun i ↦ isOpen_iUnion (open_slice n i)
  have he (n) (x : Total G) : x ∈ U n ↔ ∃ m ≤ n, Valid x.val m := by
    constructor
    · intro h
      obtain ⟨i, g, hi⟩ := mem_iUnion₂.mp h
      obtain ⟨m, hm⟩ := x.property
      refine ⟨m, le_of_not_gt fun hlt ↦ ?_, hm⟩
      exact Option.some_ne_none g (hi.symm.trans (hm.before n hlt i))
    · rintro ⟨m, hmn, hm⟩
      obtain ⟨i, g, hi⟩ := hm.after n hmn
      exact mem_iUnion₂.mpr ⟨i, g, hi⟩
  have mon : Monotone U := by
    intro a b hab x hx
    obtain ⟨m, hma, hm⟩ := (he _ _).mp hx
    exact (he _ _).mpr ⟨m, hma.trans hab, hm⟩
  have cover : K ⊆ ⋃ n, U n := by
    intro x _
    obtain ⟨m, hm⟩ := x.property
    exact mem_iUnion.mpr ⟨m, (he _ _).mpr ⟨m, le_rfl, hm⟩⟩
  obtain ⟨M, hM⟩ := hk.elim_directed_cover U hu cover mon.directed_le
  exact ⟨M, fun x ↦ (he M x).mp (hM x.property)⟩

private def tick (k : ℕ) : ℝ := 1 / ((k : ℝ) + 1)

private theorem tick_pos (k : ℕ) : 0 < tick k := by unfold tick; positivity

private theorem tick_anti : StrictAnti tick :=
  fun _ _ h ↦ one_div_lt_one_div_of_lt (by positivity) (add_lt_add_left (Nat.cast_lt.mpr h) _)

private theorem tick_le_one (k : ℕ) : tick k ≤ 1 := by
  simpa [tick] using tick_anti.antitone (Nat.zero_le k)

private theorem exists_break {t : ℝ} (ht : 0 < t) :
    ∃ j : ℕ, (∀ n < j, t < tick (4 * n)) ∧ ∀ n ≥ j, tick (4 * n) ≤ t := by
  have h : ∃ j : ℕ, tick (4 * j) ≤ t := by
    obtain ⟨j, hj⟩ := exists_nat_gt (1 / t)
    refine ⟨j, le_of_lt ((div_lt_comm₀ (by positivity) ht).mpr ?_)⟩
    exact (hj.trans_le (Nat.cast_le.mpr (show j ≤ 4 * j by omega))).trans
      (lt_add_of_pos_right _ zero_lt_one)
  exact ⟨Nat.find h, fun _ hn ↦ lt_of_not_ge (Nat.find_min h hn),
    fun _ hn ↦ (tick_anti.antitone (Nat.mul_le_mul_left 4 hn)).trans (Nat.find_spec h)⟩

variable [One G]

private def move (M : ℕ) (t : ℝ) (x : Word G) (n i : ℕ) : Option G :=
  if M + 2 ≤ n then
    if i = M + 1 then
      if tick (4 * n + 3) < t ∧ t < tick (4 * n) then some 1 else none
    else if t < tick (4 * n + 2) then single 1 i
    else if tick (4 * n + 1) < t then x n i else none
  else none

variable {M n m : ℕ} {t : ℝ} {x : Word G}

private theorem target (x : Word G) (hn : M + 2 ≤ n) (ht : t ≤ tick (4 * (n + 1))) :
    move M t x n = single 1 := by
  have ha := ht.trans_lt (tick_anti (show 4 * n + 2 < 4 * (n + 1) by omega))
  have hb := ht.trans_lt (tick_anti (show 4 * n + 3 < 4 * (n + 1) by omega))
  funext i
  by_cases hi : i = M + 1
  · simp [move, hn, hi, not_lt.mpr hb.le, single]
  · simp [move, hn, hi, ha]

private theorem original (hx : Valid x m) (hm : m ≤ M) (hn : M + 2 ≤ n)
    (ht : tick (4 * n) ≤ t) : move M t x n = x n := by
  have ha := (tick_anti (show 4 * n < 4 * n + 2 by omega)).trans_le ht
  have hb := (tick_anti (show 4 * n < 4 * n + 1 by omega)).trans_le ht
  funext i
  by_cases hi : i = M + 1
  · simp [move, hn, hi, not_lt.mpr ht, hx.bound n (M + 1) (by omega)]
  · simp [move, hn, hi, not_lt.mpr ha.le, hb]

private theorem occupied (hx : Valid x m) (hm : m ≤ M) (hn : M + 2 ≤ n) (t : ℝ) :
    ∃ i g, move M t x n i = some g := by
  by_cases ha : t < tick (4 * n + 2)
  · exact ⟨0, 1, by simp [move, hn, ha, single]⟩
  by_cases hb : tick (4 * n + 1) < t
  · obtain ⟨i, g, hi⟩ := hx.after n (by omega)
    have hi' : i ≠ M + 1 := fun he ↦ Option.some_ne_none g
      (hi.symm.trans (hx.bound n i (by omega)))
    exact ⟨i, g, by simp [move, hn, hi', ha, hb, hi]⟩
  have hc := (tick_anti (show 4 * n + 2 < 4 * n + 3 by omega)).trans_le (le_of_not_gt ha)
  have hd := (le_of_not_gt hb).trans_lt (tick_anti (show 4 * n < 4 * n + 1 by omega))
  exact ⟨M + 1, 1, by simp [move, hn, hc, hd]⟩

private theorem bad_subset (hx : Valid x m) (hm : m ≤ M) (t : ℝ) :
    ∃ j : ℕ, bad (move M t x) (M + 2) ⊆ insert (j - 1) (insert (j - 2) (bad x m)) := by
  by_cases ht : 0 < t
  · obtain ⟨j, hj, hk⟩ := exists_break ht
    refine ⟨j, ?_⟩
    rintro n ⟨hn, he⟩
    by_cases h : j ≤ n
    · refine Or.inr (Or.inr ⟨by omega, fun hgood ↦ he ?_⟩)
      unfold Good
      rw [original hx hm hn (hk n h), original hx hm (Nat.le_succ_of_le hn)
        (hk (n + 1) (by omega))]
      exact hgood
    by_cases h' : n + 2 < j
    · exact (he ⟨1, target x hn (hj (n + 1) (by omega)).le,
        target x (Nat.le_succ_of_le hn) (hj (n + 2) h').le⟩).elim
    simp only [mem_insert_iff]
    omega
  · have h (k) := (le_of_not_gt ht).trans (tick_pos k).le
    refine ⟨0, ?_⟩
    rintro n ⟨hn, he⟩
    exact (he ⟨1, target x hn (h _), target x (Nat.le_succ_of_le hn) (h _)⟩).elim

private theorem valid_move (hx : Valid x m) (hm : m ≤ M) (t : ℝ) :
    Valid (move M t x) (M + 2) := by
  obtain ⟨j, hsub⟩ := bad_subset hx hm t
  have hf := (hx.finite.insert (j - 2)).insert (j - 1)
  refine ⟨fun n hn i ↦ by simp [move, not_le.mpr hn],
    fun _ hn ↦ occupied hx hm hn t, ?_, hf.subset hsub, ?_⟩
  · intro n i hi
    simp [move, show i ≠ M + 1 by omega, single, show i ≠ 0 by omega, hx.bound n i (by omega)]
  · exact (ncard_le_ncard hsub hf).trans ((ncard_insert_le _ _).trans
      (Nat.add_le_add_right ((ncard_insert_le _ _).trans
        (Nat.add_le_add_right (hx.card.trans hm) 1)) 1))

variable (hM : ∀ x : K, ∃ m ≤ M, Valid x.val.val m)

private def sweep (z : I × K) : Total G :=
  ⟨move M z.1.val z.2.val.val, M + 2, by
    obtain ⟨_, hm, hx⟩ := hM z.2
    exact valid_move hx hm _⟩

private theorem continuous_sweep : Continuous (sweep hM) := by
  apply (continuous_generateFrom_iff (b := {s | ∃ n i g, s = slice n i g})).mpr
  rintro _ ⟨n, i, g, rfl⟩
  change IsOpen {z : I × K | move M z.1.val z.2.val.val n i = some g}
  have ht : Continuous (fun z : I × K ↦ z.1.val) := continuous_subtypeVal.comp continuous_fst
  have hc (a : Option G) : IsOpen {_z : I × K | a = some g} := by
    by_cases h : a = some g <;> simp [h]
  by_cases hn : M + 2 ≤ n
  · by_cases hi : i = M + 1
    · have ho := (isOpen_lt (continuous_const (y := tick (4 * n + 3))) ht).inter
        (isOpen_lt ht (continuous_const (y := tick (4 * n))))
      convert ho.inter (hc (some 1)) using 1
      ext z
      simp [move, hn, hi, ite_eq_iff]
    · have ha := isOpen_lt ht (continuous_const (y := tick (4 * n + 2)))
      have hb := isOpen_lt (continuous_const (y := tick (4 * n + 1))) ht
      have ho := (open_slice n i g).preimage (continuous_subtypeVal.comp
        (continuous_snd : Continuous (Prod.snd : I × K → K)))
      convert (ha.inter (hc (single 1 i))).union (hb.inter ho) using 1
      ext z
      by_cases h : z.1.val < tick (4 * n + 2)
      · have h' := h.trans (tick_anti (show 4 * n + 1 < 4 * n + 2 by omega))
        simp [move, hn, hi, h, not_lt.mpr h'.le]
      · simp [move, hn, hi, h, slice, ite_eq_iff, le_of_not_gt h]
  · simp [move, hn]

private theorem sweep_zero (x : K) : sweep hM (0, x) = point (M + 2) 1 := by
  apply Subtype.ext
  funext n
  rw [point_val]
  by_cases hn : M + 2 ≤ n
  · rw [ite_eq_left hn]
    exact target x.val.val hn (tick_pos _).le
  · funext i
    simp [sweep, move, hn]

private theorem sweep_one (x : K) : x.val ⤳ sweep hM (1, x) := by
  obtain ⟨m, hm, hx⟩ := hM x
  refine specializes_iff.mpr fun n i g hg ↦ ?_
  change move M 1 x.val.val n i = some g at hg
  by_cases hn : M + 2 ≤ n
  · rwa [original hx hm hn (tick_le_one _)] at hg
  · simp [move, hn] at hg

/-- Each compact set contracts inside the total space, with no finiteness
assumption on the alphabet. -/
public theorem nullhomotopic (hk : IsCompact K) :
    (ContinuousMap.subtypeVal K).Nullhomotopic := by
  obtain ⟨M, hM⟩ := bounded hk
  let f : C(K, Total G) := ⟨fun x ↦ sweep hM (1, x),
    (continuous_sweep hM).comp (continuous_const.prodMk continuous_id)⟩
  have h₁ : (ContinuousMap.subtypeVal K).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes (sweep_one hM)
  have h₂ : (ContinuousMap.const K (point (M + 2) (1 : G))).Homotopic f := by
    exact ⟨⟨⟨sweep hM, continuous_sweep hM⟩, sweep_zero hM, fun _ ↦ rfl⟩⟩
  exact ⟨_, h₁.trans h₂.symm⟩

end TopologyByExample.CompactBlocks
