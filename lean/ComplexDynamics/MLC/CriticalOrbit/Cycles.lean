/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Cusps
public import MLC.NoTwins

@[expose] public section

/-! # CriticalOrbit, Cycles

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

namespace MLC.Crit

open Set Filter Topology Metric
open scoped Real

/-! ## 6. Cycles that satisfy `(H_ε)`; costs along the cycle -/

open MLC.Cusp in
/-- The hypothesis `(H_ε)` of [Jas26d, Section 4], for `d = 2`: `b` is a cycle of exact period `p ≥ 2`, numbered so that
`b 0` has the smallest modulus `r > 0`, the second smallest modulus is `r' ≤ K r`, and `||μ| - 1| < ε`, `|μ - 1| ≥ δ`. -/
structure Hyp (δ K ε : ℝ) (c : ℂ) (p : ℕ) (b : ℕ → ℂ) : Prop where
  cyc : Cusp.Cycle c p b
  two : 2 ≤ p
  mod : ∃ r', Moduli p b r' ∧ r' ≤ K * ‖b 0‖
  near : |‖Cusp.mult p b‖ - 1| < ε
  away : δ ≤ ‖Cusp.mult p b - 1‖

section
open MLC.Cusp

variable {c : ℂ} {p : ℕ} {b : ℕ → ℂ} {E V : Set ℂ}

lemma periodic (hC : Cycle c p b) : Function.Periodic b p := hC.per

/-- From each point of the cycle each other one is reached in fewer than `p` steps. -/
lemma reach (hC : Cycle c p b) (i j : ℕ) : ∃ l < p, b (i + l) = b j := by
  obtain ⟨q, rfl⟩ : ∃ q, p = q + 1 := ⟨p - 1, by have := hC.pos; omega⟩
  refine ⟨(j + q * i) % (q + 1), Nat.mod_lt _ hC.pos, ?_⟩
  have h1 : b (i + (j + q * i) % (q + 1)) = b (i + (j + q * i)) := by
    have h2 := (periodic hC).nat_mul ((j + q * i) / (q + 1)) (i + (j + q * i) % (q + 1))
    rw [← h2]; congr 1
    have := Nat.mod_add_div (j + q * i) (q + 1)
    push_cast
    nlinarith
  rw [h1, show i + (j + q * i) = j + i * (q + 1) by ring]
  exact (periodic hC).nat_mul i j

lemma iter (hC : Cycle c p b) (i l : ℕ) : (fun z => z ^ 2 + c)^[l] (b i) = b (i + l) := by
  induction l with
  | zero => rfl
  | succ l ih => rw [Function.iterate_succ_apply', ih, ← add_assoc, hC.step]

lemma ne_of_lt (hC : Cycle c p b) (i : ℕ) {l : ℕ} (h0 : 0 < l) (hl : l < p) : b (i + l) ≠ b i := by
  intro h
  have h1 : ∀ x, b (x % p) = b x := fun x => (periodic hC).map_mod_nat x
  rw [← h1 (i + l), ← h1 i] at h
  have h2 := hC.inj (Nat.mod_lt _ hC.pos) (Nat.mod_lt _ hC.pos) h
  have h3 : (i + l) ≡ i + 0 [MOD p] := h2
  have h4 := Nat.ModEq.add_left_cancel' i h3
  rw [Nat.ModEq, Nat.mod_eq_of_lt hl, Nat.zero_mod] at h4
  omega

lemma rad_pos (hU : Uniformization) (h : Added c b E V) (i : ℕ) : 0 < rad E (b i) := by
  obtain ⟨q, hq⟩ := hU.chart E h.fin h.nontriv _ (h.cycle i); exact hq.rad_pos (h.cycle i)

/-- Consecutive cusp radii: the sum of the second identities in (2.3) over a window of at most `p` steps. -/
lemma window (hU : Uniformization) (hC : Cycle c p b) (hb : ∀ i, b i ≠ 0) (h : Added c b E V) {S : ℝ}
    (hS : ∑ i ∈ Finset.range p, (cost E (E ∪ V) (b i) + cost E (pre c (E ∪ V)) (b i)) ≤ S) (i : ℕ) {l : ℕ} (hl : l ≤ p) :
    |Real.log (rad E (b i)) + ∑ m ∈ Finset.range l, Real.log ‖2 * b (i + m)‖ - Real.log (rad E (b (i + l)))| ≤ S := by
  obtain ⟨h1, -, h3, -⟩ := lemma_2_4_a hU hC hb h
  have h1' : ∀ i, 0 ≤ cost E (E ∪ V) (b i) := fun i =>
    cost_nonneg hU h.fin h.nontriv h.fin' subset_union_left (h.cycle i)
  have hR := rad_pos hU h
  have hn : ∀ i, 0 < ‖2 * b i‖ := fun i => norm_pos_iff.2 (mul_ne_zero two_ne_zero (hb i))
  have h4 : ∀ l, Real.log (rad E (b i)) + ∑ m ∈ Finset.range l, Real.log ‖2 * b (i + m)‖ - Real.log (rad E (b (i + l))) =
      ∑ m ∈ Finset.range l, cost E (pre c (E ∪ V)) (b (i + m)) - ∑ m ∈ Finset.range l, cost E (E ∪ V) (b (i + 1 + m)) := by
    intro l
    induction l with
    | zero => simp
    | succ l ih =>
      have h5 := h3 (i + l)
      rw [Real.log_div (mul_pos (hn _) (hR _)).ne' (hR _).ne', Real.log_mul (hn _).ne' (hR _).ne'] at h5
      rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ, show i + 1 + l = i + l + 1 by ring,
        ← add_assoc i l 1]
      linarith
  have h6 := sum_window (n := p) (f := fun i => cost E (pre c (E ∪ V)) (b i)) (fun i => by rw [hC.per]) h1 i hl
  have h7 := sum_window (n := p) (f := fun i => cost E (E ∪ V) (b i)) (fun i => by rw [hC.per]) h1' (i + 1) hl
  have h8 := Finset.sum_nonneg fun m (_ : m ∈ Finset.range l) => h1 (i + m)
  have h9 := Finset.sum_nonneg fun m (_ : m ∈ Finset.range l) => h1' (i + 1 + m)
  have h10 := Finset.sum_nonneg fun m (_ : m ∈ Finset.range p) => h1 m
  have h11 := Finset.sum_nonneg fun m (_ : m ∈ Finset.range p) => h1' m
  rw [Finset.sum_add_distrib] at hS
  rw [h4, abs_le]
  constructor <;> linarith

/-- **(4.2)**: separation at one point of the cycle gives separation at all of them. -/
lemma separation (hU : Uniformization) (hC : Cycle c p b) (hb : ∀ i, b i ≠ 0) {E' V' : Set ℂ} (h : Added c b E V)
    (h' : Added c b E' V') {S S' : ℝ}
    (hS : ∑ i ∈ Finset.range p, (cost E (E ∪ V) (b i) + cost E (pre c (E ∪ V)) (b i)) ≤ S)
    (hS' : ∑ i ∈ Finset.range p, (cost E' (E' ∪ V') (b i) + cost E' (pre c (E' ∪ V')) (b i)) ≤ S') {η : ℝ} (hη : 0 < η)
    {j : ℕ} (hj : η * spacing E (b j) ≤ spacing E' (b j)) (i : ℕ) :
    Real.exp (-(S + S')) * η / C₀ ^ 2 * spacing E (b i) ≤ spacing E' (b i) := by
  obtain ⟨l, hl, hl'⟩ := reach hC j i
  have h1 := window hU hC hb h hS j hl.le
  have h2 := window hU hC hb h' hS' j hl.le
  rw [hl'] at h1 h2
  have hC0 : 0 < C₀ := one_pos.trans_le (one_le_C₀ hU)
  have r1 := lemma_2_1_a hU h.fin h.nontriv (h.cycle i)
  have r2 := lemma_2_1_a hU h'.fin h'.nontriv (h'.cycle i)
  have r3 := lemma_2_1_a hU h.fin h.nontriv (h.cycle j)
  have r4 := lemma_2_1_a hU h'.fin h'.nontriv (h'.cycle j)
  have p1 := rad_pos hU h i
  have p2 := rad_pos hU h' i
  have p3 := rad_pos hU h j
  have p4 := rad_pos hU h' j
  -- `R'_i / R_i ≥ e^{-(S + S')} R'_j / R_j`
  have h3 : Real.log (rad E (b i)) + Real.log (rad E' (b j)) - (S + S') ≤ Real.log (rad E' (b i)) + Real.log (rad E (b j)) := by
    have := (abs_le.1 h1).1; have := (abs_le.1 h1).2; have := (abs_le.1 h2).1; have := (abs_le.1 h2).2
    linarith
  have h4 : rad E (b i) * rad E' (b j) * Real.exp (-(S + S')) ≤ rad E' (b i) * rad E (b j) := by
    rw [← Real.log_le_log_iff (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
      Real.log_mul p1.ne' p4.ne', Real.log_mul p2.ne' p3.ne', Real.log_exp]
    linarith
  have h5 : η * rad E (b j) ≤ C₀ * rad E' (b j) := by
    calc _ ≤ η * (C₀ * spacing E (b j)) := by gcongr; exact r3.2
      _ = C₀ * (η * spacing E (b j)) := by ring
      _ ≤ C₀ * rad E' (b j) := by gcongr; exact hj.trans r4.1
  have h6 : Real.exp (-(S + S')) * η * rad E (b i) ≤ C₀ * rad E' (b i) := by
    refine le_of_mul_le_mul_right ?_ p3
    calc _ = Real.exp (-(S + S')) * rad E (b i) * (η * rad E (b j)) := by ring
      _ ≤ Real.exp (-(S + S')) * rad E (b i) * (C₀ * rad E' (b j)) := by gcongr
      _ = C₀ * (rad E (b i) * rad E' (b j) * Real.exp (-(S + S'))) := by ring
      _ ≤ C₀ * (rad E' (b i) * rad E (b j)) := by gcongr
      _ = _ := by ring
  rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
  calc _ ≤ Real.exp (-(S + S')) * η * rad E (b i) := by gcongr; exact r1.1
    _ ≤ C₀ * rad E' (b i) := h6
    _ ≤ C₀ * (C₀ * spacing E' (b i)) := by gcongr; exact r2.2
    _ = _ := by ring

lemma added_c (hC : Cycle c p b) (hp : 2 ≤ p) {r' : ℝ} (hr : Moduli p b r') : Added c b (orb p b) {c} :=
  added_orb hC hp (lemma_2_4_b_sets hC hr).1

/-- The constant `S` for the transport along `B`: `log 2 + 2 d log K + 2 C₂`. -/
theorem transport_cost (hU : Uniformization) (K : ℝ) : ∃ S : ℝ, 0 ≤ S ∧ ∀ (δ ε : ℝ) (c : ℂ) (p : ℕ) (b : ℕ → ℂ),
    ε ≤ 1 / 2 → Hyp δ K ε c p b → ∑ i ∈ Finset.range p, (cost (orb p b) (orb p b ∪ {c} : Set ℂ) (b i) +
      cost (orb p b) (pre c (orb p b ∪ {c})) (b i)) ≤ S := by
  obtain ⟨C₂, h0, h1⟩ := lemma_2_4_b hU
  refine ⟨max 0 (Real.log 2 + 2 * (2 * Real.log K + C₂)), le_max_left _ _, fun δ ε c p b hε h => le_max_of_le_right ?_⟩
  obtain ⟨r', hr, hK⟩ := h.mod
  obtain ⟨h2, -, -⟩ := h1 c p b r' h.cyc h.two hr
  obtain ⟨-, -, -, h3⟩ := lemma_2_4_a hU h.cyc hr.ne (added_c h.cyc h.two hr)
  have hr0 : 0 < ‖b 0‖ := norm_pos_iff.2 hr.pos
  have h4 : Real.log (r' / ‖b 0‖) ≤ Real.log K := by
    obtain ⟨j, -, -, hj⟩ := hr.mem
    have : 0 < r' := by rw [← hj]; exact norm_pos_iff.2 (hr.ne j)
    exact Real.log_le_log (by positivity) (by rwa [div_le_iff₀ hr0])
  have h5 : Real.log ‖Cusp.mult p b‖ ≤ Real.log 2 := by
    have h6 := abs_lt.1 h.near
    exact Real.log_le_log (by linarith) (by linarith)
  rw [Finset.sum_add_distrib, h3]
  linarith

end

end MLC.Crit

end
