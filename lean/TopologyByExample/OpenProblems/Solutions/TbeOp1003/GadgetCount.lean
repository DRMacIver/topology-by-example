/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.Gadget
public import Mathlib.Data.Nat.ChineseRemainder
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# Counting cells of a gadget

Counting facts about the predicates `PU` and `PV` of a gadget `g`, over one period
`[0, Q)` of cell indices, `Q = R * W`, `W = G * S`.

* `idx_lt`, `PV.PU` and the `Q`-periodicity lemmas `idx_add_Q`, `PU_add_Q`, `PV_add_Q`;
* `card_PU_le`: the cells satisfying `PU` have density at most `δ` when every ratio
  `f q / p q` is at most `δ`;
* `card_bad_le`: for a finite set `C` of cell indices with distinct index digits, the cells `c`
  with `¬ PV (c - e)` for every `e ∈ C` have density at most
  `#C / G + (1 - ε) ^ ((#C + 1) / 2)` when every ratio `(f q - 1) / p q` is at least `ε`.

The second count writes a cell as `c = A * W + γ * S + b`. When the buffer digit `γ` differs
from those of the elements of `C`, the index digit of `c - e` does not depend on `b`, and the map
sending `e` to it is at most two-to-one; the residue of `c - e` modulo each modulus is that of
`b - e`. The Chinese remainder theorem (`card_filter_forall_mod_mem`) then counts the digits `b`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- Counting by the Chinese remainder theorem: among the residues modulo the product of pairwise
coprime moduli `p q`, `q < n`, those whose residue modulo each `p q` lies in a prescribed set
`A q` number `∏ q, #(A q)`. -/
theorem card_filter_forall_mod_mem (p : ℕ → ℕ) (A : ℕ → Finset ℕ) (n : ℕ)
    (hp : ∀ q < n, 0 < p q) (hcop : ∀ q < n, ∀ q' < n, q ≠ q' → Nat.Coprime (p q) (p q'))
    (hA : ∀ q < n, A q ⊆ range (p q)) :
    ((range (∏ q ∈ range n, p q)).filter (fun b => ∀ q < n, b % p q ∈ A q)).card =
      ∏ q ∈ range n, (A q).card := by
  induction n with
  | zero => simp
  | succ n ih =>
    have ih' := ih (fun q hq => hp q (by omega))
      (fun q hq q' hq' h => hcop q (by omega) q' (by omega) h) (fun q hq => hA q (by omega))
    set P := ∏ q ∈ range n, p q with hP
    have hm : 0 < p n := hp n (by omega)
    have hPpos : 0 < P := prod_pos fun q hq => hp q (by simp at hq; omega)
    have co : Nat.Coprime P (p n) :=
      Nat.Coprime.prod_left fun q hq => hcop q (by simp at hq; omega) n (by omega)
        (by simp at hq; omega)
    have hdvd : ∀ q < n, p q ∣ P := fun q hq => dvd_prod_of_mem _ (mem_range.2 hq)
    rw [prod_range_succ, prod_range_succ, ← hP, ← ih', ← card_product]
    refine card_bij' (fun b _ => (b % P, b % p n))
      (fun uv _ => (Nat.chineseRemainder co uv.1 uv.2 : ℕ)) ?_ ?_ ?_ ?_
    · intro b hb
      simp only [mem_filter, mem_range] at hb
      simp only [mem_product, mem_filter, mem_range]
      refine ⟨⟨Nat.mod_lt _ hPpos, fun q hq => ?_⟩, hb.2 n (by omega)⟩
      rw [Nat.mod_mod_of_dvd _ (hdvd q hq)]
      exact hb.2 q (by omega)
    · intro uv huv
      simp only [mem_product, mem_filter, mem_range] at huv
      have hv : uv.2 < p n := mem_range.1 (hA n (by omega) huv.2)
      have h1 := (Nat.chineseRemainder co uv.1 uv.2).prop.1
      have h2 := (Nat.chineseRemainder co uv.1 uv.2).prop.2
      simp only [mem_filter, mem_range]
      refine ⟨Nat.chineseRemainder_lt_mul co _ _ hPpos.ne' hm.ne', fun q hq => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 hq with hq | rfl
      · rw [← Nat.mod_mod_of_dvd _ (hdvd q hq), h1, Nat.mod_eq_of_lt huv.1.1]
        exact huv.1.2 q hq
      · rw [h2, Nat.mod_eq_of_lt hv]
        exact huv.2
    · intro b hb
      simp only [mem_filter, mem_range] at hb
      have := Nat.chineseRemainder_modEq_unique co (a := b % P) (b := b % p n) (z := b)
        (Nat.mod_modEq b P).symm (Nat.mod_modEq b (p n)).symm
      have hlt := Nat.chineseRemainder_lt_mul co (b % P) (b % p n) hPpos.ne' hm.ne'
      unfold Nat.ModEq at this
      rwa [Nat.mod_eq_of_lt hb.1, Nat.mod_eq_of_lt hlt, eq_comm] at this
    · intro uv huv
      simp only [mem_product, mem_filter, mem_range] at huv
      have hv : uv.2 < p n := mem_range.1 (hA n (by omega) huv.2)
      have h1 := (Nat.chineseRemainder co uv.1 uv.2).prop.1
      have h2 := (Nat.chineseRemainder co uv.1 uv.2).prop.2
      unfold Nat.ModEq at h1 h2
      rw [h1, h2, Nat.mod_eq_of_lt huv.1.1, Nat.mod_eq_of_lt hv]

/-- Splitting a sum over `range (a * b)` into blocks of length `b`. -/
theorem sum_range_mul_eq {M : Type*} [AddCommMonoid M] (f : ℕ → M) (a b : ℕ) :
    ∑ c ∈ range (a * b), f c = ∑ i ∈ range a, ∑ j ∈ range b, f (i * b + j) := by
  induction a with
  | zero => simp
  | succ a ih => rw [Nat.succ_mul, sum_range_add, ih, sum_range_succ]

/-- Floor division determined by bounds. -/
theorem int_ediv_eq_of_le_of_lt {y k m : ℤ} (hm : 0 < m) (h1 : k * m ≤ y) (h2 : y < (k + 1) * m) :
    y / m = k := by
  rw [show y = (y - k * m) + k * m by ring, Int.add_mul_ediv_right _ _ hm.ne',
    Int.ediv_eq_zero_of_lt (by linarith) (by linarith), zero_add]

/-- Subtracting one does not change the quotient when the remainder is positive. -/
theorem int_sub_one_ediv {e m : ℤ} (hm : 0 < m) (h : 1 ≤ e % m) : (e - 1) / m = e / m := by
  have h1 := Int.emod_lt_of_pos e hm
  have h2 := Int.ediv_mul_add_emod e m
  apply int_ediv_eq_of_le_of_lt hm <;> nlinarith

/-- Subtracting one lowers a positive remainder by one. -/
theorem int_sub_one_emod {e m : ℤ} (hm : 0 < m) (h : 1 ≤ e % m) : (e - 1) % m = e % m - 1 := by
  have h2 := Int.ediv_mul_add_emod e m
  have h3 := Int.ediv_mul_add_emod (e - 1) m
  rw [int_sub_one_ediv hm h] at h3
  linarith

/-- In `k` full periods of length `m`, exactly `k * f` numbers have residue below `f ≤ m`. -/
theorem card_filter_mod_lt (k m f : ℕ) (hf : f ≤ m) :
    ((range (k * m)).filter (fun r => r % m < f)).card = k * f := by
  rw [card_filter, sum_range_mul_eq]
  simp only [Nat.mul_add_mod_self_right]
  have : (range m).filter (fun j => j % m < f) = range f := by
    ext j
    simp only [mem_filter, mem_range]
    constructor
    · rintro ⟨h1, h2⟩; rwa [Nat.mod_eq_of_lt h1] at h2
    · intro h; exact ⟨by omega, by rwa [Nat.mod_eq_of_lt (by omega)]⟩
  rw [sum_congr rfl fun i _ => (card_filter _ _).symm, this, card_range, sum_const, card_range,
    smul_eq_mul]

namespace Gadget

variable (g : Gadget)

/-- The product of the moduli is positive. -/
theorem S_pos : 0 < g.S := prod_pos fun q hq => g.p_pos q (mem_range.1 hq)

/-- The second radix is positive. -/
theorem W_pos : 0 < g.W := Nat.mul_pos g.G_pos g.S_pos

/-- Each modulus divides `S`. -/
theorem p_dvd_S {q : ℕ} (hq : q < g.R) : g.p q ∣ g.S := dvd_prod_of_mem _ (mem_range.2 hq)

/-- `S` divides `W`. -/
theorem S_dvd_W : g.S ∣ g.W := Dvd.intro_left _ rfl

/-- Each modulus divides `W`, as integers. -/
theorem p_dvd_W {q : ℕ} (hq : q < g.R) : (g.p q : ℤ) ∣ (g.W : ℤ) :=
  Int.natCast_dvd_natCast.2 ((g.p_dvd_S hq).trans g.S_dvd_W)

/-- Each modulus divides the period `Q`, as integers. -/
theorem p_dvd_Q {q : ℕ} (hq : q < g.R) : (g.p q : ℤ) ∣ (g.Q : ℤ) :=
  (g.p_dvd_W hq).trans (Int.natCast_dvd_natCast.2 (Dvd.intro_left _ rfl))

/-- The index digit is below the index radix. -/
theorem idx_lt (e : ℤ) : g.idx e < g.R := by
  have hR : (0 : ℤ) < g.R := by exact_mod_cast g.R_pos
  unfold idx
  have h1 := Int.emod_nonneg (e / (g.W : ℤ)) hR.ne'
  have h2 := Int.emod_lt_of_pos (e / (g.W : ℤ)) hR
  omega

/-- The shrunk predicate at `e` gives the predicate at `e` and at `e - 1`. -/
theorem PV.PU {e : ℤ} (h : g.PV e) : g.PU e ∧ g.PU (e - 1) := by
  obtain ⟨h1, h2⟩ := h
  have hq := g.idx_lt e
  have hp : (0 : ℤ) < g.p (g.idx e) := by exact_mod_cast g.p_pos _ hq
  have hW : (0 : ℤ) < g.W := by exact_mod_cast g.W_pos
  have hWe : 1 ≤ e % (g.W : ℤ) := by
    have h0 := Int.emod_nonneg e hW.ne'
    by_contra hc
    have he : e % (g.W : ℤ) = 0 := by omega
    have : (g.p (g.idx e) : ℤ) ∣ e := (g.p_dvd_W hq).trans (Int.dvd_of_emod_eq_zero he)
    rw [Int.emod_eq_zero_of_dvd this] at h1
    omega
  have hidx : g.idx (e - 1) = g.idx e := by
    unfold idx
    rw [int_sub_one_ediv hW hWe]
  refine ⟨h2, ?_⟩
  unfold Gadget.PU
  rw [hidx, int_sub_one_emod hp h1]
  omega

/-- The index digit is `Q`-periodic. -/
theorem idx_add_Q (e : ℤ) : g.idx (e + g.Q) = g.idx e := by
  have hW : (g.W : ℤ) ≠ 0 := by exact_mod_cast g.W_pos.ne'
  unfold idx Q
  push_cast
  rw [Int.add_mul_ediv_right _ _ hW, Int.add_emod_right]

/-- Residues modulo the moduli are `Q`-periodic. -/
theorem emod_add_Q (e : ℤ) {q : ℕ} (hq : q < g.R) : (e + g.Q) % (g.p q : ℤ) = e % g.p q := by
  obtain ⟨k, hk⟩ := g.p_dvd_Q hq
  rw [hk, Int.add_mul_emod_self_left]

/-- The predicate `PU` is `Q`-periodic. -/
theorem PU_add_Q (e : ℤ) : g.PU (e + g.Q) ↔ g.PU e := by
  unfold PU
  rw [g.idx_add_Q, g.emod_add_Q e (g.idx_lt e)]

/-- The predicate `PV` is `Q`-periodic. -/
theorem PV_add_Q (e : ℤ) : g.PV (e + g.Q) ↔ g.PV e := by
  unfold PV
  rw [g.idx_add_Q, g.emod_add_Q e (g.idx_lt e)]

/-- The index digit of `A * W + r`, for `A < R` and `r < W`, is `A`. -/
theorem idx_block {A r : ℕ} (hA : A < g.R) (hr : r < g.W) :
    g.idx (((A * g.W + r : ℕ) : ℤ)) = A := by
  have hW : (0 : ℤ) < g.W := by exact_mod_cast g.W_pos
  unfold idx
  push_cast
  rw [add_comm, Int.add_mul_ediv_right _ _ hW.ne',
    Int.ediv_eq_zero_of_lt (by positivity) (by exact_mod_cast hr), zero_add,
    Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hA)]
  simp

/-- Multiples of `W` do not change residues modulo the moduli. -/
theorem emod_block (A : ℕ) (x : ℤ) {q : ℕ} (hq : q < g.R) :
    ((A : ℤ) * g.W + x) % (g.p q : ℤ) = x % g.p q := by
  obtain ⟨k, hk⟩ := g.p_dvd_W hq
  rw [hk, show (A : ℤ) * (g.p q * k) + x = x + g.p q * (A * k) by ring,
    Int.add_mul_emod_self_left]

/-- In the block of index digit `A`, exactly `(W / p A) * f A` cells satisfy `PU`. -/
theorem card_PU_block {A : ℕ} (hA : A < g.R) :
    ((range g.W).filter (fun r : ℕ => g.PU (((A * g.W + r : ℕ) : ℤ)))).card =
      g.W / g.p A * g.f A := by
  have hpA := g.p_pos A hA
  have hcongr : ∀ r ∈ range g.W, g.PU (((A * g.W + r : ℕ) : ℤ)) ↔ r % g.p A < g.f A := by
    intro r hr
    unfold Gadget.PU
    rw [g.idx_block hA (mem_range.1 hr)]
    push_cast
    rw [g.emod_block A _ hA]
    exact_mod_cast Iff.rfl
  rw [filter_congr hcongr]
  obtain ⟨k, hk⟩ := (g.p_dvd_S hA).trans g.S_dvd_W
  rw [hk, Nat.mul_div_cancel_left _ hpA, mul_comm (g.p A) k]
  exact card_filter_mod_lt k _ _ (g.f_le A hA)

/-- The density of `PU` in one period is at most `δ` when every `f q / p q` is at most `δ`. -/
theorem card_PU_le {δ : ℝ} (hδ : ∀ q < g.R, (g.f q : ℝ) ≤ δ * g.p q) :
    (((Finset.range g.Q).filter (fun c : ℕ => g.PU (c : ℤ))).card : ℝ) ≤ δ * g.Q := by
  rw [card_filter, Q, sum_range_mul_eq]
  rw [sum_congr rfl fun A hA => (card_filter _ _).symm]
  rw [sum_congr rfl fun A hA => g.card_PU_block (mem_range.1 hA)]
  push_cast
  calc ∑ A ∈ range g.R, ((g.W / g.p A : ℕ) : ℝ) * (g.f A : ℝ)
      ≤ ∑ A ∈ range g.R, ((g.W / g.p A : ℕ) : ℝ) * (δ * g.p A) := by
        refine sum_le_sum fun A hA => ?_
        exact mul_le_mul_of_nonneg_left (hδ A (mem_range.1 hA)) (by positivity)
    _ = ∑ _A ∈ range g.R, δ * g.W := by
        refine sum_congr rfl fun A hA => ?_
        have h : (g.W / g.p A : ℕ) * g.p A = g.W :=
          Nat.div_mul_cancel ((g.p_dvd_S (mem_range.1 hA)).trans g.S_dvd_W)
        have h' : ((g.W / g.p A : ℕ) : ℝ) * (g.p A : ℝ) = g.W := by exact_mod_cast h
        rw [← h']; ring
    _ = δ * (g.R * g.W) := by rw [sum_const, card_range, nsmul_eq_mul]; ring

/-- `W = G * S`, as integers. -/
theorem W_eq : (g.W : ℤ) = g.G * g.S := by unfold W; push_cast; rfl

/-- The quotient of `A W + γ S - e` by `W`. -/
theorem cell_ediv (A γ : ℕ) (e : ℤ) (hγ : γ < g.G) :
    ((A : ℤ) * g.W + γ * g.S - e) / g.W =
      A - e / g.W - (if (γ : ℤ) * g.S < e % g.W then 1 else 0) := by
  have hW : (0 : ℤ) < g.W := by exact_mod_cast g.W_pos
  have hS : (0 : ℤ) < g.S := by exact_mod_cast g.S_pos
  have h1 := Int.emod_nonneg e hW.ne'
  have h2 := Int.emod_lt_of_pos e hW
  have h3 := Int.ediv_mul_add_emod e (g.W : ℤ)
  have hγ' : ((γ : ℤ) + 1) * g.S ≤ g.W := by
    rw [g.W_eq]; exact mul_le_mul_of_nonneg_right (by exact_mod_cast hγ) hS.le
  have h0 : (0 : ℤ) ≤ γ * g.S := by positivity
  split_ifs with h
  · apply int_ediv_eq_of_le_of_lt hW <;> nlinarith
  · apply int_ediv_eq_of_le_of_lt hW <;> nlinarith

/-- Away from the buffer digit of `e`, adding `b < S` does not change the index digit. -/
theorem cell_shift (A γ b : ℕ) (e : ℤ) (hγ : γ < g.G) (hb : b < g.S)
    (hne : (γ : ℤ) ≠ e % g.W / g.S) :
    g.idx (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e) = g.idx ((A : ℤ) * g.W + γ * g.S - e) := by
  have hW : (0 : ℤ) < g.W := by exact_mod_cast g.W_pos
  have hS : (0 : ℤ) < g.S := by exact_mod_cast g.S_pos
  have h1 := Int.emod_nonneg e hW.ne'
  have h2 := Int.emod_lt_of_pos e hW
  have h3 := Int.ediv_mul_add_emod e (g.W : ℤ)
  have h4 := Int.ediv_mul_le (e % g.W) hS.ne'
  have h5 := Int.lt_ediv_add_one_mul_self (e % g.W) hS
  have hγ' : ((γ : ℤ) + 1) * g.S ≤ g.W := by
    rw [g.W_eq]; exact mul_le_mul_of_nonneg_right (by exact_mod_cast hγ) hS.le
  have hb' : (b : ℤ) < g.S := by exact_mod_cast hb
  have hb0 : (0 : ℤ) ≤ b := by positivity
  have h0 : (0 : ℤ) ≤ γ * g.S := by positivity
  suffices H : ((A : ℤ) * g.W + γ * g.S + b - e) / g.W = ((A : ℤ) * g.W + γ * g.S - e) / g.W by
    unfold idx; push_cast; rw [← add_assoc, H]
  rw [g.cell_ediv A γ e hγ]
  set d := e % g.W / g.S
  rcases lt_or_gt_of_ne hne with h | h
  · have h' : ((γ : ℤ) + 1) * g.S ≤ d * g.S :=
      mul_le_mul_of_nonneg_right (by omega) hS.le
    split_ifs with hc
    · apply int_ediv_eq_of_le_of_lt hW <;> nlinarith
    · exfalso; nlinarith
  · have h' : (d + 1) * g.S ≤ (γ : ℤ) * g.S :=
      mul_le_mul_of_nonneg_right (by omega) hS.le
    split_ifs with hc
    · exfalso; nlinarith
    · apply int_ediv_eq_of_le_of_lt hW <;> nlinarith

/-- Residue of a cell index modulo a modulus. -/
theorem cell_emod (A γ b : ℕ) (e : ℤ) {q : ℕ} (hq : q < g.R) :
    (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e) % (g.p q : ℤ) =
      (((b % g.p q : ℕ) : ℤ) - e) % g.p q := by
  obtain ⟨k, hk⟩ := g.p_dvd_W hq
  obtain ⟨l, hl⟩ : (g.p q : ℤ) ∣ g.S := Int.natCast_dvd_natCast.2 (g.p_dvd_S hq)
  have hb : (b : ℤ) = g.p q * (b / g.p q : ℕ) + (b % g.p q : ℕ) := by
    exact_mod_cast (Nat.div_add_mod b (g.p q)).symm
  rw [show ((A * g.W + (γ * g.S + b) : ℕ) : ℤ) = (A : ℤ) * g.W + (γ * g.S + b) by push_cast; ring,
    hk, hl, hb, show (A : ℤ) * (g.p q * k) + (γ * (g.p q * l) + (g.p q * ((b / g.p q : ℕ) : ℤ) +
    ((b % g.p q : ℕ) : ℤ))) - e = ((b % g.p q : ℕ) : ℤ) - e + g.p q * (A * k + γ * l +
    ((b / g.p q : ℕ) : ℤ)) by ring, Int.add_mul_emod_self_left]

end Gadget

/-- Residues avoiding a window of `f - 1` consecutive classes number at most `m - (f - 1)`. -/
theorem card_avoid_le (m f : ℕ) (e : ℤ) (hfm : f ≤ m) (T : Finset ℕ)
    (hT : T ⊆ (range m).filter
      (fun r : ℕ => ¬(1 ≤ ((r : ℤ) - e) % m ∧ ((r : ℤ) - e) % m < f))) :
    T.card + (f - 1) ≤ m := by
  have hY : f - 1 ≤ ((range m).filter
      (fun r : ℕ => 1 ≤ ((r : ℤ) - e) % m ∧ ((r : ℤ) - e) % m < f)).card := by
    rcases Nat.eq_zero_or_pos m with h | h
    · subst h
      have : f = 0 := by omega
      subst this
      simp
    have hm : (0 : ℤ) < m := by exact_mod_cast h
    have key : ∀ t ∈ range (f - 1),
        ((((t + 1 : ℕ) + e) % m).toNat - e : ℤ) % m = (t + 1 : ℕ) := by
      intro t ht
      simp only [mem_range] at ht
      rw [Int.toNat_of_nonneg (Int.emod_nonneg _ hm.ne')]
      rw [Int.sub_emod, Int.emod_emod, ← Int.sub_emod, add_sub_cancel_right,
        Int.emod_eq_of_lt (by positivity) (by omega)]
    have := card_le_card_of_injOn (s := range (f - 1)) (t := (range m).filter
      (fun r : ℕ => 1 ≤ ((r : ℤ) - e) % m ∧ ((r : ℤ) - e) % m < f))
      (fun t : ℕ => ((((t + 1 : ℕ) : ℤ) + e) % m).toNat) (fun t ht => ?_) (fun t ht t' ht' h => ?_)
    · simpa using this
    · have := key t ht
      simp only [coe_range, Set.mem_Iio] at ht
      simp only [coe_filter, mem_range, Set.mem_ofPred_eq]
      refine ⟨?_, ?_⟩
      · have := Int.emod_lt_of_pos (((t + 1 : ℕ) : ℤ) + e) hm
        omega
      · rw [this]; omega
    · have h1 := key t ht
      have h2 := key t' ht'
      simp only at h
      rw [h] at h1
      have : ((t + 1 : ℕ) : ℤ) = (t' + 1 : ℕ) := h1.symm.trans h2
      omega
  have hT' := card_le_card hT
  have := card_filter_add_card_filter_not (s := range m)
    (fun r : ℕ => 1 ≤ ((r : ℤ) - e) % m ∧ ((r : ℤ) - e) % m < f)
  rw [card_range] at this
  omega

namespace Gadget
variable (g : Gadget)

/-- Two indices of `C` with the same carry and the same index digit after subtraction from a
cell coincide. -/
theorem cell_inj {C : Finset ℤ} (hC : Set.InjOn g.idx C) (A γ : ℕ) (hγ : γ < g.G) {e e' : ℤ}
    (he : e ∈ C) (he' : e' ∈ C)
    (hβ : (γ : ℤ) * g.S < e % g.W ↔ (γ : ℤ) * g.S < e' % g.W)
    (h : g.idx ((A : ℤ) * g.W + γ * g.S - e) = g.idx ((A : ℤ) * g.W + γ * g.S - e')) :
    e = e' := by
  have hR : (0 : ℤ) < g.R := by exact_mod_cast g.R_pos
  apply hC he he'
  unfold idx at h ⊢
  rw [g.cell_ediv A γ e hγ, g.cell_ediv A γ e' hγ] at h
  set u := e / (g.W : ℤ)
  set u' := e' / (g.W : ℤ)
  have key : ∀ c : ℤ, (c - u) % g.R = (c - u') % g.R → u % g.R = u' % g.R := by
    intro c hc
    rw [Int.emod_eq_emod_iff_emod_sub_eq_zero] at hc ⊢
    have : (g.R : ℤ) ∣ (c - u) - (c - u') := Int.dvd_of_emod_eq_zero hc
    have h2 : (g.R : ℤ) ∣ u - u' := by
      have := dvd_neg.2 this
      rwa [show -((c - u) - (c - u')) = u - u' by ring] at this
    exact Int.emod_eq_zero_of_dvd h2
  have n1 := Int.emod_nonneg ((A : ℤ) - u - (if (γ : ℤ) * g.S < e % g.W then 1 else 0)) hR.ne'
  have n2 := Int.emod_nonneg ((A : ℤ) - u' - (if (γ : ℤ) * g.S < e' % g.W then 1 else 0)) hR.ne'
  have h' : ((A : ℤ) - u - (if (γ : ℤ) * g.S < e % g.W then 1 else 0)) % g.R =
      ((A : ℤ) - u' - (if (γ : ℤ) * g.S < e' % g.W then 1 else 0)) % g.R := by omega
  rw [show ((A : ℤ) - u - (if (γ : ℤ) * g.S < e % g.W then 1 else 0)) =
      ((A : ℤ) - (if (γ : ℤ) * g.S < e % g.W then 1 else 0)) - u by ring,
    show ((A : ℤ) - u' - (if (γ : ℤ) * g.S < e' % g.W then 1 else 0)) =
      ((A : ℤ) - (if (γ : ℤ) * g.S < e % g.W then 1 else 0)) - u' by
        rw [if_congr hβ rfl rfl]; ring] at h'
  rw [key _ h']

/-- The fibres of the index digit of `c - e`, as `e` runs over `C`, have at most two elements. -/
theorem cell_fibre {C : Finset ℤ} (hC : Set.InjOn g.idx C) (A γ : ℕ) (hγ : γ < g.G) (q : ℕ) :
    (C.filter (fun e => g.idx ((A : ℤ) * g.W + γ * g.S - e) = q)).card ≤ 2 := by
  rw [← card_filter_add_card_filter_not (fun e : ℤ => (γ : ℤ) * g.S < e % g.W)]
  have h1 : ∀ P : Prop, ∀ [Decidable P], ((C.filter
      (fun e => g.idx ((A : ℤ) * g.W + γ * g.S - e) = q)).filter
      (fun e : ℤ => ((γ : ℤ) * g.S < e % g.W ↔ P))).card ≤ 1 := by
    intro P _
    refine card_le_one.2 fun e he e' he' => ?_
    simp only [mem_filter] at he he'
    exact g.cell_inj hC A γ hγ he.1.1 he'.1.1 (he.2.trans he'.2.symm) (he.1.2.trans he'.1.2.symm)
  have a := h1 True
  have b := h1 False
  simp only [iff_true, iff_false] at a b
  omega

/-- The hypothesis of `card_bad_le` forces `ε ≤ 1`. -/
theorem one_sub_eps_nonneg {ε : ℝ} (hε : ∀ q < g.R, ε * g.p q ≤ (g.f q : ℝ) - 1) :
    0 ≤ 1 - ε := by
  have h1 := hε 0 g.R_pos
  have h2 : (g.f 0 : ℝ) ≤ g.p 0 := by exact_mod_cast g.f_le 0 g.R_pos
  have h3 : (0 : ℝ) < g.p 0 := by exact_mod_cast g.p_pos 0 g.R_pos
  nlinarith

/-- For a cell `A * W + γ * S + b` whose buffer digit `γ` differs from those of the elements
of `C`, at most a fraction `(1 - ε) ^ ((#C + 1) / 2)` of the `b < S` avoid `PV` at every
`c - e`. -/
theorem card_cell_bad_le {C : Finset ℤ} (hC : Set.InjOn g.idx C) {ε : ℝ} (hε0 : 0 ≤ ε)
    (hε : ∀ q < g.R, ε * g.p q ≤ (g.f q : ℝ) - 1) (A γ : ℕ) (hγ : γ < g.G)
    (hΓ : ∀ e ∈ C, (γ : ℤ) ≠ e % g.W / g.S) :
    (((range g.S).filter (fun b : ℕ =>
        ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e))).card : ℝ) ≤
      g.S * (1 - ε) ^ ((C.card + 1) / 2) := by
  set qf : ℤ → ℕ := fun e => g.idx ((A : ℤ) * g.W + γ * g.S - e) with hqf
  set I := C.image qf with hI
  set As : ℕ → Finset ℕ := fun q => (range (g.p q)).filter (fun r : ℕ =>
    ∀ e ∈ C, qf e = q → ¬(1 ≤ ((r : ℤ) - e) % g.p q ∧ ((r : ℤ) - e) % g.p q < g.f q)) with hAs
  have hsub : (range g.S).filter (fun b : ℕ =>
        ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e)) ⊆
      (range (∏ q ∈ range g.R, g.p q)).filter (fun b => ∀ q < g.R, b % g.p q ∈ As q) := by
    intro b hb
    simp only [mem_filter, mem_range] at hb
    simp only [hAs, mem_filter, mem_range]
    refine ⟨hb.1, fun q hq => ⟨Nat.mod_lt _ (g.p_pos q hq), fun e he hqe => ?_⟩⟩
    have := hb.2 e he
    unfold Gadget.PV at this
    rw [g.cell_shift A γ b e hγ hb.1 (hΓ e he)] at this
    have hqe' : g.idx ((A : ℤ) * g.W + γ * g.S - e) = q := hqe
    rw [hqe', g.cell_emod A γ b e hq] at this
    exact this
  have hcount := card_filter_forall_mod_mem g.p As g.R g.p_pos g.p_coprime
    (fun q _ => filter_subset _ _)
  have hle : (((range g.S).filter (fun b : ℕ =>
        ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e))).card : ℝ) ≤
      ∏ q ∈ range g.R, ((As q).card : ℝ) := by
    rw [← Nat.cast_prod, ← hcount]
    exact_mod_cast card_le_card hsub
  have hone := g.one_sub_eps_nonneg hε
  have hterm : ∀ q ∈ range g.R,
      ((As q).card : ℝ) ≤ (if q ∈ I then 1 - ε else 1) * g.p q := by
    intro q hq
    rw [mem_range] at hq
    split_ifs with hqI
    · obtain ⟨e, he, hqe⟩ := mem_image.1 hqI
      have hT : As q ⊆ (range (g.p q)).filter (fun r : ℕ =>
          ¬(1 ≤ ((r : ℤ) - e) % g.p q ∧ ((r : ℤ) - e) % g.p q < g.f q)) := by
        intro r hr
        simp only [hAs, mem_filter] at hr ⊢
        exact ⟨hr.1, hr.2 e he hqe⟩
      have h1 := card_avoid_le (g.p q) (g.f q) e (g.f_le q hq) (As q) hT
      have h2 := g.f_pos q hq
      have h3 : ((As q).card : ℝ) + ((g.f q : ℝ) - 1) ≤ g.p q := by
        have : ((As q).card + (g.f q - 1) : ℕ) ≤ (g.p q : ℝ) := by exact_mod_cast h1
        push_cast [Nat.cast_sub h2] at this
        linarith
      have h4 := hε q hq
      nlinarith
    · rw [one_mul]
      have : (As q).card ≤ (range (g.p q)).card := card_le_card (filter_subset _ _)
      rw [card_range] at this
      exact_mod_cast this
  have hprod : ∏ q ∈ range g.R, ((As q).card : ℝ) ≤ (1 - ε) ^ I.card * g.S := by
    refine (prod_le_prod₀ (fun q _ => by positivity) hterm).trans_eq ?_
    rw [prod_mul_distrib, prod_ite_mem, prod_const, S, Nat.cast_prod]
    congr 2
    rw [inter_eq_right.2]
    intro q hq
    obtain ⟨e, _, rfl⟩ := mem_image.1 hq
    exact mem_range.2 (g.idx_lt _)
  have hCI : C.card ≤ 2 * I.card :=
    card_le_mul_card_image C 2 fun q _ => g.cell_fibre hC A γ hγ q
  have hpow : (1 - ε) ^ I.card ≤ (1 - ε) ^ ((C.card + 1) / 2) :=
    pow_le_pow_of_le_one hone (by linarith) (by omega)
  have hS : (0 : ℝ) ≤ g.S := by positivity
  nlinarith

/-- Counting in one period digit by digit: `c = A * W + γ * S + b`. -/
theorem card_filter_range_Q (P : ℕ → Prop) [DecidablePred P] :
    ((range g.Q).filter P).card = ∑ A ∈ range g.R, ∑ γ ∈ range g.G,
      ((range g.S).filter (fun b => P (A * g.W + (γ * g.S + b)))).card := by
  rw [card_filter, Q, sum_range_mul_eq]
  refine sum_congr rfl fun A _ => ?_
  refine (sum_range_mul_eq (fun j => if P (A * g.W + j) then 1 else 0) g.G g.S).trans ?_
  simp only [card_filter]

/-- Few cells `c` of a period have `¬ PV (c - e)` for every `e ∈ C`: at most a fraction
`#C / G + (1 - ε) ^ ((#C + 1) / 2)` of them. -/
theorem card_bad_le (C : Finset ℤ) (hC : Set.InjOn g.idx C) {ε : ℝ} (hε0 : 0 ≤ ε)
    (hε : ∀ q < g.R, ε * g.p q ≤ (g.f q : ℝ) - 1) :
    (((Finset.range g.Q).filter (fun c : ℕ => ∀ e ∈ C, ¬ g.PV ((c : ℤ) - e))).card : ℝ) ≤
      g.Q * ((C.card : ℝ) / g.G + (1 - ε) ^ ((C.card + 1) / 2)) := by
  set x : ℝ := (1 - ε) ^ ((C.card + 1) / 2) with hx
  have hx0 : 0 ≤ x := pow_nonneg (g.one_sub_eps_nonneg hε) _
  set Γ := C.image (fun e : ℤ => (e % g.W / g.S).toNat) with hΓ
  have hS : (0 : ℝ) ≤ g.S := by positivity
  have hG : (0 : ℝ) < g.G := by exact_mod_cast g.G_pos
  rw [card_filter_range_Q]
  push_cast
  have hcell : ∀ A γ, γ < g.G → (((range g.S).filter (fun b : ℕ =>
      ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e))).card : ℝ) ≤
        if γ ∈ Γ then (g.S : ℝ) else g.S * x := by
    intro A γ hγ
    split_ifs with h
    · have : ((range g.S).filter (fun b : ℕ =>
          ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e))).card ≤ (range g.S).card :=
        card_le_card (filter_subset _ _)
      rw [card_range] at this
      exact_mod_cast this
    · refine g.card_cell_bad_le hC hε0 hε A γ hγ fun e he heq => h ?_
      refine mem_image.2 ⟨e, he, ?_⟩
      rw [← heq]
      simp
  have hA : ∀ A, ∑ γ ∈ range g.G, (((range g.S).filter (fun b : ℕ =>
      ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e))).card : ℝ) ≤
        g.S * C.card + g.G * (g.S * x) := by
    intro A
    calc _ ≤ ∑ γ ∈ range g.G, ((if γ ∈ Γ then (g.S : ℝ) else 0) + g.S * x) := by
          refine sum_le_sum fun γ hγ => (hcell A γ (mem_range.1 hγ)).trans ?_
          split_ifs <;> nlinarith
      _ = g.S * ((range g.G ∩ Γ).card : ℝ) + g.G * (g.S * x) := by
          rw [sum_add_distrib, sum_ite_mem, sum_const, sum_const, card_range, nsmul_eq_mul,
            nsmul_eq_mul]
          ring
      _ ≤ g.S * C.card + g.G * (g.S * x) := by
          have : (range g.G ∩ Γ).card ≤ C.card :=
            (card_le_card inter_subset_right).trans card_image_le
          have : ((range g.G ∩ Γ).card : ℝ) ≤ C.card := by exact_mod_cast this
          nlinarith
  calc _ ≤ ∑ _A ∈ range g.R, ((g.S : ℝ) * C.card + g.G * (g.S * x)) :=
        sum_le_sum fun A _ => hA A
    _ = g.Q * ((C.card : ℝ) / g.G + x) := by
        rw [sum_const, card_range, nsmul_eq_mul, Q, W]
        push_cast
        field_simp

end Gadget

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
