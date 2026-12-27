/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MobiusUpper
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin

/-!
# Counting changes of colour in the iterated function system

A colouring of the points of the iterated function system with three colours is given that does not
change under the action of the sequences of signs. For every finite sequence `σ` of charts the
number of changes between the colours `0` and `1` along the boundary of the cell of `σ` is, modulo
two, the sum of the corresponding numbers for the sixteen subcells.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Uniformity

namespace TopologyByExample.OpenProblems.Resolved.Mobius

/-- The indicator of a change between the colours `0` and `1`. -/
def ch (x y : Fin 3) : ZMod 2 := if (x = 0 ∧ y = 1) ∨ (x = 1 ∧ y = 0) then 1 else 0

/-- The indicator of the colour `1`. -/
def ind (x : Fin 3) : ZMod 2 := if x = 1 then 1 else 0

theorem ch_comm : ∀ x y, ch x y = ch y x := by decide

theorem ch_eq : ∀ x y, x ≠ 2 → y ≠ 2 → ch x y = ind y - ind x := by decide

theorem ch_zero : ∀ x y, (x ≠ 0 ∧ y ≠ 0) ∨ (x ≠ 1 ∧ y ≠ 1) → ch x y = 0 := by decide

theorem ch_cycle : ∀ c x y z w : Fin 3, x ≠ c → y ≠ c → z ≠ c → w ≠ c →
    ch x y + ch y z + ch z w + ch w x = 0 := by decide

/-- The number of changes of colour along a path that is divided in `N` steps. -/
noncomputable def count (f : ℝ → Fin 3) (N : ℕ) : ZMod 2 :=
  ∑ l ∈ Finset.range N, ch (f ((l : ℝ) / N)) (f (((l : ℝ) + 1) / N))

theorem step_mem {N l : ℕ} (h : l ∈ Finset.range N) : (0 : ℝ) ≤ l / N ∧ (l : ℝ) / N ≤ 1 ∧
    (0 : ℝ) ≤ ((l : ℝ) + 1) / N ∧ ((l : ℝ) + 1) / N ≤ 1 := by
  have h1 : l + 1 ≤ N := Finset.mem_range.1 h
  have h2 : (l : ℝ) + 1 ≤ N := by exact_mod_cast h1
  have h3 : (0 : ℝ) < N := by
    have : (0 : ℝ) ≤ l := by positivity
    linarith
  exact ⟨by positivity, (div_le_one h3).2 (by linarith), by positivity, (div_le_one h3).2 h2⟩

theorem count_congr {f f' : ℝ → Fin 3} (N : ℕ) (h : ∀ t, 0 ≤ t → t ≤ 1 → f t = f' t) :
    count f N = count f' N := by
  refine Finset.sum_congr rfl fun l hl ↦ ?_
  obtain ⟨h1, h2, h3, h4⟩ := step_mem hl
  rw [h _ h1 h2, h _ h3 h4]

theorem count_eq_zero {f : ℝ → Fin 3} (N : ℕ) {d : Fin 3} (hd : d ≠ 2)
    (h : ∀ t, 0 ≤ t → t ≤ 1 → f t ≠ d) : count f N = 0 := by
  refine Finset.sum_eq_zero fun l hl ↦ ?_
  obtain ⟨h1, h2, h3, h4⟩ := step_mem hl
  have h5 := h _ h1 h2
  have h6 := h _ h3 h4
  refine ch_zero _ _ ?_
  have h7 : ∀ d : Fin 3, d ≠ 2 → d = 0 ∨ d = 1 := by decide
  rcases h7 d hd with rfl | rfl
  · exact Or.inl ⟨h5, h6⟩
  · exact Or.inr ⟨h5, h6⟩

theorem count_eq_ind {f : ℝ → Fin 3} {N : ℕ} (hN : N ≠ 0) (h : ∀ t, 0 ≤ t → t ≤ 1 → f t ≠ 2) :
    count f N = ind (f 1) - ind (f 0) := by
  have h1 : count f N = ∑ l ∈ Finset.range N,
      (ind (f (((l + 1 : ℕ) : ℝ) / N)) - ind (f ((l : ℝ) / N))) := by
    refine Finset.sum_congr rfl fun l hl ↦ ?_
    obtain ⟨h1, h2, h3, h4⟩ := step_mem hl
    rw [ch_eq _ _ (h _ h1 h2) (h _ h3 h4)]
    push_cast
    rfl
  rw [h1, Finset.sum_range_sub (fun l : ℕ ↦ ind (f ((l : ℝ) / N)))]
  have h2 : (N : ℝ) ≠ 0 := by exact_mod_cast hN
  rw [div_self h2]
  simp

theorem count_reverse (f : ℝ → Fin 3) (N : ℕ) : count (fun t ↦ f (1 - t)) N = count f N := by
  rw [count, count, ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun l hl ↦ ?_
  have h1 : l + 1 ≤ N := Finset.mem_range.1 hl
  have h2 : (N : ℝ) ≠ 0 := by
    have : N ≠ 0 := by lia
    exact_mod_cast this
  have h3 : ((N - 1 - l : ℕ) : ℝ) = N - 1 - l := by
    rw [Nat.sub_sub, Nat.cast_sub (by lia)]
    push_cast
    ring
  rw [ch_comm, h3]
  congr 2
  · field_simp
    ring
  · field_simp
    ring

theorem sum_range_mul (F : ℕ → ZMod 2) (M N : ℕ) : ∑ l ∈ Finset.range (M * N), F l =
    ∑ i ∈ Finset.range M, ∑ l ∈ Finset.range N, F (i * N + l) := by
  induction M with
  | zero => simp
  | succ M ih => rw [Nat.succ_mul, Finset.sum_range_add, ih, Finset.sum_range_succ]

theorem count_split (f : ℝ → Fin 3) {M N : ℕ} (hM : M ≠ 0) (hN : N ≠ 0) :
    count f (M * N) = ∑ i : Fin M, count (fun t ↦ f (((i : ℕ) + t) / M)) N := by
  rw [Fin.sum_univ_eq_sum_range (fun i ↦ count (fun t ↦ f (((i : ℕ) + t) / M)) N) M, count,
    sum_range_mul]
  refine Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun l _ ↦ ?_
  have h1 : (M : ℝ) ≠ 0 := by exact_mod_cast hM
  have h2 : (N : ℝ) ≠ 0 := by exact_mod_cast hN
  dsimp only
  congr 2
  · push_cast
    field_simp
  · push_cast
    field_simp
    ring

theorem two (x : ZMod 2) : x + x = 0 := by
  revert x
  decide

theorem sum_half (S : Fin 16 → ZMod 2) (h : ∀ a, S (a + 8) = S a) : ∑ a, S a = 0 := by
  have h1 : ∀ i : Fin 8, (Fin.natAdd 8 i : Fin 16) = (Fin.castAdd 8 i : Fin 16) + 8 := by decide
  have h2 : ∑ a, S a = ∑ i : Fin 8, S (Fin.castAdd 8 i) + ∑ i : Fin 8, S (Fin.natAdd 8 i) :=
    Fin.sum_univ_add (a := 8) (b := 8) S
  have h3 : ∑ i : Fin 8, S (Fin.natAdd 8 i) = ∑ i : Fin 8, S (Fin.castAdd 8 i) :=
    Finset.sum_congr rfl fun i _ ↦ (congrArg S (h1 i)).trans (h _)
  rw [h2, h3, two]

theorem sum_sides (S : Fin 4 → Fin 16 → ZMod 2) (h1 : ∀ a, S 1 a = S 3 (a + 1))
    (h2 : ∀ a, S 2 (a + 8) = S 2 a) : ∑ a, ∑ i, S i a = ∑ a, S 0 a := by
  have h3 : ∑ a, S 1 a = ∑ a, S 3 a := by
    rw [← Equiv.sum_comp (Equiv.addRight (1 : Fin 16)) (S 3)]
    exact Finset.sum_congr rfl fun a _ ↦ h1 a
  rw [Finset.sum_comm, Fin.sum_univ_four, h3, sum_half _ h2, add_zero, add_assoc, two, add_zero]

/-- The boundary of the cell of `σ`. -/
noncomputable def bd (σ : List Letter) (s : ℝ) : Z := opl σ (bQ s, one)

theorem opl_append (σ : List Letter) (x : Letter) (z : Z) : opl (σ ++ [x]) z = opl σ (op x z) := by
  rw [opl, List.foldr_append]
  rfl

theorem cons_one : cons (1, 0) one = one := by
  funext n
  cases n with
  | zero => rfl
  | succ n => rfl

theorem sg_true : sg true = 1 := rfl

theorem b_congr {s t : ℝ} (n : ℤ) (h : s = t + n) : b s = b t := by rw [h, b_add_int]

/-- The lower side of a subcell lies on the boundary of the cell. -/
theorem op_bottom (a : Fin 16) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    op (a, true) (bQ ((((0 : Fin 4) : ℕ) + t) / 4), one) = (bQ (((a : ℕ) + t) / 16), one) := by
  have h2 : b ((((0 : Fin 4) : ℕ) + t) / 4) = (2 * t - 1, -1) := by
    rw [b_one (by simp; linarith) (by simp; linarith)]
    refine Prod.ext ?_ rfl
    simp
    ring
  have h3 : hC (bQ ((((0 : Fin 4) : ℕ) + t) / 4)) = 0 := by
    change (1 + (b ((((0 : Fin 4) : ℕ) + t) / 4)).2) / 2 = 0
    rw [h2]
    norm_num
  have h4 : sC a (bQ ((((0 : Fin 4) : ℕ) + t) / 4)) = ((a : ℕ) + t) / 16 := by
    change (2 * (a : ℝ) + 1 + (b ((((0 : Fin 4) : ℕ) + t) / 4)).1) / 32 = _
    rw [h2]
    ring
  refine Prod.ext (Subtype.ext ?_) ?_
  · change (1 - hC _) • b (sC a _) = b _
    rw [h3, h4, sub_zero, one_smul]
  · change cons (sg true • ((1 - hC _, hC _ • b (sC a _)) : V)) one = one
    rw [h3, sg_true, one_smul, sub_zero, zero_smul]
    exact cons_one

theorem fin_add (d : Fin 16) (a : Fin 16) :
    ∃ n : ℤ, ((a + d : Fin 16) : ℕ) = ((a : ℕ) : ℝ) + (d : ℕ) + 16 * (n : ℝ) := by
  have h : ((a + d : Fin 16) : ℕ) = (a : ℕ) + d ∨ ((a + d : Fin 16) : ℕ) + 16 = (a : ℕ) + d := by
    lia
  rcases h with h | h
  · exact ⟨0, by rw [h]; push_cast; ring⟩
  · refine ⟨-1, ?_⟩
    have h1 : (((a + d : Fin 16) : ℕ) : ℝ) + 16 = (a : ℕ) + (d : ℕ) := by exact_mod_cast h
    push_cast
    linarith

/-- The right side of a subcell is the left side of the next one. -/
theorem op_side (a : Fin 16) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    op (a, true) (bQ ((((1 : Fin 4) : ℕ) + t) / 4), one) =
      op (a + 1, true) (bQ ((((3 : Fin 4) : ℕ) + (1 - t)) / 4), one) := by
  have h2 : b ((((1 : Fin 4) : ℕ) + t) / 4) = (1, 2 * t - 1) := by
    rw [b_two (by simp; linarith) (by simp; linarith)]
    refine Prod.ext rfl ?_
    simp
    ring
  have h3 : b ((((3 : Fin 4) : ℕ) + (1 - t)) / 4) = (-1, 2 * t - 1) := by
    have h : (((3 : Fin 4) : ℕ) : ℝ) = 3 := rfl
    rw [h, b_four (by linarith) (by linarith)]
    refine Prod.ext rfl ?_
    dsimp only
    ring
  have h4 : hC (bQ ((((1 : Fin 4) : ℕ) + t) / 4)) =
      hC (bQ ((((3 : Fin 4) : ℕ) + (1 - t)) / 4)) := by
    change (1 + (b _).2) / 2 = (1 + (b _).2) / 2
    rw [h2, h3]
  have h5 : b (sC a (bQ ((((1 : Fin 4) : ℕ) + t) / 4))) =
      b (sC (a + 1) (bQ ((((3 : Fin 4) : ℕ) + (1 - t)) / 4))) := by
    obtain ⟨n, hn⟩ := fin_add 1 a
    refine b_congr (-n) ?_
    change (2 * (a : ℝ) + 1 + (b _).1) / 32 = (2 * ((a + 1 : Fin 16) : ℝ) + 1 + (b _).1) / 32 + _
    rw [h2, h3, hn]
    simp
    ring
  refine Prod.ext (Subtype.ext ?_) ?_
  · change (1 - hC _) • b (sC a _) = (1 - hC _) • b (sC (a + 1) _)
    rw [h4, h5]
  · change cons (sg true • ((1 - hC _, hC _ • b (sC a _)) : V)) one =
      cons (sg true • ((1 - hC _, hC _ • b (sC (a + 1) _)) : V)) one
    rw [h4, h5]

/-- The upper sides of opposite subcells differ by a sign. -/
theorem op_top (a : Fin 16) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    op (a + 8, true) (bQ ((((2 : Fin 4) : ℕ) + t) / 4), one) =
      act (cons false fun _ ↦ true) (op (a, true) (bQ ((((2 : Fin 4) : ℕ) + t) / 4), one)) := by
  have h2 : b ((((2 : Fin 4) : ℕ) + t) / 4) = (1 - 2 * t, 1) := by
    have h : (((2 : Fin 4) : ℕ) : ℝ) = 2 := rfl
    rw [h, b_three (by linarith) (by linarith)]
    refine Prod.ext ?_ rfl
    dsimp only
    ring
  have h3 : hC (bQ ((((2 : Fin 4) : ℕ) + t) / 4)) = 1 := by
    change (1 + (b _).2) / 2 = 1
    rw [h2]
    norm_num
  have h4 : b (sC (a + 8) (bQ ((((2 : Fin 4) : ℕ) + t) / 4))) =
      -b (sC a (bQ ((((2 : Fin 4) : ℕ) + t) / 4))) := by
    obtain ⟨n, hn⟩ := fin_add 8 a
    rw [← b_add_half]
    refine b_congr n ?_
    change (2 * ((a + 8 : Fin 16) : ℝ) + 1 + (b _).1) / 32 = (2 * (a : ℝ) + 1 + (b _).1)
      / 32 + _ + _
    rw [hn]
    have h : (((8 : Fin 16) : ℕ) : ℝ) = 8 := rfl
    rw [h]
    ring
  refine Prod.ext (Subtype.ext ?_) (funext fun n ↦ ?_)
  · change (1 - hC _) • b (sC (a + 8) _) = (1 - hC _) • b (sC a _)
    rw [h3, sub_self, zero_smul, zero_smul]
  · cases n with
    | zero =>
      change sg true • ((1 - hC _, hC _ • b (sC (a + 8) _)) : V) =
        sg false • sg true • ((1 - hC _, hC _ • b (sC a _)) : V)
      rw [h3, h4, sg_true, show sg false = -1 from rfl]
      simp
    | succ n =>
      change one n = sg true • one n
      rw [sg_true, one_smul]

theorem opl_act (σ : List Letter) (h : ℕ → Bool) (z : Z) :
    ∃ h', opl σ (act h z) = act h' (opl σ z) := by
  induction σ with
  | nil => exact ⟨h, rfl⟩
  | cons x σ ih =>
    obtain ⟨h', ih⟩ := ih
    refine ⟨cons true h', ?_⟩
    change op x (opl σ (act h z)) = act _ (op x (opl σ z))
    rw [ih]
    refine Prod.ext rfl (funext fun n ↦ ?_)
    cases n with
    | zero => exact (one_smul ℝ _).symm
    | succ n => rfl

variable {κ : Z → Fin 3}

/-- The number of changes of colour along the boundary of a cell is the sum of the numbers of the
subcells. -/
theorem count_bd (hκ : ∀ h z, κ (act h z) = κ z) (σ : List Letter) {N : ℕ} (hN : N ≠ 0) :
    count (fun s ↦ κ (bd σ s)) (16 * N) =
      ∑ a : Fin 16, count (fun s ↦ κ (bd (σ ++ [(a, true)]) s)) (4 * N) := by
  let S (i : Fin 4) (a : Fin 16) : ZMod 2 :=
    count (fun t ↦ κ (bd (σ ++ [(a, true)]) (((i : ℕ) + t) / 4))) N
  have h0 (a : Fin 16) : count (fun s ↦ κ (bd (σ ++ [(a, true)]) s)) (4 * N) = ∑ i, S i a := by
    rw [count_split _ (by norm_num) hN]
    push_cast
    rfl
  have h1 (a : Fin 16) : S 1 a = S 3 (a + 1) := by
    change _ = count (fun t ↦ κ (bd (σ ++ [(a + 1, true)]) ((((3 : Fin 4) : ℕ) + t) / 4))) N
    rw [← count_reverse]
    refine count_congr _ fun t ht0 ht1 ↦ ?_
    rw [bd, bd, opl_append, opl_append, op_side a ht0 ht1]
  have h2 (a : Fin 16) : S 2 (a + 8) = S 2 a := by
    refine count_congr _ fun t ht0 ht1 ↦ ?_
    rw [bd, bd, opl_append, opl_append, op_top a ht0 ht1]
    obtain ⟨h', hh⟩ := opl_act σ (cons false fun _ ↦ true)
      (op (a, true) (bQ ((((2 : Fin 4) : ℕ) + t) / 4), one))
    rw [hh, hκ]
  have h5 (a : Fin 16) : S 0 a = count (fun t ↦ κ (bd σ (((a : ℕ) + t) / (16 : ℕ)))) N := by
    refine count_congr _ fun t ht0 ht1 ↦ ?_
    rw [bd, bd, opl_append, op_bottom a ht0 ht1]
    push_cast
    rfl
  rw [count_split _ (by norm_num) hN, Finset.sum_congr rfl fun a _ ↦ h0 a, sum_sides S h1 h2]
  exact (Finset.sum_congr rfl fun a _ ↦ h5 a).symm

/-- If no small cell has corners of all three colours, then the number of changes of colour along
the boundary of the square is even. -/
theorem count_root (hκ : ∀ h z, κ (act h z) = κ z) {J : ℕ}
    (hJ : ∀ σ : List Letter, σ.length = J → ∃ c, ∀ z, κ (opl σ z) ≠ c) :
    count (fun s ↦ κ (bd [] s)) (4 * 4 ^ J) = 0 := by
  have key (r : ℕ) : ∀ σ : List Letter, σ.length + r = J →
      count (fun s ↦ κ (bd σ s)) (4 * 4 ^ r) = 0 := by
    induction r with
    | zero =>
      intro σ hσ
      obtain ⟨c, hc⟩ := hJ σ hσ
      have h1 : bd σ 1 = bd σ 0 := by
        have : bQ 1 = bQ 0 := Subtype.ext (by
          change b 1 = b 0
          rw [← b_add_one 0, zero_add])
        rw [bd, bd, this]
      have h2 := ch_cycle c (κ (bd σ 0)) (κ (bd σ (1 / 4))) (κ (bd σ (2 / 4))) (κ (bd σ (3 / 4)))
        (hc _) (hc _) (hc _) (hc _)
      rw [← h2, count, pow_zero, mul_one, Finset.sum_range_succ, Finset.sum_range_succ,
        Finset.sum_range_succ, Finset.sum_range_one]
      norm_num [h1]
    | succ r ih =>
      intro σ hσ
      rw [show 4 * 4 ^ (r + 1) = 16 * 4 ^ r by ring, count_bd hκ σ (by positivity)]
      refine Finset.sum_eq_zero fun a _ ↦ ih _ ?_
      rw [List.length_append, List.length_singleton]
      lia
  exact key J [] (by simp)

end TopologyByExample.OpenProblems.Resolved.Mobius
