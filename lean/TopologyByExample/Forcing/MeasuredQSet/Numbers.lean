/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Numbers
public import TopologyByExample.Forcing.MeasuredQSet.Creature
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import TopologyByExample.Forcing.MeasuredQSet.Family
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Computability.Primrec.List
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The numbers of labels of the measured creatures

We use the numbers `Num.C j` of colours and `Num.P j = 2 ^ Num.k j` of points of the creatures
without a measure. The patterns whose share is controlled have at most `patt j` points, and there
are `labels j` labels. We show that the numbers `Num.C j` are large enough for the calculus of the
measured creatures, and that a power of the logarithm of the number of nodes, whose exponent tends
to infinity, is still smaller than `Num.k j`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open CreatureQSet

/-- The size of the patterns whose share is controlled. -/
def patt (j : ℕ) : ℕ := j * Num.C j + j + 1

/-- The number which controls the size of the alphabet. -/
def dens (j : ℕ) : ℕ := 2 ^ patt j * patt j ^ 2 * 2 ^ (j + 6)

/-- The number of labels at the place `j`. -/
def labels (j : ℕ) : ℕ := Num.k j * 2 ^ 16 ^ dens j

/-- The number of nodes of length `j + 1`, multiplied by a bound for the number of fixed points
and by `j + 1`. -/
def nodes (j : ℕ) : ℕ := (∏ i ∈ Finset.range (j + 1), labels i) * patt j * (j + 1)

/-- The number of labels is positive. -/
theorem labels_pos (j : ℕ) : 0 < labels j := Nat.mul_pos (Num.k_pos j) (Nat.two_pow_pos _)

/-- There are families in which all small patterns have nearly the expected share. -/
theorem exists_uniform_labels (j : ℕ) :
    ∃ r : ℕ → ℕ → Prop, Uniform (Num.P j) (labels j) (patt j) j r := by
  have h := exists_uniform (j := j) (M := patt j) (D := dens j) (Num.k_pos j)
    (Nat.succ_pos _ : 0 < patt j) (le_of_eq (by rw [dens]))
  rwa [← Num.P, ← labels] at h

/-- The fixed points of a creature and `j + 1` further points form a controlled pattern. -/
theorem mul_C_le_patt (j : ℕ) : j * Num.C j ≤ patt j := by unfold patt; omega

private theorem patt_le_aux (j c : ℕ) (hC : j + 2 ≤ c) : j * c + j + 1 ≤ c + c ^ j + 2 := by
  rcases j with _ | _ | j
  · omega
  · simp only [zero_add, one_mul, pow_one]
    omega
  · have h1 : c ^ 2 ≤ c ^ (j + 1 + 1) := Nat.pow_le_pow_right (by omega) (by omega)
    nlinarith

private theorem patt_le (j : ℕ) : patt j ≤ Num.C j + Num.m j + 2 :=
  patt_le_aux j _ (Num.add_two_le_C j)

private theorem lt_two_pow_sub (n : ℕ) (hn : 16 ≤ n) : (n + 4) * n ≤ 2 ^ (n - 2) := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    rw [show n + 1 - 2 = n - 2 + 1 by omega, pow_succ]
    nlinarith

/-- **The size of the tree.** The logarithm of the number of nodes, multiplied by further factors,
has a power with the exponent `j + 2` which is at most `Num.k j / 4`. -/
private theorem main_step (j : ℕ) (h : ∏ i ∈ Finset.range j, labels i ≤ Num.C j) :
    ∃ L, 2 ≤ L ∧ (j + 1) * nodes j ≤ 2 ^ L ∧ L ^ (j + 2) ≤ Num.k j / 4 := by
  have hC := Num.add_two_le_C j
  have hm := Num.one_le_m j
  have hM := patt_le j
  obtain ⟨B, hB⟩ : ∃ B, 8 * (Num.C j + Num.m j) + 16 = B := ⟨_, rfl⟩
  have hk : Num.k j = 2 ^ 2 ^ B := by rw [← hB, Num.k_eq]; rfl
  have hk4 : Num.k j / 4 = 2 ^ (2 ^ B - 2) := by
    have : B < 2 ^ B := Nat.lt_two_pow_self
    rw [hk, show 2 ^ B = 2 ^ B - 2 + 2 by omega, pow_add]
    simp
  obtain ⟨A, hA⟩ : ∃ A, 4 * dens j = A := ⟨_, rfl⟩
  have hAB : A * (j + 2) ≤ 2 ^ (B - 2) := by
    have h1 : patt j ^ 2 ≤ 2 ^ (2 * patt j) := by
      rw [mul_comm, pow_mul]
      exact Nat.pow_le_pow_left Nat.lt_two_pow_self.le 2
    calc A * (j + 2) = 4 * (2 ^ patt j * patt j ^ 2 * 2 ^ (j + 6)) * (j + 2) := by rw [← hA]; rfl
      _ ≤ 2 ^ 2 * (2 ^ patt j * 2 ^ (2 * patt j) * 2 ^ (j + 6)) * 2 ^ (j + 2) := by
          gcongr
          · norm_num
          · exact Nat.lt_two_pow_self.le
      _ = 2 ^ (2 + (patt j + 2 * patt j + (j + 6)) + (j + 2)) := by
          simp only [pow_add]
      _ ≤ _ := Nat.pow_le_pow_right two_pos (by omega)
  have hBB := lt_two_pow_sub B (by omega)
  refine ⟨2 ^ (B + 2 + A), ?_, ?_, ?_⟩
  · exact Nat.le_self_pow (by omega) 2
  · obtain ⟨L, hL⟩ : ∃ L, Num.C j + (2 ^ B + 2 ^ A) + patt j + (j + 1) + (j + 1) = L := ⟨_, rfl⟩
    have h1 : ∏ i ∈ Finset.range (j + 1), labels i ≤ 2 ^ (Num.C j + (2 ^ B + 2 ^ A)) := by
      rw [Finset.prod_range_succ, pow_add 2 (Num.C j)]
      refine Nat.mul_le_mul (h.trans Nat.lt_two_pow_self.le) (le_of_eq ?_)
      rw [labels, hk, pow_add, ← hA, pow_mul 2 4]
      norm_num
    have h3 : j + 1 ≤ 2 ^ (j + 1) := Nat.lt_two_pow_self.le
    have hL2 : L ≤ 2 ^ (B + 2 + A) := by
      have hB1 : B < 2 ^ B := Nat.lt_two_pow_self
      have hA1 : 1 ≤ 2 ^ A := Nat.one_le_two_pow
      have : 2 ^ (B + 2 + A) = 4 * (2 ^ B * 2 ^ A) := by rw [pow_add, pow_add]; ring
      have : 2 ^ B * 1 ≤ 2 ^ B * 2 ^ A := Nat.mul_le_mul_left _ hA1
      have : 1 * 2 ^ A ≤ 2 ^ B * 2 ^ A := Nat.mul_le_mul_right _ Nat.one_le_two_pow
      omega
    refine le_trans ?_ (Nat.pow_le_pow_right two_pos hL2)
    calc (j + 1) * nodes j =
          (∏ i ∈ Finset.range (j + 1), labels i) * patt j * (j + 1) * (j + 1) := mul_comm _ _
      _ ≤ _ := by
          rw [← hL, pow_add 2 _ (j + 1), pow_add 2 _ (j + 1), pow_add 2 _ (patt j)]
          have := (Nat.lt_two_pow_self (n := patt j)).le
          gcongr
  · rw [hk4, ← pow_mul]
    refine Nat.pow_le_pow_right two_pos ?_
    have h1 : (B + 2) * (j + 2) ≤ 2 ^ (B - 2) :=
      (Nat.mul_le_mul (by omega : B + 2 ≤ B + 4) (by omega : j + 2 ≤ B)).trans hBB
    have h2 : 2 ^ B = 4 * 2 ^ (B - 2) := by
      obtain ⟨b, rfl⟩ : ∃ b, B = b + 2 := ⟨B - 2, by omega⟩
      rw [pow_add, Nat.add_sub_cancel]
      ring
    have h3 : 16 ≤ 2 ^ (B - 2) := (by norm_num : 16 = 2 ^ 4).trans_le
      (Nat.pow_le_pow_right two_pos (by omega))
    rw [add_mul]
    omega

/-- The product is at most the number of nodes times further factors. -/
theorem prod_le_nodes (j : ℕ) : ∏ i ∈ Finset.range (j + 1), labels i ≤ nodes j := by
  rw [nodes, mul_assoc]
  exact Nat.le_mul_of_pos_right _ (Nat.mul_pos (Nat.succ_pos _) (Nat.succ_pos _))

/-- The bound is positive. -/
theorem one_le_nodes (j : ℕ) : 1 ≤ nodes j :=
  (Finset.prod_pos fun i _ ↦ labels_pos i).trans_le (prod_le_nodes j)

/-- The number of nodes at the previous level is at most the number of colours. -/
theorem prod_labels_le_C (j : ℕ) : ∏ i ∈ Finset.range j, labels i ≤ Num.C j := by
  induction j with
  | zero => simpa using (by have := Num.add_two_le_C 0; omega : 1 ≤ Num.C 0)
  | succ j ih =>
    obtain ⟨L, hL, h1, h2⟩ := main_step j ih
    calc _ ≤ nodes j := prod_le_nodes j
      _ ≤ (j + 1) * nodes j := Nat.le_mul_of_pos_left _ (Nat.succ_pos _)
      _ ≤ 2 ^ L := h1
      _ ≤ 2 ^ Num.k j := Nat.pow_le_pow_right two_pos
          ((Nat.le_self_pow (by omega) L).trans (h2.trans (Nat.div_le_self _ _)))
      _ ≤ _ := Num.two_pow_prev_le (j + 1)

/-- **The logarithm of the number of nodes is smaller than all roots of `Num.k`.** -/
theorem exists_log_nodes (j : ℕ) :
    ∃ L, 2 ≤ L ∧ (j + 1) * nodes j ≤ 2 ^ L ∧ L ^ (j + 2) ≤ Num.k j / 4 :=
  main_step j (prod_labels_le_C j)

/-- Powers of the number of nodes are much smaller than the number of points. -/
theorem pow_nodes_le (j : ℕ) : ((j + 1) * nodes j) ^ (j + 2) ≤ Num.s' j := by
  obtain ⟨L, hL, h1, h2⟩ := exists_log_nodes j
  refine (Nat.pow_le_pow_left h1 _).trans ?_
  rw [← pow_mul]
  refine Nat.pow_le_pow_right two_pos (le_trans ?_ h2)
  have : ∀ n, L * (n + 2) ≤ L ^ (n + 2) := fun n ↦ by
    induction n with
    | zero => rw [zero_add, sq]; exact Nat.mul_le_mul_left L hL
    | succ n ih =>
      rw [pow_succ]
      have := Nat.mul_le_mul ih hL
      nlinarith
  exact this j

/-- The numbers of colours are large enough for the calculus of measured creatures. -/
theorem fit_C {j : ℕ} (hj : 1 ≤ j) : Fit j (Num.C j) := by
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
  obtain ⟨L, hL⟩ : ∃ L, tower i (2 ^ Num.prev (i + 1) + (i + 1) + 2) = L := ⟨_, rfl⟩
  have hC : Num.C (i + 1) = 2 ^ L := by rw [← hL]; rfl
  have hk : 8 * i + 40 ≤ Num.prev (i + 1) := by
    have h1 := Num.add_two_le_C i
    have h2 := Num.one_le_m i
    change _ ≤ Num.k i
    rw [Num.k_eq]
    refine le_trans (by omega) (Nat.lt_two_pow_self (n := 8 * (Num.C i + Num.m i) + 16)).le
      |>.trans (Nat.lt_two_pow_self).le
  have hL1 : 2 ^ (8 * i + 40) ≤ L := by
    refine le_trans ((Nat.pow_le_pow_right two_pos hk).trans ?_) (hL ▸ le_tower i _)
    omega
  -- the number `L` is much larger than the place
  have hi : i + 1 ≤ 2 ^ i := Nat.lt_two_pow_self
  have h40 : (2 : ℕ) ^ (8 * i + 40) = (2 ^ i) ^ 8 * 2 ^ 40 := by rw [pow_add, mul_comm 8, pow_mul]
  have hLL : L * L ≤ 2 ^ L := by
    have : ∀ n, 4 ≤ n → n * n ≤ 2 ^ n := fun n hn ↦ by
      induction n, hn using Nat.le_induction with
      | base => norm_num
      | succ n hn ih => rw [pow_succ]; nlinarith
    refine this L (le_trans ?_ hL1)
    rw [h40]
    have : 1 ≤ (2 ^ i) ^ 8 := Nat.one_le_pow _ _ (Nat.two_pow_pos _)
    omega
  have hx : 1 ≤ 2 ^ i := Nat.one_le_two_pow
  have key : 64 * (2 ^ i) ^ 3 ≤ L := by
    refine le_trans ?_ hL1
    rw [h40]
    have := Nat.pow_le_pow_right hx (show 3 ≤ 8 by norm_num)
    omega
  have hL64 : 64 ≤ L := by
    have := Nat.one_le_pow 3 _ hx
    omega
  refine ⟨?_, L, hC, ?_⟩
  · rw [hC]
    nlinarith
  · rw [hC]
    refine le_trans ?_ hLL
    have h4 : 2 ^ (i + 1 + 3) = 16 * 2 ^ i := by rw [pow_add, pow_add]; ring
    rw [h4]
    generalize 2 ^ i = x at *
    have h5 : (i + 1) * (16 * x * (2 * (i + 1) * L)) ≤ 32 * x ^ 3 * L := by
      calc _ = 32 * x * ((i + 1) * (i + 1)) * L := by ring
        _ ≤ 32 * x * (x * x) * L := by gcongr
        _ = _ := by ring
    have h6 : 2 * (i + 1) ≤ 32 * x ^ 3 * L := by
      have h7 : x ≤ x ^ 3 := Nat.le_self_pow (by norm_num) x
      nlinarith [Nat.mul_le_mul_left (32 * x ^ 3) (show 1 ≤ L by omega)]
    calc _ ≤ 64 * x ^ 3 * L := by linarith
      _ ≤ L * L := Nat.mul_le_mul_right _ key

/-- A creature has fewer fixed points than points. -/
theorem mul_C_lt_P (j : ℕ) : j * Num.C j < Num.P j := by
  have h1 : patt j ≤ nodes j := by
    rw [nodes, mul_assoc, mul_left_comm]
    exact Nat.le_mul_of_pos_right _
      (Nat.mul_pos (Finset.prod_pos fun i _ ↦ labels_pos i) (Nat.succ_pos _))
  have h2 : nodes j ≤ Num.s' j := by
    refine le_trans ?_ (pow_nodes_le j)
    exact (Nat.le_mul_of_pos_left _ (Nat.succ_pos _)).trans (Nat.le_self_pow (by omega) _)
  have h3 : Num.s' j ≤ Num.P j := Num.s'_pow j ▸ Nat.le_self_pow (by omega) _
  have h4 : j * Num.C j < patt j := by unfold patt; omega
  omega

/-- The points avoided in the ground model may be chosen with a given behaviour at the previous
place: the slaloms are small even in comparison with the number of extensions of a number below
the previous number of points. -/
theorem two_pow_prev_mul_lt (j : ℕ) : 2 ^ Num.prev j * ((j + 1) * Num.s j) < Num.P j := by
  have hC := Num.add_two_le_C j
  have h1 : 2 ^ Num.prev j * (j + 1) ≤ Num.s' j := by
    calc _ ≤ 2 ^ Num.C j * 2 ^ Num.C j :=
          Nat.mul_le_mul ((Num.two_pow_prev_le j).trans Nat.lt_two_pow_self.le)
            ((by omega : j + 1 ≤ Num.C j).trans Nat.lt_two_pow_self.le)
      _ = 2 ^ (Num.C j + Num.C j) := (pow_add ..).symm
      _ ≤ _ := by
          refine Nat.pow_le_pow_right two_pos ((Nat.le_div_iff_mul_le (by norm_num)).mpr ?_)
          rw [Num.k_eq]
          refine le_trans (by omega)
            (Nat.lt_two_pow_self (n := 8 * (Num.C j + Num.m j) + 16)).le |>.trans
              Nat.lt_two_pow_self.le
  have h2 : 1 < Num.s' j := (Nat.lt_of_lt_of_le (by omega) (Num.mul_s_lt j) |> fun _ : 0 < _ ↦ by
    have := Num.lt_s' j
    by_contra h
    have h0 : Num.s' j = 1 := by omega
    have h3 := Num.mul_s_lt j
    rw [← Num.s'_mul, ← Num.s'_pow, h0] at h3
    omega)
  have hpos : 0 < Num.s' j * Num.s j := Nat.mul_pos (by omega) (Nat.two_pow_pos _)
  calc _ = 2 ^ Num.prev j * (j + 1) * Num.s j := (mul_assoc ..).symm
    _ ≤ Num.s' j * Num.s j := Nat.mul_le_mul_right _ h1
    _ < Num.s' j * (Num.s' j * Num.s j) := lt_mul_of_one_lt_left hpos h2
    _ = _ := by rw [← Num.s'_mul, ← Num.s'_pow]; ring

section Primrec

private theorem primrec_pow : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow

/-- The size of the controlled patterns is primitive recursive. -/
theorem primrec_patt : Nat.Primrec patt := Primrec.nat_iff.mp <|
  Primrec.succ.comp (Primrec.nat_add.comp (Primrec.nat_mul.comp .id Num.primrec_C') .id)

/-- The number of labels is primitive recursive. -/
theorem primrec_labels : Nat.Primrec labels := Primrec.nat_iff.mp <| by
  have hp := Primrec.nat_iff.mpr primrec_patt
  have h2 {f : ℕ → ℕ} (hf : Primrec f) (a : ℕ) : Primrec fun j ↦ a ^ f j :=
    primrec_pow.comp (.const a) hf
  refine Primrec.nat_mul.comp Num.primrec_k' (h2 (h2 ?_ 16) 2)
  exact Primrec.nat_mul.comp (Primrec.nat_mul.comp (h2 hp 2) (primrec_pow.comp hp (.const 2)))
    (h2 (Primrec.nat_add.comp .id (.const 6)) 2)

end Primrec

end TopologyByExample.Forcing.MeasuredQSet
