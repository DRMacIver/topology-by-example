/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniversalCoanalytic.Encoding

/-!
# Reading the retained bits after padding

The positions carrying data have strictly increasing counts. At the position
chosen by a plan, the count is exactly the index of the bit being encoded.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.UniversalCoanalytic

open DescriptiveSetTheory MeasureTheory

private theorem count_mono (z : Tape) : Monotone (count z) :=
  monotone_nat_of_le_succ fun n ↦ by rw [count]; exact Nat.le_add_right _ _

private theorem count_lt {z : Tape} {i j : ℕ} (hi : (z i).1 = true) (h : i < j) :
    count z i < count z j := by
  refine lt_of_lt_of_le ?_ (count_mono z (show i + 1 ≤ j from h))
  simp [count, hi]

private theorem count_eq {z : Tape} {i j : ℕ} (h : i ≤ j)
    (hz : ∀ k, i ≤ k → k < j → (z k).1 = false) : count z j = count z i := by
  induction h with
  | refl => rfl
  | @step j hij ih =>
    rw [count, ih (fun k hk hl ↦ hz k hk (by omega)), hz j hij (by omega)]
    simp

private theorem decode_at {z : Tape} {i n : ℕ} {b : Bool} (hi : z i = (true, b))
    (hc : count z i = n) : decode z n = b := by
  cases b with
  | true => exact (mem_iff_boolIndicator _ _).mp ⟨i, hi, hc⟩
  | false =>
    apply (notMem_iff_boolIndicator _ _).mp
    rintro ⟨j, hj, he⟩
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact (count_lt (congrArg Prod.fst hi) hij).ne (hc.trans he.symm)
    · exact Bool.false_ne_true (congrArg Prod.snd (hi.symm.trans hj))
    · exact (count_lt (congrArg Prod.fst hj) hji).ne (he.trans hc.symm)

variable (P : Plan) (x : Cantor)

theorem encode_before (n i : ℕ) (hi : i < P.next (stage P x n)) :
    encode P x i = mute (stage P x n) (x n) i := by
  rw [encode_agrees P x (n := n + 1) (Nat.lt_succ_of_lt hi)]
  exact ite_eq_left hi

theorem encode_data (n : ℕ) : encode P x (P.next (stage P x n)) = (true, x n) := by
  rw [encode_agrees P x (n := n + 1) (Nat.lt_succ_self _)]
  exact ite_eq_right (lt_irrefl _)

theorem count_data (n : ℕ) : count (encode P x) (P.next (stage P x n)) = n := by
  have h (m : ℕ) : count (encode P x) (P.next (stage P x m)) =
      count (encode P x) (stage P x m).len := by
    refine count_eq (P.le _) fun k hk hl ↦ ?_
    rw [encode_before P x m k hl, mute, ite_eq_right (not_lt.mpr hk)]
  rw [h]
  induction n with
  | zero => rfl
  | succ n ih =>
    change count (encode P x) (P.next (stage P x n) + 1) = n + 1
    rw [count, h, ih, encode_data]
    rfl

/-- The data sequence is recovered exactly. -/
theorem decode_encode : decode (encode P x) = x :=
  funext fun n ↦ decode_at (encode_data P x n) (count_data P x n)

theorem encode_not_silent (b : Bool) : encode P x ∉ silent b := by
  intro h
  obtain ⟨n, hn⟩ := eventually_atTop.mp h
  have he := hn _ ((stage_len P x n).trans (P.le _))
  rw [encode_data] at he
  exact Bool.false_ne_true (congrArg Prod.fst he.symm)

theorem encode_padded (W : Set Cantor) : encode P x ∈ padded W ↔ x ∈ W := by
  simp only [padded, mem_inter_iff, mem_compl_iff, mem_union, mem_preimage,
    encode_not_silent, not_false_eq_true, true_and, false_or, decode_encode]

end TopologyByExample.UniversalCoanalytic
