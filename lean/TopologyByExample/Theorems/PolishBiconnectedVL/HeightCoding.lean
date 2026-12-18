/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import Mathlib.Tactic.TypeStar

/-!
# Coding a real in the heights of unmarked points (Lemma 3)

This module formalises Section 2 of Vinicius de Oliveira Rodrigues,
*A Polish biconnected space without a dispersion point under `V = L`*.

Given `a : Cantor` (`2^ℕ`) and a binary coloring `c : ℕ → Bool` of the marked set `D`
(indexed via `markedPt : ℕ → K`), we construct an admissible pair of graphs `codePair a c`
such that:
1. All marked points in `(codePair a c).carrier ∩ D` have the same color under `c`.
2. There is a fixed countable family of partial Borel decoders `decoder j : ℝ → Cantor`
   with Borel domains `decoderDom j : Set ℝ` such that every unmarked point
   `openChart (x, t) ∈ (codePair a c).carrier \ D` satisfies `t ∈ decoderDom j` and
   `decoder j t = a` for some `j : ℕ`.
3. The membership relation `{((a, c), u) | u ∈ (codePair a c).carrier}` is Borel measurable
   in `(Cantor × (ℕ → Bool)) × K`.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter MeasureTheory

namespace TopologyByExample.PolishBiconnectedVL

/-- Discrete measurable space on `Option ℕ`. -/
local instance instMeasurableSpaceOptionNat : MeasurableSpace (Option ℕ) := ⊤

/-- Discrete measurable space on `List Bool`. -/
local instance instMeasurableSpaceListBool : MeasurableSpace (List Bool) := ⊤

/-- Borel measurable space on the suspension `K`. -/
local instance instMeasurableSpaceK : MeasurableSpace K := borel K

/-- `K` carries its Borel measurable structure. -/
local instance instBorelSpaceK : BorelSpace K := ⟨rfl⟩

private theorem mem_cylinder_iff {w : List Bool} {x : Cantor} :
    x ∈ cylinder w ↔ ∀ k (hk : k < w.length), x k = w[k]'hk :=
  ⟨fun h k hk ↦ h ⟨k, hk⟩, fun h ⟨k, hk⟩ ↦ h k hk⟩

private theorem measurable_of_preimage_singleton {α β : Type*} [MeasurableSpace α]
    [MeasurableSpace β] [Countable β] {f : α → β}
    (h : ∀ y : β, MeasurableSet (f ⁻¹' {y})) : Measurable f := by
  intro s _
  have hEq : f ⁻¹' s = ⋃ y ∈ s, f ⁻¹' {y} := by ext x; simp only [mem_preimage,
      biUnion_preimage_singleton]
  rw [hEq]
  exact MeasurableSet.biUnion (Set.to_countable s) fun y _ ↦ h y

/-! ### Binary words, dyadic values, and binary expansions -/

/-- The dyadic value `0.s` in `[0, 1)` of a finite binary word `s : List Bool`. -/
def binVal : List Bool → ℝ
  | [] => 0
  | b :: s => ((if b then (1 : ℝ) else 0) + binVal s) / 2

theorem binVal_nonneg (s : List Bool) : 0 ≤ binVal s := by
  induction s with
  | nil => simp only [binVal, Std.le_refl]
  | cons b s ih =>
    simp only [binVal]
    split_ifs <;> linarith

theorem binVal_add_inv_pow_le_one (s : List Bool) :
    binVal s + 1 / (2 : ℝ) ^ s.length ≤ 1 := by
  induction s with
  | nil => simp only [binVal, List.length_nil, pow_zero, ne_eq, one_ne_zero, not_false_eq_true,
      div_self, zero_add, Std.le_refl]
  | cons b s ih =>
    simp only [binVal, List.length_cons, pow_succ]
    have hpow : (1 : ℝ) / ((2 : ℝ) ^ s.length * 2) = (1 / (2 : ℝ) ^ s.length) / 2 := by ring
    rw [hpow]
    split_ifs <;> linarith

theorem binVal_lt_one (s : List Bool) : binVal s < 1 := by
  have h1 := binVal_add_inv_pow_le_one s
  have hpos : (0 : ℝ) < 1 / (2 : ℝ) ^ s.length := by positivity
  linarith

theorem binVal_append (s t : List Bool) :
    binVal (s ++ t) = binVal s + binVal t / (2 : ℝ) ^ s.length := by
  induction s with
  | nil => simp only [List.nil_append, binVal, List.length_nil, pow_zero, div_one, zero_add]
  | cons b s ih =>
    simp only [List.cons_append, binVal, List.length_cons, pow_succ, ih]
    ring

theorem binVal_replicate_false (m : ℕ) : binVal (List.replicate m false) = 0 := by
  induction m with
  | zero => simp only [List.replicate_zero, binVal]
  | succ m ih => simp only [List.replicate_succ, binVal, Bool.false_eq_true, ↓reduceIte, ih,
      add_zero, zero_div]

theorem binVal_append_replicate_false (s : List Bool) (m : ℕ) :
    binVal (s ++ List.replicate m false) = binVal s := by
  rw [binVal_append, binVal_replicate_false, zero_div, add_zero]

theorem binVal_pos_of_mem_true {s : List Bool} (h : true ∈ s) : 0 < binVal s := by
  induction s with
  | nil => simp only [List.not_mem_nil] at h
  | cons b s ih =>
    simp only [binVal]
    rcases List.mem_cons.mp h with rfl | hs
    · have := binVal_nonneg s
      simp only [↓reduceIte]
      linarith
    · have := ih hs
      split_ifs <;> linarith

theorem binVal_exists_nat_div (s : List Bool) :
    ∃ m : ℕ, binVal s = (m : ℝ) / (2 : ℝ) ^ s.length := by
  induction s with
  | nil => exact ⟨0, by simp only [binVal, CharP.cast_eq_zero, List.length_nil, pow_zero, div_one]⟩
  | cons b s ih =>
    obtain ⟨m, hm⟩ := ih
    refine ⟨(if b then 2 ^ s.length else 0) + m, ?_⟩
    simp only [binVal, List.length_cons, pow_succ, hm]
    split_ifs
    · push_cast; field_simp
    · push_cast; field_simp; ring

theorem binVal_mem_dyadic {s : List Bool} (h : true ∈ s) : binVal s ∈ Dyadic := by
  obtain ⟨m, hm⟩ := binVal_exists_nat_div s
  exact ⟨binVal_pos_of_mem_true h, binVal_lt_one s, s.length, m, hm⟩

/-- The closed binary interval `[0.s, 0.s + 2^{-|s|}]`. -/
def binIcc (s : List Bool) : Set ℝ :=
  Set.Icc (binVal s) (binVal s + 1 / (2 : ℝ) ^ s.length)

theorem binVal_mem_binIcc (s : List Bool) : binVal s ∈ binIcc s :=
  ⟨le_rfl, by
    have hpos : (0 : ℝ) ≤ 1 / (2 : ℝ) ^ s.length := by positivity
    linarith⟩

theorem binIcc_subset_of_prefix {s t : List Bool} (h : s <+: t) : binIcc t ⊆ binIcc s := by
  obtain ⟨u, rfl⟩ := h
  intro x ⟨hx1, hx2⟩
  rw [binVal_append] at hx1 hx2
  have hu0 : 0 ≤ binVal u := binVal_nonneg u
  have hu1 : binVal u + 1 / (2 : ℝ) ^ u.length ≤ 1 := binVal_add_inv_pow_le_one u
  have hpos : (0 : ℝ) < (2 : ℝ) ^ s.length := by positivity
  constructor
  · have : 0 ≤ binVal u / (2 : ℝ) ^ s.length := by positivity
    linarith
  · have hlen : (s ++ u).length = s.length + u.length := List.length_append
    rw [hlen, pow_add] at hx2
    have hdiv : (binVal u + 1 / (2 : ℝ) ^ u.length) / (2 : ℝ) ^ s.length ≤
        1 / (2 : ℝ) ^ s.length := div_le_div_of_nonneg_right hu1 hpos.le
    have heq : binVal u / (2 : ℝ) ^ s.length + 1 / ((2 : ℝ) ^ s.length * (2 : ℝ) ^ u.length) =
        (binVal u + 1 / (2 : ℝ) ^ u.length) / (2 : ℝ) ^ s.length := by field_simp
    linarith

theorem binVal_eq_sum (s : List Bool) :
    binVal s = ∑ i : Fin s.length, (if s[i.val] then (1 : ℝ) else 0) / (2 : ℝ) ^ (i.val + 1) := by
  induction s with
  | nil => simp only [binVal, List.length_nil, Finset.univ_eq_empty, Finset.sum_empty]
  | cons b s ih =>
    simp only [binVal, ih, List.length_cons, Fin.sum_univ_succ, Fin.val_zero, Fin.val_succ,
      zero_add, pow_one]
    rw [add_div]
    congr 1
    rw [div_eq_mul_inv, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    simp only [List.getElem_cons_succ, pow_succ]
    ring

/-- The real number `∑_{n=0}^∞ α(n) 2^{-(n+1)}` represented by an infinite binary sequence `α`. -/
noncomputable def binReal (α : Cantor) : ℝ :=
  ∑' n : ℕ, (if α n then (1 : ℝ) else 0) / (2 : ℝ) ^ (n + 1)

theorem summable_binReal (α : Cantor) :
    Summable fun n : ℕ ↦ (if α n then (1 : ℝ) else 0) / (2 : ℝ) ^ (n + 1) := by
  have hgeom : Summable fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).comp_injective Nat.succ_injective
  refine Summable.of_nonneg_of_le (fun n ↦ by positivity) (fun n ↦ ?_) hgeom
  rw [one_div, inv_pow, div_eq_mul_inv]
  split_ifs <;> simp [inv_nonneg]

theorem binReal_nonneg (α : Cantor) : 0 ≤ binReal α :=
  tsum_nonneg fun _ ↦ by positivity

theorem binReal_le_one (α : Cantor) : binReal α ≤ 1 := by
  have h1 : (fun n : ℕ ↦ (1 : ℝ) / (2 : ℝ) ^ (n + 1)) =
      fun n : ℕ ↦ (1 / 2 : ℝ) * ((1 / 2 : ℝ) ^ n) := by
    ext n; rw [one_div_pow, pow_succ']; ring
  have hgeom : ∑' n : ℕ, (1 : ℝ) / (2 : ℝ) ^ (n + 1) = 1 := by
    rw [h1, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
    norm_num
  have hs : Summable fun n : ℕ ↦ (1 : ℝ) / (2 : ℝ) ^ (n + 1) := by
    rw [h1]
    exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  calc binReal α
      ≤ ∑' n : ℕ, (1 : ℝ) / (2 : ℝ) ^ (n + 1) := by
        refine (summable_binReal α).tsum_le_tsum (fun n ↦ ?_) hs
        split_ifs
        · exact le_rfl
        · rw [zero_div]; positivity
    _ = 1 := hgeom

theorem binReal_lt_one_of_exists_false {α : Cantor} (h : ∃ k, α k = false) : binReal α < 1 := by
  obtain ⟨k, hk⟩ := h
  have h1 : (fun n : ℕ ↦ (1 : ℝ) / (2 : ℝ) ^ (n + 1)) =
      fun n : ℕ ↦ (1 / 2 : ℝ) * ((1 / 2 : ℝ) ^ n) := by
    ext n; rw [one_div_pow, pow_succ']; ring
  have hgeom : ∑' n : ℕ, (1 : ℝ) / (2 : ℝ) ^ (n + 1) = 1 := by
    rw [h1, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
    norm_num
  have hs : Summable fun n : ℕ ↦ (1 : ℝ) / (2 : ℝ) ^ (n + 1) := by
    rw [h1]
    exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  rw [← hgeom]
  refine (summable_binReal α).tsum_lt_tsum (i := k) (fun n ↦ ?_) ?_ hs
  · split_ifs
    · exact le_rfl
    · rw [zero_div]; positivity
  · simp only [hk, Bool.false_eq_true, ↓reduceIte, zero_div]
    positivity

theorem binReal_pos_of_exists_true {α : Cantor} (h : ∃ k, α k = true) : 0 < binReal α := by
  obtain ⟨k, hk⟩ := h
  have hterm : (0 : ℝ) < (if α k then (1 : ℝ) else 0) / (2 : ℝ) ^ (k + 1) := by
    simp only [hk, ↓reduceIte]; positivity
  exact lt_of_lt_of_le hterm
    ((summable_binReal α).le_tsum k fun _ _ ↦ by positivity)

theorem binReal_split (α : Cantor) (k : ℕ) :
    binReal α =
      (∑ i ∈ Finset.range k, (if α i then (1 : ℝ) else 0) / (2 : ℝ) ^ (i + 1)) +
      binReal (fun j ↦ α (k + j)) / (2 : ℝ) ^ k := by
  rw [binReal, ← (summable_binReal α).sum_add_tsum_nat_add k]
  congr 1
  rw [binReal, ← tsum_div_const]
  congr 1
  ext j
  rw [add_assoc, add_comm j 1, ← add_assoc, pow_add, div_div]
  ring_nf

theorem binReal_mem_binIcc {α : Cantor} {s : List Bool} (h : α ∈ cylinder s) :
    binReal α ∈ binIcc s := by
  rw [binReal_split α s.length]
  have hsum : ∑ i ∈ Finset.range s.length, (if α i then (1 : ℝ) else 0) / (2 : ℝ) ^ (i + 1) =
      binVal s := by
    rw [binVal_eq_sum, ← Fin.sum_univ_eq_sum_range
      (fun i ↦ (if α i then (1 : ℝ) else 0) / (2 : ℝ) ^ (i + 1)) s.length]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    have hi : α i.val = s[i.val]'i.isLt := h i
    rw [hi]
  rw [hsum]
  have h0 : 0 ≤ binReal (fun j ↦ α (s.length + j)) := binReal_nonneg _
  have h1 : binReal (fun j ↦ α (s.length + j)) ≤ 1 := binReal_le_one _
  have hpos : (0 : ℝ) < (2 : ℝ) ^ s.length := by positivity
  constructor
  · have : 0 ≤ binReal (fun j ↦ α (s.length + j)) / (2 : ℝ) ^ s.length := by positivity
    linarith
  · have : binReal (fun j ↦ α (s.length + j)) / (2 : ℝ) ^ s.length ≤
        1 / (2 : ℝ) ^ s.length := div_le_div_of_nonneg_right h1 hpos.le
    linarith

/-- Explicit Borel-measurable binary expansion of a real number `t`:
the `n`-th bit is `⌊t * 2^{n+1}⌋₊ % 2 == 1`. -/
noncomputable def binExpand (t : ℝ) (n : ℕ) : Bool :=
  decide (⌊t * (2 : ℝ) ^ (n + 1)⌋₊ % 2 = 1)

theorem measurable_binExpand : Measurable binExpand := by
  refine measurable_pi_iff.mpr fun n ↦ ?_
  have h1 : Measurable fun t : ℝ ↦ t * (2 : ℝ) ^ (n + 1) :=
    (continuous_id.mul continuous_const).measurable
  have h2 : Measurable fun t : ℝ ↦ ⌊t * (2 : ℝ) ^ (n + 1)⌋₊ :=
    (Monotone.measurable fun _ _ h ↦ Nat.floor_mono h).comp h1
  have h3 : Measurable fun k : ℕ ↦ decide (k % 2 = 1) := measurable_of_countable _
  exact h3.comp h2

theorem binExpand_binReal {α : Cantor} (hinf : ∀ N, ∃ k ≥ N, α k = false) :
    binExpand (binReal α) = α := by
  ext n
  have hsplit := binReal_split α (n + 1)
  have hmul : binReal α * (2 : ℝ) ^ (n + 1) =
      (∑ i ∈ Finset.range (n + 1), (if α i then (1 : ℕ) else 0) * 2 ^ (n - i) : ℕ) +
      binReal (fun j ↦ α (n + 1 + j)) := by
    rw [hsplit, add_mul, div_mul_cancel₀ _ (by positivity)]
    congr 1
    rw [Finset.sum_mul]
    simp only [Nat.cast_sum, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
    refine Finset.sum_congr rfl fun i hi ↦ ?_
    have hi' : i ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    have hpow : (2 : ℝ) ^ (n + 1) = (2 : ℝ) ^ (i + 1) * (2 : ℝ) ^ (n - i) := by
      rw [← pow_add]; congr 1; omega
    rw [hpow, div_mul_eq_mul_div, mul_comm ((2 : ℝ) ^ (i + 1)), ← mul_assoc,
      mul_div_cancel_right₀ _ (by positivity)]
    split_ifs <;> simp
  set N : ℕ := ∑ i ∈ Finset.range (n + 1), (if α i then 1 else 0) * 2 ^ (n - i)
  have hr0 : 0 ≤ binReal (fun j ↦ α (n + 1 + j)) := binReal_nonneg _
  have hr1 : binReal (fun j ↦ α (n + 1 + j)) < 1 := by
    obtain ⟨k, hk, hkf⟩ := hinf (n + 1)
    exact binReal_lt_one_of_exists_false ⟨k - (n + 1), by
      have : n + 1 + (k - (n + 1)) = k := by omega
      rwa [this]⟩
  have hfl : ⌊binReal α * (2 : ℝ) ^ (n + 1)⌋₊ = N := by
    rw [hmul, Nat.floor_eq_iff (by positivity)]
    exact ⟨by linarith, by linarith⟩
  have hNmod : N % 2 = if α n then 1 else 0 := by
    have hNsplit : N = (∑ i ∈ Finset.range n, (if α i then 1 else 0) * 2 ^ (n - i)) +
        (if α n then 1 else 0) := by
      simp only [N, Finset.sum_range_succ, Nat.sub_self, pow_zero, mul_one]
    have heven : 2 ∣ ∑ i ∈ Finset.range n, (if α i then 1 else 0) * 2 ^ (n - i) := by
      refine Finset.dvd_sum fun i hi ↦ ?_
      have hi' : i < n := Finset.mem_range.mp hi
      have hpos : 1 ≤ n - i := by omega
      have : 2 ∣ 2 ^ (n - i) := dvd_pow_self 2 (by omega)
      exact dvd_mul_of_dvd_right this _
    obtain ⟨q, hq⟩ := heven
    rw [hNsplit, hq]
    cases α n <;> simp [Nat.add_mod]
  simp only [binExpand, hfl, hNmod]
  cases α n <;> simp

theorem irrational_binReal {α : Cantor}
    (htrue : ∀ N, ∃ k ≥ N, α k = true)
    (hzeros : ∀ M N, ∃ k ≥ N, ∀ j < M, α (k + j) = false) :
    Irrational (binReal α) := by
  intro ⟨q, hq⟩
  -- Pick `M` with `2^M > q.den`.
  obtain ⟨M, hM⟩ := exists_nat_gt (q.den : ℝ)
  have h2M : (q.den : ℝ) < (2 : ℝ) ^ M := hM.trans (by exact_mod_cast Nat.lt_two_pow_self)
  obtain ⟨k, _, hblk⟩ := hzeros (M + 1) 0
  let tail : Cantor := fun j ↦ α (k + j)
  have htail_pos : 0 < binReal tail := by
    obtain ⟨m, hm, hmt⟩ := htrue k
    exact binReal_pos_of_exists_true ⟨m - k, by
      change α (k + (m - k)) = true
      have : k + (m - k) = m := by omega
      rwa [this]⟩
  have htail_le : binReal tail ≤ 1 / (2 : ℝ) ^ (M + 1) := by
    have hsplit := binReal_split tail (M + 1)
    have hzero : ∑ i ∈ Finset.range (M + 1),
        (if tail i then (1 : ℝ) else 0) / (2 : ℝ) ^ (i + 1) = 0 := by
      refine Finset.sum_eq_zero fun i hi ↦ ?_
      simp only [hblk i (Finset.mem_range.mp hi), Bool.false_eq_true, ↓reduceIte, zero_div, tail]
    rw [hsplit, hzero, zero_add]
    exact div_le_div_of_nonneg_right (binReal_le_one _) (by positivity)
  have htail_lt : binReal tail * (q.den : ℝ) < 1 := by
    have hden_pos : (0 : ℝ) < q.den := by exact_mod_cast q.pos
    have hpow : (2 : ℝ) ^ (M + 1) = (2 : ℝ) ^ M * 2 := pow_succ _ _
    have h1 : binReal tail * (q.den : ℝ) ≤ (q.den : ℝ) / (2 : ℝ) ^ (M + 1) := by
      calc binReal tail * (q.den : ℝ)
          ≤ (1 / (2 : ℝ) ^ (M + 1)) * (q.den : ℝ) :=
            mul_le_mul_of_nonneg_right htail_le hden_pos.le
        _ = (q.den : ℝ) / (2 : ℝ) ^ (M + 1) := by ring
    have h2 : (q.den : ℝ) / (2 : ℝ) ^ (M + 1) < 1 := by
      rw [div_lt_one (by positivity), hpow]
      linarith
    exact lt_of_le_of_lt h1 h2
  -- On the other hand, `binReal tail * q.den` is an integer!
  have hsplit := binReal_split α k
  set S : ℕ := ∑ i ∈ Finset.range k, (if α i then 1 else 0) * 2 ^ (k - 1 - i)
  have hmul : binReal α * (2 : ℝ) ^ k = (S : ℝ) + binReal tail := by
    rw [hsplit, add_mul, div_mul_cancel₀ _ (by positivity)]
    congr 1
    rw [Finset.sum_mul]
    simp only [S, Nat.cast_sum, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
    refine Finset.sum_congr rfl fun i hi ↦ ?_
    have hi' : i < k := Finset.mem_range.mp hi
    have hpow : (2 : ℝ) ^ k = (2 : ℝ) ^ (i + 1) * (2 : ℝ) ^ (k - 1 - i) := by
      rw [← pow_add]; congr 1; omega
    rw [hpow, div_mul_eq_mul_div, mul_comm ((2 : ℝ) ^ (i + 1)), ← mul_assoc,
      mul_div_cancel_right₀ _ (by positivity)]
    split_ifs <;> simp
  have hqval : (q : ℝ) * (q.den : ℝ) = (q.num : ℝ) := by
    rw [Rat.cast_def, div_mul_cancel₀ _ (by exact_mod_cast q.den_nz)]
  have hint : binReal tail * (q.den : ℝ) =
      ((q.num * (2 : ℤ) ^ k - (S : ℤ) * (q.den : ℤ) : ℤ) : ℝ) := by
    have h1 : binReal tail = (q : ℝ) * (2 : ℝ) ^ k - (S : ℝ) := by
      rw [hq]; linarith [hmul]
    rw [h1, sub_mul, mul_right_comm, hqval]
    push_cast
    ring
  set z : ℤ := q.num * (2 : ℤ) ^ k - (S : ℤ) * (q.den : ℤ)
  have hz0 : (0 : ℝ) < (z : ℝ) := hint ▸ mul_pos htail_pos (by exact_mod_cast q.pos)
  have hz1 : (z : ℝ) < 1 := hint ▸ htail_lt
  have hz_pos : (0 : ℤ) < z := by exact_mod_cast hz0
  have hz_lt : z < 1 := by exact_mod_cast hz1
  omega

/-! ### The sets `Q_w` and the Red/Blue coloring dichotomy -/

/-- Decidable check that a binary word `v` contains no adjacent `true, true` (`11`). -/
def hasNo11 : List Bool → Bool
  | [] => true
  | [_] => true
  | true :: true :: _ => false
  | _ :: b :: t => hasNo11 (b :: t)

theorem hasNo11_iff (v : List Bool) :
    hasNo11 v = true ↔ ∀ i (hi : i + 1 < v.length), ¬(v[i] = true ∧ v[i + 1] = true) := by
  induction v with
  | nil => simp only [hasNo11, List.length_nil, not_lt_zero, not_and, Bool.not_eq_true,
      IsEmpty.forall_iff, implies_true]
  | cons a t ih =>
    cases t with
    | nil => simp only [hasNo11, List.length_cons, List.length_nil, zero_add, Order.lt_one_iff,
        Nat.add_eq_zero_iff, one_ne_zero, and_false, List.getElem_singleton,
        List.getElem_cons_succ, not_and, Bool.not_eq_true, IsEmpty.forall_iff, implies_true]
    | cons b u =>
      cases a <;> cases b
      · simp only [hasNo11, ih]
        constructor
        · intro h i hi
          cases i with
          | zero => simp only [List.getElem_cons_zero, Bool.false_eq_true, zero_add,
              List.getElem_cons_succ, and_self, not_false_eq_true]
          | succ j => exact h j (by simpa using hi)
        · intro h j hj
          exact h (j + 1) (by simpa using hj)
      · simp only [hasNo11, ih]
        constructor
        · intro h i hi
          cases i with
          | zero => simp only [List.getElem_cons_zero, Bool.false_eq_true, zero_add,
              List.getElem_cons_succ, and_true, not_false_eq_true]
          | succ j => exact h j (by simpa using hi)
        · intro h j hj
          exact h (j + 1) (by simpa using hj)
      · simp only [hasNo11, ih]
        constructor
        · intro h i hi
          cases i with
          | zero => simp only [List.getElem_cons_zero, zero_add, List.getElem_cons_succ,
              Bool.false_eq_true, and_false, not_false_eq_true]
          | succ j => exact h j (by simpa using hi)
        · intro h j hj
          exact h (j + 1) (by simpa using hj)
      · simp only [hasNo11, Bool.false_eq_true, false_iff, not_forall, not_not]
        exact ⟨0, by simp, rfl, rfl⟩

theorem hasNo11_append_false_append {u v : List Bool}
    (hu : hasNo11 u = true) (hv : hasNo11 v = true) :
    hasNo11 (u ++ [false] ++ v) = true := by
  rw [hasNo11_iff] at hu hv ⊢
  intro i hi
  simp only [List.append_assoc, List.cons_append, List.nil_append, List.length_append,
    List.length_cons] at hi ⊢
  by_cases h1 : i + 1 < u.length
  · rw [List.getElem_append_left (by omega), List.getElem_append_left h1]
    exact hu i h1
  · by_cases h2 : i = u.length
    · subst h2
      rw [List.getElem_append_right (le_refl _)]
      simp only [tsub_self, List.getElem_cons_zero, Bool.false_eq_true, le_add_iff_nonneg_right,
          zero_le, List.getElem_append_right, add_tsub_cancel_left, List.getElem_cons_succ,
          false_and, not_false_eq_true]
    · by_cases h3 : i + 1 = u.length
      · rw [List.getElem_append_left (by omega), List.getElem_append_right (by omega)]
        simp only [h3, tsub_self, List.getElem_cons_zero, Bool.false_eq_true, and_false,
            not_false_eq_true]
      · have hgt : u.length < i := by omega
        rw [List.getElem_append_right (by omega), List.getElem_append_right (by omega)]
        have hlen_fv : (false :: v).length = v.length + 1 := rfl
        have hget1 : (false :: v)[i - u.length]'(by omega) = v[i - u.length - 1]'(by omega) := by
          rw [← List.getElem_cons_succ (a := false) (as := v) (i := i - u.length - 1) (by omega)]
          congr 1; omega
        have hget2 : (false :: v)[i + 1 - u.length]'(by omega) =
            v[i - u.length - 1 + 1]'(by omega) := by
          rw [← List.getElem_cons_succ (a := false) (as := v)
            (i := i - u.length - 1 + 1) (by omega)]
          congr 1; omega
        rw [hget1, hget2]
        exact hv (i - u.length - 1) (by omega)

theorem hasNo11_replicate_false (m : ℕ) : hasNo11 (List.replicate m false) = true := by
  rw [hasNo11_iff]
  intro i hi
  simp only [List.getElem_replicate, Bool.false_eq_true, and_self, not_false_eq_true]

/-- The set `Q_w ⊆ Dyadic` of heights of the form `0.(w ++ [false] ++ v)` with `hasNo11 v`
and at least one `true` bit. -/
def QSet (w : List Bool) : Set ℝ :=
  {q | ∃ v : List Bool, hasNo11 v = true ∧ true ∈ w ++ [false] ++ v ∧
    binVal (w ++ [false] ++ v) = q}

/-- A coloring `c : ℕ → Bool` of `D` is in the *red case* if every cylinder `V` and every
word `w` admit a red (`true`) marked point in `cylinder V × Q_w`. -/
def IsRedColoring (c : ℕ → Bool) : Prop :=
  ∀ (V w : List Bool), ∃ n : ℕ,
    pickPt n ∈ cylinder V ∧ (markedHeight n).val ∈ QSet w ∧ c n = true

theorem measurableSet_isRedColoring : MeasurableSet {c : ℕ → Bool | IsRedColoring c} := by
  have hEq : {c : ℕ → Bool | IsRedColoring c} =
      ⋂ (V : List Bool) (w : List Bool),
        ⋃ (n : ℕ) (_ : pickPt n ∈ cylinder V ∧ (markedHeight n).val ∈ QSet w),
          {c : ℕ → Bool | c n = true} := by
    ext c
    simp only [IsRedColoring, mem_ofPred_eq, mem_iInter, mem_iUnion, exists_prop, and_assoc]
  rw [hEq]
  refine MeasurableSet.iInter fun V ↦ MeasurableSet.iInter fun w ↦
    MeasurableSet.iUnion fun n ↦ MeasurableSet.iUnion fun _ ↦ ?_
  exact (measurableSet_singleton true).preimage (measurable_pi_apply n)

/-- Fixed enumeration of `List Bool` for deterministic least-witness selection. -/
noncomputable def enumWord : ℕ → List Bool :=
  (exists_surjective_nat (List Bool)).choose

theorem enumWord_surjective : Function.Surjective enumWord :=
  (exists_surjective_nat (List Bool)).choose_spec

/-- Fixed enumeration of `List Bool × List Bool` for deterministic blue-case selection. -/
noncomputable def enumWordPair : ℕ → List Bool × List Bool :=
  (exists_surjective_nat (List Bool × List Bool)).choose

theorem enumWordPair_surjective : Function.Surjective enumWordPair :=
  (exists_surjective_nat (List Bool × List Bool)).choose_spec

/-- Predicate that pair index `k` witnesses failure of the red condition for `c`. -/
def isBluePairAt (c : ℕ → Bool) (k : ℕ) : Prop :=
  let (V, w) := enumWordPair k
  ∀ n : ℕ, pickPt n ∈ cylinder V → (markedHeight n).val ∈ QSet w → c n = false

theorem measurableSet_isBluePairAt (k : ℕ) :
    MeasurableSet {c : ℕ → Bool | isBluePairAt c k} := by
  have hEq : {c : ℕ → Bool | isBluePairAt c k} =
      ⋂ (n : ℕ) (_ : pickPt n ∈ cylinder (enumWordPair k).1 ∧
          (markedHeight n).val ∈ QSet (enumWordPair k).2),
        {c : ℕ → Bool | c n = false} := by
    ext c
    simp only [isBluePairAt, mem_ofPred_eq, mem_iInter, and_imp]
  rw [hEq]
  refine MeasurableSet.iInter fun n ↦ MeasurableSet.iInter fun _ ↦ ?_
  exact (measurableSet_singleton false).preimage (measurable_pi_apply n)

theorem exists_isBluePairAt {c : ℕ → Bool} (h : ¬IsRedColoring c) :
    ∃ k : ℕ, isBluePairAt c k := by
  simp only [IsRedColoring, not_forall, not_exists, not_and] at h
  obtain ⟨V, w, hVw⟩ := h
  obtain ⟨k, hk⟩ := enumWordPair_surjective (V, w)
  refine ⟨k, ?_⟩
  simp only [isBluePairAt, hk]
  intro n h1 h2
  have := hVw n h1 h2
  cases hc : c n
  · rfl
  · exact absurd hc this

/-- In the blue case, the least index `k` witnessing failure of the red condition;
in the red case, `0` (unused). -/
noncomputable def bluePairIdx (c : ℕ → Bool) : ℕ :=
  open Classical in
  if h : ¬IsRedColoring c then Nat.find (exists_isBluePairAt h) else 0

theorem measurable_bluePairIdx : Measurable bluePairIdx := by
  classical
  refine measurable_of_preimage_singleton fun k ↦ ?_
  by_cases hk : k = 0
  · subst hk
    have hEq : bluePairIdx ⁻¹' {0} =
        {c | IsRedColoring c} ∪ ({c | ¬IsRedColoring c} ∩ {c | isBluePairAt c 0}) := by
      ext c
      simp only [mem_preimage, mem_singleton_iff, mem_union, mem_inter_iff, mem_ofPred_eq,
        bluePairIdx]
      split_ifs with h
      · simp only [h, not_true_eq_false, false_and, or_false]
      · simp only [Nat.find_eq_zero, h, not_false_eq_true, true_and, false_or]
    rw [hEq]
    exact measurableSet_isRedColoring.union
      (measurableSet_isRedColoring.compl.inter (measurableSet_isBluePairAt 0))
  · have hEq : bluePairIdx ⁻¹' {k} =
        {c | ¬IsRedColoring c} ∩ {c | isBluePairAt c k} ∩
          ⋂ j ∈ Finset.range k, {c | ¬isBluePairAt c j} := by
      ext c
      simp only [mem_preimage, mem_singleton_iff, mem_inter_iff, mem_iInter, Finset.mem_range,
        mem_ofPred_eq, bluePairIdx]
      split_ifs with h
      · simp only [Ne.symm hk, h, not_true_eq_false, false_and]
      · rw [Nat.find_eq_iff]
        exact ⟨fun ⟨h1, h2⟩ ↦ ⟨⟨h, h1⟩, h2⟩, fun ⟨⟨_, h1⟩, h2⟩ ↦ ⟨h1, h2⟩⟩
    rw [hEq]
    exact (measurableSet_isRedColoring.compl.inter (measurableSet_isBluePairAt k)).inter
      (MeasurableSet.biInter (Set.to_countable _) fun j _ ↦
        (measurableSet_isBluePairAt j).compl)

/-! ### Partitioning a cylinder minus a point into child cylinders -/

theorem cylinder_subset_of_prefix {u v : List Bool} (h : u <+: v) :
    cylinder v ⊆ cylinder u := by
  obtain ⟨t, rfl⟩ := h
  intro y hy
  rw [mem_cylinder_iff] at hy ⊢
  intro k hk
  have h1 := hy k (by rw [List.length_append]; omega)
  rwa [List.getElem_append_left hk] at h1

/-- The `i`-th child cylinder of `V` relative to `x ∈ cylinder V`:
agrees with `x` on coordinates `< V.length + i` and flips coordinate `V.length + i`. -/
def childCyl (V : List Bool) (x : Cantor) (i : ℕ) : List Bool :=
  V ++ (List.ofFn fun j : Fin i ↦ x (V.length + j.val)) ++ [!x (V.length + i)]

theorem length_childCyl (V : List Bool) (x : Cantor) (i : ℕ) :
    (childCyl V x i).length = V.length + i + 1 := by
  simp [childCyl]; omega

theorem prefix_childCyl (V : List Bool) (x : Cantor) (i : ℕ) :
    V <+: childCyl V x i := by
  rw [childCyl, List.append_assoc]
  exact List.prefix_append V _

theorem cylinder_childCyl_subset (V : List Bool) (x : Cantor) (i : ℕ) :
    cylinder (childCyl V x i) ⊆ cylinder V :=
  cylinder_subset_of_prefix (prefix_childCyl V x i)

theorem mem_cylinder_childCyl_iff {V : List Bool} {x y : Cantor} {i : ℕ} :
    y ∈ cylinder (childCyl V x i) ↔
      y ∈ cylinder V ∧ (∀ j < i, y (V.length + j) = x (V.length + j)) ∧
        y (V.length + i) = !x (V.length + i) := by
  constructor
  · intro hy
    refine ⟨cylinder_childCyl_subset V x i hy, fun j hj ↦ ?_, ?_⟩
    · have hk : V.length + j < (childCyl V x i).length := by rw [length_childCyl]; omega
      have h1 : y (V.length + j) = (childCyl V x i)[V.length + j]'hk :=
        mem_cylinder_iff.mp hy _ hk
      have h2 : (childCyl V x i)[V.length + j]'hk = x (V.length + j) := by
        simp only [childCyl]
        rw [List.getElem_append_left (by simp; omega),
          List.getElem_append_right (Nat.le_add_right _ _)]
        simp only [add_tsub_cancel_left, List.getElem_ofFn]
      rwa [h2] at h1
    · have hk : V.length + i < (childCyl V x i).length := by rw [length_childCyl]; omega
      have h1 : y (V.length + i) = (childCyl V x i)[V.length + i]'hk :=
        mem_cylinder_iff.mp hy _ hk
      have h2 : (childCyl V x i)[V.length + i]'hk = !x (V.length + i) := by
        simp only [childCyl]
        rw [List.getElem_append_right (by simp)]
        simp only [List.length_append, List.length_ofFn, tsub_self, List.getElem_cons_zero]
      rwa [h2] at h1
  · rintro ⟨hyV, hagree, hflip⟩
    rw [mem_cylinder_iff]
    intro k hk
    have hklen : k < V.length + i + 1 := by rwa [length_childCyl] at hk
    by_cases h1 : k < V.length
    · have hget : (childCyl V x i)[k]'hk = V[k]'h1 := by
        simp only [childCyl, List.append_assoc]
        rw [List.getElem_append_left h1]
      rw [hget]
      exact mem_cylinder_iff.mp hyV k h1
    · by_cases h2 : k < V.length + i
      · have hj : k - V.length < i := by omega
        have hget : (childCyl V x i)[k]'hk = x (V.length + (k - V.length)) := by
          simp only [childCyl]
          rw [List.getElem_append_left (by simp only [List.length_append, List.length_ofFn]; omega),
            List.getElem_append_right (by omega)]
          simp only [List.getElem_ofFn]
        rw [hget, ← hagree (k - V.length) hj, Nat.add_sub_cancel' (by omega)]
      · have heq : k = V.length + i := by omega
        subst heq
        have hget : (childCyl V x i)[V.length + i]'hk = !x (V.length + i) := by
          simp only [childCyl]
          rw [List.getElem_append_right (by simp)]
          simp only [List.length_append, List.length_ofFn, tsub_self, List.getElem_cons_zero]
        rw [hget]
        exact hflip

theorem not_mem_childCyl (V : List Bool) (x : Cantor) (i : ℕ) :
    x ∉ cylinder (childCyl V x i) := by
  intro hx
  have hflip := (mem_cylinder_childCyl_iff.mp hx).2.2
  cases h : x (V.length + i) <;> simp [h] at hflip

theorem childCyl_disjoint {V : List Bool} {x : Cantor} {i j : ℕ} (hij : i ≠ j) :
    Disjoint (cylinder (childCyl V x i)) (cylinder (childCyl V x j)) := by
  rw [Set.disjoint_left]
  intro y hyi hyj
  obtain ⟨_, hai, hfi⟩ := mem_cylinder_childCyl_iff.mp hyi
  obtain ⟨_, haj, hfj⟩ := mem_cylinder_childCyl_iff.mp hyj
  rcases lt_or_gt_of_ne hij with hlt | hgt
  · have h1 := haj i hlt
    rw [hfi] at h1
    cases h : x (V.length + i) <;> simp [h] at h1
  · have h1 := hai j hgt
    rw [hfj] at h1
    cases h : x (V.length + j) <;> simp [h] at h1

theorem exists_childCyl_of_ne {V : List Bool} {x y : Cantor}
    (hx : x ∈ cylinder V) (hy : y ∈ cylinder V) (hne : y ≠ x) :
    ∃ i : ℕ, y ∈ cylinder (childCyl V x i) := by
  have hex : ∃ k : ℕ, y (V.length + k) ≠ x (V.length + k) := by
    by_contra hall
    push Not at hall
    apply hne
    ext k
    by_cases hk : k < V.length
    · rw [hy ⟨k, hk⟩, hx ⟨k, hk⟩]
    · have := hall (k - V.length)
      rwa [Nat.add_sub_cancel' (by omega)] at this
  open Classical in
  let i := Nat.find hex
  refine ⟨i, mem_cylinder_childCyl_iff.mpr ⟨hy, fun j hj ↦ ?_, ?_⟩⟩
  · by_contra hne'
    exact Nat.find_min hex hj hne'
  · have hne' : y (V.length + i) ≠ x (V.length + i) := Nat.find_spec hex
    cases h1 : x (V.length + i) <;> cases h2 : y (V.length + i) <;> simp_all

/-! ### Trailing zeros helper for the blue case -/

/-- Number of trailing `false`s at the end of a binary word `s`. -/
def trailingZeros : List Bool → ℕ
  | [] => 0
  | b :: s =>
    if s.all (· == false) then
      (if b then 0 else 1) + s.length
    else
      trailingZeros s

theorem trailingZeros_append_false (s : List Bool) :
    trailingZeros (s ++ [false]) = trailingZeros s + 1 := by
  induction s with
  | nil => simp only [List.nil_append, trailingZeros, beq_false, List.all_nil, ↓reduceIte,
      Bool.false_eq_true, List.length_nil, add_zero, zero_add]
  | cons b s ih =>
    simp only [List.cons_append, trailingZeros, List.all_append, List.all_cons, List.all_nil,
      beq_self_eq_true, Bool.and_true, List.length_append, List.length_singleton]
    split_ifs <;> omega

theorem trailingZeros_append_true_false (s : List Bool) :
    trailingZeros (s ++ [true, false]) = 1 := by
  induction s with
  | nil => simp only [List.nil_append, trailingZeros, beq_false, List.all_cons, Bool.not_false,
      List.all_nil, Bool.and_self, ↓reduceIte, List.length_cons, List.length_nil, zero_add]
  | cons b s ih =>
    have hnot : (s ++ [true, false]).all (· == false) = false := by
      simp only [beq_false, List.all_append, List.all_cons, Bool.not_true, Bool.not_false,
          List.all_nil, Bool.and_self, Bool.and_true, Bool.and_false]
    simp only [List.cons_append, trailingZeros, hnot, Bool.false_eq_true, ↓reduceIte]
    exact ih

theorem trailingZeros_append_replicate_false (s : List Bool) (m : ℕ) :
    trailingZeros (s ++ List.replicate m false) = trailingZeros s + m := by
  induction m with
  | zero => simp only [List.replicate_zero, List.append_nil, add_zero]
  | succ m ih =>
    rw [List.replicate_succ', ← List.append_assoc, trailingZeros_append_false, ih]
    omega

/-- Index of the last `true` in a word `s` (returns `0` if `s` has no `true`). -/
def lastTrueIdx (s : List Bool) : ℕ :=
  s.length - trailingZeros s - 1

theorem trailingZeros_lt_length_of_mem_true {s : List Bool} (h : true ∈ s) :
    trailingZeros s < s.length := by
  induction s with
  | nil => simp only [List.not_mem_nil] at h
  | cons b s ih =>
    simp only [trailingZeros, List.length_cons]
    split_ifs with hall hb
    · omega
    · cases b with
      | true => exact absurd rfl hb
      | false =>
        rcases List.mem_cons.mp h with hcontra | hs
        · exact absurd hcontra (by decide)
        · have := List.all_eq_true.mp hall true hs
          simp only [beq_false, Bool.not_true, Bool.false_eq_true] at this
    · have hs : true ∈ s := by
        by_contra hnot
        have : s.all (· == false) = true := by
          rw [List.all_eq_true]
          intro x hx
          cases x with
          | false => rfl
          | true => exact absurd hx hnot
        exact hall this
      have := ih hs
      omega

theorem getElem_lastTrueIdx {s : List Bool} (h : true ∈ s) :
    s[lastTrueIdx s]'(by
      have := trailingZeros_lt_length_of_mem_true h; unfold lastTrueIdx; omega) = true := by
  induction s with
  | nil => simp only [List.not_mem_nil] at h
  | cons b s ih =>
    by_cases hs : true ∈ s
    · have hnot : s.all (· == false) = false := by
        cases h' : s.all (· == false)
        · rfl
        · have := List.all_eq_true.mp h' true hs; simp only [beq_false, Bool.not_true,
            Bool.false_eq_true] at this
      have htz : trailingZeros (b :: s) = trailingZeros s := by
        simp only [trailingZeros, hnot, Bool.false_eq_true, ↓reduceIte]
      have hlt := trailingZeros_lt_length_of_mem_true hs
      have hidx : lastTrueIdx (b :: s) = lastTrueIdx s + 1 := by
        simp only [lastTrueIdx, List.length_cons, htz]
        omega
      simp only [hidx, List.getElem_cons_succ]
      exact ih hs
    · rcases List.mem_cons.mp h with rfl | hcontra
      · have hall : s.all (· == false) = true := by
          rw [List.all_eq_true]
          intro x hx
          cases x with
          | false => rfl
          | true => exact absurd hx hs
        have htz : trailingZeros (true :: s) = s.length := by
          simp only [trailingZeros, hall, ↓reduceIte, zero_add]
        have hidx : lastTrueIdx (true :: s) = 0 := by
          simp only [lastTrueIdx, List.length_cons, htz, add_tsub_cancel_left, tsub_self]
        simp only [hidx, List.getElem_cons_zero]
      · exact absurd hcontra hs

theorem getElem_gt_lastTrueIdx {s : List Bool} (h : true ∈ s) {j : ℕ}
    (hj1 : lastTrueIdx s < j) (hj2 : j < s.length) :
    s[j]'hj2 = false := by
  induction s generalizing j with
  | nil => simp only [List.not_mem_nil] at h
  | cons b s ih =>
    by_cases hs : true ∈ s
    · have hnot : s.all (· == false) = false := by
        cases h' : s.all (· == false)
        · rfl
        · have := List.all_eq_true.mp h' true hs; simp only [beq_false, Bool.not_true,
            Bool.false_eq_true] at this
      have htz : trailingZeros (b :: s) = trailingZeros s := by
        simp only [trailingZeros, hnot, Bool.false_eq_true, ↓reduceIte]
      have hlt := trailingZeros_lt_length_of_mem_true hs
      have hidx : lastTrueIdx (b :: s) = lastTrueIdx s + 1 := by
        simp only [lastTrueIdx, List.length_cons, htz]
        omega
      cases j with
      | zero => omega
      | succ j' =>
        simp only [List.getElem_cons_succ]
        exact ih hs (by omega) (by simpa using hj2)
    · rcases List.mem_cons.mp h with rfl | hcontra
      · cases j with
        | zero =>
          have hall : s.all (· == false) = true := by
            rw [List.all_eq_true]
            intro x hx
            cases x with
            | false => rfl
            | true => exact absurd hx hs
          have htz : trailingZeros (true :: s) = s.length := by
            simp only [trailingZeros, hall, ↓reduceIte, zero_add]
          have hidx : lastTrueIdx (true :: s) = 0 := by
            simp only [lastTrueIdx, List.length_cons, htz, add_tsub_cancel_left, tsub_self]
          omega
        | succ j' =>
          simp only [List.getElem_cons_succ]
          cases hx : s[j']'(by simpa using hj2)
          · rfl
          · exact absurd (hx ▸ List.getElem_mem _) hs
      · exact absurd hcontra hs

/-! ### The recursive node tree for `codePair a c` -/

/-- Data stored at each node of the coding tree:
`(cylinder word, marked-point index, binary prefix ending in false)`. -/
abbrev NodeData := List Bool × ℕ × List Bool

/-- Fixed root prefixes in the red case:
`[false, true, false]` for `side = false` (value in `[1/4, 5/16]`) and
`[true, false, false]` for `side = true` (value in `[1/2, 9/16]`). -/
def redRootPref (side : Bool) : List Bool :=
  if side then [true, false, false] else [false, true, false]

/-- Fixed root prefixes in the blue case given `w`:
`w ++ [false, false, false, true, false, false]` for `side = false`, and
`w ++ [false, true, false, false]` for `side = true`. -/
def blueRootPref (w : List Bool) (side : Bool) : List Bool :=
  if side then w ++ [false, true, false, false]
  else w ++ [false, false, false, true, false, false]

/-- Red-case step selector: given `(V, w, c)`, pick the least pair `(n, vIdx)` (encoded via
`Nat.pair`) such that `pickPt n ∈ cylinder V`, `c n = true`, `hasNo11 (enumWord vIdx)`,
and `binVal (w ++ [false] ++ enumWord vIdx) = (markedHeight n).val`. -/
def isValidRedChoice (V w : List Bool) (c : ℕ → Bool) (code : ℕ) : Prop :=
  let n := (Nat.unpair code).1
  let v := enumWord (Nat.unpair code).2
  pickPt n ∈ cylinder V ∧ c n = true ∧ hasNo11 v = true ∧
    binVal (w ++ [false] ++ v) = (markedHeight n).val

theorem measurableSet_isValidRedChoice (V w : List Bool) (code : ℕ) :
    MeasurableSet {c : ℕ → Bool | isValidRedChoice V w c code} := by
  let n := (Nat.unpair code).1
  let v := enumWord (Nat.unpair code).2
  by_cases h : pickPt n ∈ cylinder V ∧ hasNo11 v = true ∧
      binVal (w ++ [false] ++ v) = (markedHeight n).val
  · have hEq : {c : ℕ → Bool | isValidRedChoice V w c code} = {c : ℕ → Bool | c n = true} := by
      ext c
      exact ⟨fun hc ↦ hc.2.1, fun hc ↦ ⟨h.1, hc, h.2.1, h.2.2⟩⟩
    rw [hEq]
    exact (measurableSet_singleton true).preimage (measurable_pi_apply n)
  · have hEq : {c : ℕ → Bool | isValidRedChoice V w c code} = ∅ := by
      ext c
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, isValidRedChoice]
      intro ⟨h1, _, h3, h4⟩
      exact h ⟨h1, h3, h4⟩
    rw [hEq]
    exact MeasurableSet.empty

theorem exists_isValidRedChoice {V w : List Bool} {c : ℕ → Bool} (hred : IsRedColoring c) :
    ∃ code : ℕ, isValidRedChoice V w c code := by
  obtain ⟨n, hnV, ⟨v, hv11, _, hvEq⟩, hcn⟩ := hred V w
  obtain ⟨vIdx, hvIdx⟩ := enumWord_surjective v
  refine ⟨Nat.pair n vIdx, ?_⟩
  simp only [isValidRedChoice, Nat.unpair_pair, hvIdx]
  exact ⟨hnV, hcn, hv11, hvEq⟩

/-- Deterministic choice of `(ptIdx, fullPref)` in the red case. -/
noncomputable def pickRedStep (V w : List Bool) (c : ℕ → Bool) : ℕ × List Bool :=
  open Classical in
  if h : ∃ code, isValidRedChoice V w c code then
    let code := Nat.find h
    let n := (Nat.unpair code).1
    let v := enumWord (Nat.unpair code).2
    (n, w ++ [false] ++ v ++ [false])
  else (0, w ++ [false, false])

theorem measurable_pickRedStep (V w : List Bool) :
    Measurable (pickRedStep V w) := by
  classical
  -- Factors through `code : ℕ`!
  let pickCode : (ℕ → Bool) → Option ℕ := fun c ↦
    open Classical in
    if h : ∃ code, isValidRedChoice V w c code then some (Nat.find h) else none
  have hmeas_code : Measurable pickCode := by
    refine measurable_of_preimage_singleton fun o ↦ ?_
    cases o with
    | none =>
      have hEq : pickCode ⁻¹' {none} = ⋂ code : ℕ, {c | ¬isValidRedChoice V w c code} := by
        ext c
        simp only [pickCode, mem_preimage, mem_singleton_iff, mem_iInter, mem_ofPred_eq]
        split_ifs with h
        · simp only [false_iff, not_forall, Decidable.not_not, h]
        · push Not at h; simp only [h, not_false_eq_true, implies_true]
      rw [hEq]
      exact MeasurableSet.iInter fun code ↦ (measurableSet_isValidRedChoice V w code).compl
    | some k =>
      have hEq : pickCode ⁻¹' {some k} =
          {c | isValidRedChoice V w c k} ∩
            ⋂ j ∈ Finset.range k, {c | ¬isValidRedChoice V w c j} := by
        ext c
        simp only [pickCode, mem_preimage, mem_singleton_iff, mem_inter_iff, mem_iInter,
          Finset.mem_range, mem_ofPred_eq]
        split_ifs with h
        · rw [Option.some.injEq, Nat.find_eq_iff]
        · push Not at h
          simp only [false_iff, not_and]
          intro hk
          exact absurd hk (h k)
      rw [hEq]
      exact (measurableSet_isValidRedChoice V w k).inter
        (MeasurableSet.biInter (Set.to_countable _) fun j _ ↦
          (measurableSet_isValidRedChoice V w j).compl)
  let decode : Option ℕ → ℕ × List Bool
    | some code => ((Nat.unpair code).1, w ++ [false] ++ enumWord (Nat.unpair code).2 ++ [false])
    | none => (0, w ++ [false, false])
  have hEq : pickRedStep V w = decode ∘ pickCode := by
    ext c <;> simp only [pickRedStep, decode, pickCode, Function.comp_apply] <;> split_ifs <;> rfl
  rw [hEq]
  exact (measurable_of_countable decode).comp hmeas_code

/-- Deterministic choice of marked-point index `n` in `cylinder V` at height `binVal s`
(for `true ∈ s`, hence `binVal s ∈ Dyadic`). -/
noncomputable def pickBluePt (V s : List Bool) : ℕ :=
  open Classical in
  if h : ∃ n : ℕ, pickPt n ∈ cylinder V ∧ (markedHeight n).val = binVal s then
    Nat.find h
  else 0

theorem pickBluePt_spec {V s : List Bool} (hs : true ∈ s) :
    pickPt (pickBluePt V s) ∈ cylinder V ∧
      (markedHeight (pickBluePt V s)).val = binVal s := by
  classical
  let q : DyadicPt := ⟨binVal s, binVal_mem_dyadic hs⟩
  have hex : ∃ n : ℕ, pickPt n ∈ cylinder V ∧ (markedHeight n).val = binVal s := by
    obtain ⟨x, hxV, ⟨n, hnq, rfl⟩⟩ :=
      (dense_iff_inter_open.mp (dense_Dq q)) (cylinder V) (isOpen_cylinder V) (nonempty_cylinder V)
    exact ⟨n, hxV, by simp only [markedHeight, hnq, q]⟩
  simp only [pickBluePt, dite_eq_left hex]
  exact Nat.find_spec hex

/-- Build the child node from parent `(V', ptIdx, s)` at depth `n` and child index `i`,
given `bit = a n` and coloring `c` (and whether we are in the red case). -/
noncomputable def childNode (isRed : Bool) (bit : Bool) (c : ℕ → Bool)
    (parent : NodeData) (depth i : ℕ) : NodeData :=
  let (V', ptIdx, s) := parent
  let x := pickPt ptIdx
  let Vchild := childCyl V' x i
  if isRed then
    let prescribed := s ++ List.replicate (depth + i + 2) false ++ [true, true, false, bit, false]
    let (nChild, sChild) := pickRedStep Vchild prescribed c
    (Vchild, nChild, sChild)
  else
    let m0 := depth + i + 2
    let targetParity := if bit then 1 else 0
    let m := if (trailingZeros s + m0) % 2 == targetParity then m0 else m0 + 1
    let sChild := s ++ List.replicate m false ++ [true, false]
    let nChild := pickBluePt Vchild sChild
    (Vchild, nChild, sChild)

/-- Root node of the tree `side : Bool` for `(a, c)`. -/
noncomputable def rootNode (c : ℕ → Bool) (side : Bool) : NodeData :=
  open Classical in
  if IsRedColoring c then
    let w0 := redRootPref side
    let (n0, s0) := pickRedStep [] w0 c
    ([], n0, s0)
  else
    let (U, w) := enumWordPair (bluePairIdx c)
    let s0 := blueRootPref w side
    let n0 := pickBluePt U s0
    (U, n0, s0)

/-- The node data at reverse-path `p : List ℕ` (where `[]` is the root and `i :: p` is the
`i`-th child of `p`). -/
noncomputable def nodeData (a : Cantor) (c : ℕ → Bool) (side : Bool) : List ℕ → NodeData
  | [] => rootNode c side
  | i :: p =>
    open Classical in
    childNode (decide (IsRedColoring c)) (a p.length) c (nodeData a c side p) p.length i

theorem measurable_rootNode (side : Bool) :
    Measurable fun c : ℕ → Bool ↦ rootNode c side := by
  refine measurable_of_preimage_singleton fun d ↦ ?_
  have hred : Measurable fun c : ℕ → Bool ↦
      (([] : List Bool), (pickRedStep [] (redRootPref side) c).1,
        (pickRedStep [] (redRootPref side) c).2) :=
    (measurable_of_countable (fun p : ℕ × List Bool ↦ (([] : List Bool), p.1, p.2))).comp
      (measurable_pickRedStep [] (redRootPref side))
  have hblue : Measurable fun c : ℕ → Bool ↦
      let p := enumWordPair (bluePairIdx c)
      let s0 := blueRootPref p.2 side
      (p.1, pickBluePt p.1 s0, s0) :=
    (measurable_of_countable fun k : ℕ ↦
      let p := enumWordPair k
      let s0 := blueRootPref p.2 side
      (p.1, pickBluePt p.1 s0, s0)).comp measurable_bluePairIdx
  have hEq : (fun c ↦ rootNode c side) ⁻¹' {d} =
      ({c | IsRedColoring c} ∩
        (fun c ↦ (([] : List Bool), (pickRedStep [] (redRootPref side) c).1,
          (pickRedStep [] (redRootPref side) c).2)) ⁻¹' {d}) ∪
      ({c | ¬IsRedColoring c} ∩
        (fun c ↦
          let p := enumWordPair (bluePairIdx c)
          let s0 := blueRootPref p.2 side
          (p.1, pickBluePt p.1 s0, s0)) ⁻¹' {d}) := by
    ext c
    simp only [mem_preimage, mem_singleton_iff, mem_union, mem_inter_iff, mem_ofPred_eq, rootNode]
    split_ifs with h <;> simp [h]
  rw [hEq]
  exact (measurableSet_isRedColoring.inter (hred (measurableSet_singleton d))).union
    (measurableSet_isRedColoring.compl.inter (hblue (measurableSet_singleton d)))

theorem measurable_nodeData (side : Bool) (p : List ℕ) :
    Measurable fun ac : Cantor × (ℕ → Bool) ↦ nodeData ac.1 ac.2 side p := by
  induction p with
  | nil => exact (measurable_rootNode side).comp measurable_snd
  | cons i p ih =>
    refine measurable_of_preimage_singleton fun d ↦ ?_
    -- Split by the countable values of `(decide (IsRedColoring c), a p.length, nodeData p)`.
    let state : Cantor × (ℕ → Bool) → Bool × Bool × NodeData := fun ac ↦
      open Classical in
      (decide (IsRedColoring ac.2), ac.1 p.length, nodeData ac.1 ac.2 side p)
    have hstate : Measurable state := by
      have h1 : Measurable fun ac : Cantor × (ℕ → Bool) ↦
          open Classical in decide (IsRedColoring ac.2) := by
        refine measurable_of_preimage_singleton fun b ↦ ?_
        cases b
        · have : (fun ac : Cantor × (ℕ → Bool) ↦
              open Classical in decide (IsRedColoring ac.2)) ⁻¹' {false} =
              Prod.snd ⁻¹' {c | ¬IsRedColoring c} := by
            ext ac; simp only [mem_preimage, mem_singleton_iff, decide_eq_false_iff_not,
                preimage_ofPred_eq, mem_ofPred_eq]
          rw [this]; exact measurableSet_isRedColoring.compl.preimage measurable_snd
        · have : (fun ac : Cantor × (ℕ → Bool) ↦
              open Classical in decide (IsRedColoring ac.2)) ⁻¹' {true} =
              Prod.snd ⁻¹' {c | IsRedColoring c} := by
            ext ac; simp only [mem_preimage, mem_singleton_iff, decide_eq_true_eq,
                preimage_ofPred_eq, mem_ofPred_eq]
          rw [this]; exact measurableSet_isRedColoring.preimage measurable_snd
      have h2 : Measurable fun ac : Cantor × (ℕ → Bool) ↦ ac.1 p.length :=
        (measurable_pi_apply p.length).comp measurable_fst
      exact h1.prodMk (h2.prodMk ih)
    have hEq : (fun ac : Cantor × (ℕ → Bool) ↦ nodeData ac.1 ac.2 side (i :: p)) ⁻¹' {d} =
        ⋃ (st : Bool × Bool × NodeData),
          (state ⁻¹' {st}) ∩
            (Prod.snd ⁻¹' ((fun c ↦ childNode st.1 st.2.1 c st.2.2 p.length i) ⁻¹' {d})) := by
      ext ac
      simp only [mem_preimage, mem_singleton_iff, mem_iUnion, mem_inter_iff, nodeData, state]
      constructor
      · intro h
        exact ⟨_, rfl, h⟩
      · rintro ⟨st, rfl, h⟩
        exact h
    rw [hEq]
    refine MeasurableSet.iUnion fun st ↦
      (hstate (measurableSet_singleton st)).inter ?_
    -- For fixed `st`, `c ↦ childNode st.1 st.2.1 c st.2.2 p.length i` is measurable!
    have hchild : Measurable fun c : ℕ → Bool ↦ childNode st.1 st.2.1 c st.2.2 p.length i := by
      rcases st with ⟨isRed, bit, V', ptIdx, s⟩
      cases isRed
      · simp only [childNode, Bool.false_eq_true, ↓reduceIte]
        exact measurable_const
      · simp only [childNode, ↓reduceIte]
        exact (measurable_of_countable fun q : ℕ × List Bool ↦
          (childCyl V' (pickPt ptIdx) i, q.1, q.2)).comp
            (measurable_pickRedStep _ _)
    exact (hchild (measurableSet_singleton d)).preimage measurable_snd

/-! ### Invariants of the node tree -/

/-- The base cylinder word `U` of `codePair a c`. -/
noncomputable def baseWord (c : ℕ → Bool) : List Bool :=
  open Classical in
  if IsRedColoring c then [] else (enumWordPair (bluePairIdx c)).1

/-- The chosen color of `codePair a c`: `true` in the red case, `false` in the blue case. -/
noncomputable def chosenColor (c : ℕ → Bool) : Bool :=
  open Classical in
  decide (IsRedColoring c)

theorem nodeData_invariants (a : Cantor) (c : ℕ → Bool) (side : Bool) (p : List ℕ) :
    let (V', ptIdx, s) := nodeData a c side p
    pickPt ptIdx ∈ cylinder V' ∧
    c ptIdx = chosenColor c ∧
    true ∈ s ∧
    s.getLast? = some false ∧
    binVal s = (markedHeight ptIdx).val ∧
    (¬IsRedColoring c →
      let w := (enumWordPair (bluePairIdx c)).2
      ∃ v : List Bool, hasNo11 v = true ∧ s = w ++ [false] ++ v) ∧
    (baseWord c <+: V') ∧
    (baseWord c).length + p.length ≤ V'.length := by
  classical
  induction p with
  | nil =>
    simp only [nodeData, rootNode, chosenColor, baseWord, List.length_nil, add_zero]
    by_cases hred : IsRedColoring c
    · simp only [hred, ↓reduceIte, decide_true]
      have hex := exists_isValidRedChoice (V := []) (w := redRootPref side) hred
      set code := Nat.find hex
      have hspec : isValidRedChoice [] (redRootPref side) c code := Nat.find_spec hex
      have hstep : pickRedStep [] (redRootPref side) c =
          ((Nat.unpair code).1,
            redRootPref side ++ [false] ++ enumWord (Nat.unpair code).2 ++ [false]) := by
        simp only [pickRedStep, List.append_assoc, List.cons_append, List.nil_append,
            dite_eq_left hex, code]
      rw [hstep]
      refine ⟨hspec.1, hspec.2.1, ?_, ?_, ?_, fun h ↦ False.elim (h trivial),
        List.nil_prefix, le_rfl⟩
      · have : true ∈ redRootPref side := by cases side <;> simp [redRootPref]
        simp only [List.append_assoc, List.cons_append, List.nil_append, List.mem_append, this,
            List.mem_cons, Bool.true_eq_false, List.not_mem_nil, or_self, or_false, false_or,
            true_or]
      · simp only [List.append_assoc, List.cons_append, List.nil_append]
        rw [List.getLast?_append_of_ne_nil _ (by simp)]
        rw [List.getLast?_cons_of_ne_nil (by simp)]
        simp only [List.getLast?_append, List.getLast?_singleton, Option.some_or]
      · dsimp only
        rw [show redRootPref side ++ [false] ++ enumWord (Nat.unpair code).2 ++ [false] =
          (redRootPref side ++ [false] ++ enumWord (Nat.unpair code).2) ++ List.replicate 1 false
          from rfl, binVal_append_replicate_false]
        exact hspec.2.2.2
    · simp only [hred, ↓reduceIte, decide_false]
      set k := bluePairIdx c
      set U := (enumWordPair k).1
      set w := (enumWordPair k).2
      have hblue : isBluePairAt c k := by
        simp only [k, bluePairIdx, dite_eq_left hred]
        exact Nat.find_spec (exists_isBluePairAt hred)
      have htrue_s0 : true ∈ blueRootPref w side := by
        cases side <;> simp [blueRootPref]
      have hspec := pickBluePt_spec (V := U) htrue_s0
      have h11 : ∃ v : List Bool, hasNo11 v = true ∧ blueRootPref w side = w ++ [false] ++ v := by
        cases side
        · exact ⟨[false, false, true, false, false], rfl, by simp [blueRootPref]⟩
        · exact ⟨[true, false, false], rfl, by simp [blueRootPref]⟩
      obtain ⟨v, hv11, hveq⟩ := h11
      have hQ : binVal (blueRootPref w side) ∈ QSet w :=
        ⟨v, hv11, hveq ▸ htrue_s0, hveq ▸ rfl⟩
      have hcol : c (pickBluePt U (blueRootPref w side)) = false := by
        apply hblue
        · exact hspec.1
        · rw [hspec.2]; exact hQ
      refine ⟨hspec.1, hcol, htrue_s0, ?_, hspec.2.symm, fun _ ↦ ⟨v, hv11, hveq⟩,
        List.prefix_refl _, le_rfl⟩
      cases side <;> simp [blueRootPref]
  | cons i p ih =>
    rcases hp : nodeData a c side p with ⟨V', ptIdx, s⟩
    rw [hp] at ih
    obtain ⟨hpt, hcol, htrue_s, hlast_s, hval_s, hblue_s, hbase_s, hlen_s⟩ := ih
    simp only [nodeData, hp, childNode, chosenColor, List.length_cons]
    by_cases hred : IsRedColoring c
    · simp only [hred, decide_true, ↓reduceIte]
      set Vchild := childCyl V' (pickPt ptIdx) i
      set prescribed :=
        s ++ List.replicate (p.length + i + 2) false ++ [true, true, false, a p.length, false]
      have hex := exists_isValidRedChoice (V := Vchild) (w := prescribed) hred
      set code := Nat.find hex
      have hspec : isValidRedChoice Vchild prescribed c code := Nat.find_spec hex
      have hstep : pickRedStep Vchild prescribed c =
          ((Nat.unpair code).1,
            prescribed ++ [false] ++ enumWord (Nat.unpair code).2 ++ [false]) := by
        simp [pickRedStep, dite_eq_left hex, code]
      rw [hstep]
      refine ⟨hspec.1, hspec.2.1, ?_, ?_, ?_, fun h ↦ False.elim (h trivial), ?_, ?_⟩
      · simp [prescribed, htrue_s]
      · simp only [List.append_assoc, List.cons_append, List.nil_append]
        rw [List.getLast?_append_of_ne_nil _ (by simp)]
        rw [List.getLast?_cons_of_ne_nil (by simp)]
        simp only [List.getLast?_append, List.getLast?_singleton, Option.some_or]
      · dsimp only
        rw [show prescribed ++ [false] ++ enumWord (Nat.unpair code).2 ++ [false] =
          (prescribed ++ [false] ++ enumWord (Nat.unpair code).2) ++ List.replicate 1 false
          from rfl, binVal_append_replicate_false]
        exact hspec.2.2.2
      · exact hbase_s.trans (prefix_childCyl V' (pickPt ptIdx) i)
      · rw [length_childCyl]; omega
    · simp only [hred, decide_false, Bool.false_eq_true, ↓reduceIte]
      set Vchild := childCyl V' (pickPt ptIdx) i
      set m0 := p.length + i + 2
      set targetParity := if a p.length then 1 else 0
      set m := if (trailingZeros s + m0) % 2 == targetParity then m0 else m0 + 1
      set sChild := s ++ List.replicate m false ++ [true, false]
      have htrue_sc : true ∈ sChild := by simp only [List.append_assoc, List.mem_append,
          List.mem_replicate, ne_eq, Bool.true_eq_false, and_false, List.mem_cons,
          List.not_mem_nil, or_self, or_false, or_true, sChild]
      have hspec := pickBluePt_spec (V := Vchild) htrue_sc
      obtain ⟨v, hv11, hveq⟩ := hblue_s hred
      have hm_ge : 1 ≤ m := by simp only [m, m0]; split_ifs <;> omega
      have h11_sc : ∃ v' : List Bool, hasNo11 v' = true ∧
          sChild = (enumWordPair (bluePairIdx c)).2 ++ [false] ++ v' := by
        refine ⟨v ++ List.replicate m false ++ [true, false], ?_, ?_⟩
        · have hm1 : m = 1 + (m - 1) := by omega
          have hrep : List.replicate m false = [false] ++ List.replicate (m - 1) false := by
            conv_lhs => rw [hm1]
            rw [List.replicate_add]
            rfl
          have hright : hasNo11 (List.replicate (m - 1) false ++ [true, false]) = true := by
            cases hm2 : m - 1 with
            | zero => rfl
            | succ r =>
              rw [List.replicate_succ']
              exact hasNo11_append_false_append (hasNo11_replicate_false r) rfl
          have h1 := hasNo11_append_false_append hv11 hright
          simpa only [hrep, List.cons_append, List.nil_append, List.append_assoc] using h1
        · simp only [List.append_assoc, hveq, List.cons_append, List.nil_append, sChild]
      obtain ⟨v', hv'11, hv'eq⟩ := h11_sc
      have hQ : binVal sChild ∈ QSet (enumWordPair (bluePairIdx c)).2 :=
        ⟨v', hv'11, hv'eq ▸ htrue_sc, hv'eq ▸ rfl⟩
      have hblue : isBluePairAt c (bluePairIdx c) := by
        simp only [bluePairIdx, dite_eq_left hred]
        exact Nat.find_spec (exists_isBluePairAt hred)
      have hbase_child : baseWord c <+: Vchild :=
        hbase_s.trans (prefix_childCyl V' (pickPt ptIdx) i)
      have hVchild_sub : cylinder Vchild ⊆ cylinder (enumWordPair (bluePairIdx c)).1 := by
        have hb : baseWord c = (enumWordPair (bluePairIdx c)).1 := by simp only [baseWord, hred,
            ↓reduceIte]
        exact cylinder_subset_of_prefix (hb ▸ hbase_child)
      have hcol_sc : c (pickBluePt Vchild sChild) = false := by
        apply hblue
        · exact hVchild_sub hspec.1
        · rw [hspec.2]; exact hQ
      refine ⟨hspec.1, hcol_sc, htrue_sc, by simp [sChild], hspec.2.symm,
        fun _ ↦ ⟨v', hv'11, hv'eq⟩, hbase_child, ?_⟩
      rw [length_childCyl]; omega

theorem child_prefix_extends (a : Cantor) (c : ℕ → Bool) (side : Bool) (p : List ℕ) (i : ℕ) :
    (nodeData a c side p).2.2 ++ List.replicate (p.length + i + 2) false <+:
      (nodeData a c side (i :: p)).2.2 := by
  rcases hp : nodeData a c side p with ⟨V', ptIdx, s⟩
  simp only [nodeData, hp, childNode]
  by_cases hred : IsRedColoring c
  · simp only [hred, decide_true, ↓reduceIte]
    set prescribed :=
      s ++ List.replicate (p.length + i + 2) false ++ [true, true, false, a p.length, false]
    have hex := exists_isValidRedChoice (V := childCyl V' (pickPt ptIdx) i) (w := prescribed) hred
    simp only [pickRedStep, dite_eq_left hex]
    simp only [prescribed, List.append_assoc]
    rw [← List.append_assoc s]
    exact List.prefix_append _ _
  · simp only [hred, decide_false, Bool.false_eq_true, ↓reduceIte]
    set m0 := p.length + i + 2
    set targetParity := if a p.length then 1 else 0
    set m := if (trailingZeros s + m0) % 2 == targetParity then m0 else m0 + 1
    have hle : m0 ≤ m := by simp only [m]; split_ifs <;> omega
    have hrep : List.replicate m false =
        List.replicate m0 false ++ List.replicate (m - m0) false := by
      rw [← List.replicate_add, Nat.add_sub_cancel' hle]
    rw [hrep]
    simp only [List.append_assoc]
    rw [← List.append_assoc s]
    exact List.prefix_append _ _

theorem child_prefix_strict_length (a : Cantor) (c : ℕ → Bool) (side : Bool)
    (p : List ℕ) (i : ℕ) :
    (nodeData a c side p).2.2.length + (p.length + i + 2) <
      (nodeData a c side (i :: p)).2.2.length := by
  classical
  rcases hp : nodeData a c side p with ⟨V', ptIdx, s⟩
  simp only [nodeData, hp, childNode]
  by_cases hred : IsRedColoring c
  · simp only [hred, decide_true, ↓reduceIte]
    set prescribed :=
      s ++ List.replicate (p.length + i + 2) false ++ [true, true, false, a p.length, false]
    have hex := exists_isValidRedChoice (V := childCyl V' (pickPt ptIdx) i) (w := prescribed) hred
    simp only [pickRedStep, dite_eq_left hex, prescribed, List.length_append, List.length_replicate,
      List.length_cons, List.length_nil]
    omega
  · simp only [hred, decide_false, Bool.false_eq_true, ↓reduceIte]
    set m0 := p.length + i + 2
    set targetParity := if a p.length then 1 else 0
    set m := if (trailingZeros s + m0) % 2 == targetParity then m0 else m0 + 1
    have hle : m0 ≤ m := by simp only [m]; split_ifs <;> omega
    simp only [List.length_append, List.length_replicate, List.length_cons, List.length_nil]
    omega

/-! ### Tracing a point `x ∈ cylinder (baseWord c)` through the tree -/

/-- Trace `x : Cantor` down the tree for `n` steps. Returns `some p` (with `p.length = n`)
if `x` has not hit a node's assigned marked point before depth `n`, and `none` otherwise. -/
noncomputable def traceStep (a : Cantor) (c : ℕ → Bool) (side : Bool) (x : Cantor) :
    ℕ → Option (List ℕ)
  | 0 => some []
  | n + 1 =>
    match traceStep a c side x n with
    | none => none
    | some p =>
      open Classical in
      if h : ∃ i, x ∈ cylinder
          (childCyl (nodeData a c side p).1 (pickPt (nodeData a c side p).2.1) i) then
        some (Nat.find h :: p)
      else none

theorem traceStep_succ_none_iff {a : Cantor} {c : ℕ → Bool} {side : Bool} {x : Cantor}
    {n : ℕ} {p : List ℕ} (hp : traceStep a c side x n = some p)
    (hx : x ∈ cylinder (nodeData a c side p).1) :
    traceStep a c side x (n + 1) = none ↔ x = pickPt (nodeData a c side p).2.1 := by
  classical
  simp only [traceStep, hp]
  split_ifs with h
  · simp only [false_iff]
    obtain ⟨i, hi⟩ := h
    intro hEq
    exact not_mem_childCyl _ _ i (hEq ▸ hi)
  · simp only [true_iff]
    by_contra hne
    exact h (exists_childCyl_of_ne (nodeData_invariants a c side p).1 hx hne)

theorem traceStep_succ_eq_some_of_mem_childCyl {a : Cantor} {c : ℕ → Bool} {side : Bool}
    {x : Cantor} {n : ℕ} {p : List ℕ} {i : ℕ}
    (hp : traceStep a c side x n = some p)
    (hi : x ∈ cylinder (childCyl (nodeData a c side p).1 (pickPt (nodeData a c side p).2.1) i)) :
    traceStep a c side x (n + 1) = some (i :: p) := by
  classical
  have hex : ∃ j, x ∈ cylinder
      (childCyl (nodeData a c side p).1 (pickPt (nodeData a c side p).2.1) j) := ⟨i, hi⟩
  simp only [traceStep, hp, dite_eq_left hex, Option.some.injEq, List.cons.injEq, and_true]
  by_contra hne
  exact Set.disjoint_left.mp (childCyl_disjoint hne) (Nat.find_spec hex) hi

theorem nodeData_cons_fst (a : Cantor) (c : ℕ → Bool) (side : Bool) (p : List ℕ) (i : ℕ) :
    (nodeData a c side (i :: p)).1 =
      childCyl (nodeData a c side p).1 (pickPt (nodeData a c side p).2.1) i := by
  rcases h : nodeData a c side p with ⟨V', ptIdx, s⟩
  simp only [nodeData, h, childNode]
  split_ifs <;> rfl

theorem traceStep_spec {a : Cantor} {c : ℕ → Bool} {side : Bool} {x : Cantor}
    (hx : x ∈ cylinder (baseWord c)) :
    ∀ n p, traceStep a c side x n = some p →
      p.length = n ∧ x ∈ cylinder (nodeData a c side p).1 := by
  classical
  intro n
  induction n with
  | zero =>
    intro p hp
    simp only [traceStep, Option.some.injEq] at hp
    subst hp
    refine ⟨rfl, ?_⟩
    simp only [nodeData, rootNode, baseWord] at hx ⊢
    split_ifs at hx ⊢ <;> exact hx
  | succ n ih =>
    intro p hp
    simp only [traceStep] at hp
    cases hprev : traceStep a c side x n with
    | none => simp only [hprev, reduceCtorEq] at hp
    | some q =>
      simp only [hprev] at hp
      split_ifs at hp with hcond
      · simp only [Option.some.injEq] at hp
        subst hp
        obtain ⟨hqlen, _⟩ := ih q hprev
        refine ⟨by simp [hqlen], ?_⟩
        have hspec := Nat.find_spec hcond
        rwa [nodeData_cons_fst]

theorem traceStep_none_iff {a : Cantor} {c : ℕ → Bool} {side : Bool} {x : Cantor}
    (hx : x ∈ cylinder (baseWord c)) (n : ℕ) :
    traceStep a c side x n = none ↔
      ∃ m < n, ∃ p, traceStep a c side x m = some p ∧ x = pickPt (nodeData a c side p).2.1 := by
  induction n with
  | zero => simp only [traceStep, reduceCtorEq, not_lt_zero, false_and, exists_const]
  | succ n ih =>
    cases hprev : traceStep a c side x n with
    | none =>
      have hnone_succ : traceStep a c side x (n + 1) = none := by simp only [traceStep, hprev]
      rw [hnone_succ]
      simp only [true_iff]
      obtain ⟨m, hm, p, hp, hxeq⟩ := ih.mp hprev
      exact ⟨m, Nat.lt_succ_of_lt hm, p, hp, hxeq⟩
    | some q =>
      have hqmem := (traceStep_spec hx n q hprev).2
      rw [traceStep_succ_none_iff hprev hqmem]
      constructor
      · intro hxeq
        exact ⟨n, Nat.lt_succ_self n, q, hprev, hxeq⟩
      · rintro ⟨m, hm, p, hp, hxeq⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hlt | rfl
        · have hnone : traceStep a c side x n = none := ih.mpr ⟨m, hlt, p, hp, hxeq⟩
          rw [hprev] at hnone; exact False.elim (Option.some_ne_none q hnone)
        · rw [hprev, Option.some.injEq] at hp
          subst hp
          exact hxeq

/-- The infinite binary sequence along an infinite branch `x`
(when `∀ n, traceStep ... n ≠ none`). -/
noncomputable def branchBits (a : Cantor) (c : ℕ → Bool) (side : Bool) (x : Cantor) (k : ℕ) :
    Bool :=
  match traceStep a c side x (k + 1) with
  | some p => (nodeData a c side p).2.2.getD k false
  | none => false

theorem branchBits_mem_cylinder {a : Cantor} {c : ℕ → Bool} {side : Bool} {x : Cantor}
    (hinf : ∀ n, (traceStep a c side x n).isSome) (n : ℕ) {p : List ℕ}
    (hp : traceStep a c side x n = some p) :
    branchBits a c side x ∈ cylinder (nodeData a c side p).2.2 := by
  -- First show `nodeData p_m` is a prefix of `nodeData p_{m+1}` along the branch.
  have hstep : ∀ m q, traceStep a c side x m = some q →
      ∃ i, traceStep a c side x (m + 1) = some (i :: q) := by
    intro m q hq
    have hs := hinf (m + 1)
    simp only [traceStep, hq] at hs ⊢
    split_ifs at hs ⊢ with hcond
    · exact ⟨_, rfl⟩
    · simp only [Option.isSome_none, Bool.false_eq_true] at hs
  have hpref : ∀ m₁ m₂ q₁ q₂, m₁ ≤ m₂ →
      traceStep a c side x m₁ = some q₁ → traceStep a c side x m₂ = some q₂ →
      (nodeData a c side q₁).2.2 <+: (nodeData a c side q₂).2.2 := by
    intro m₁ m₂ q₁ q₂ hle h1 h2
    induction m₂ generalizing q₂ with
    | zero =>
      have : m₁ = 0 := by omega
      subst this; rw [h1, Option.some.injEq] at h2; subst h2; exact List.prefix_refl _
    | succ m₂ ih =>
      rcases Nat.le_succ_iff.mp hle with hle' | rfl
      · obtain ⟨q', hq'⟩ := Option.isSome_iff_exists.mp (hinf m₂)
        obtain ⟨i, hi⟩ := hstep m₂ q' hq'
        rw [hi, Option.some.injEq] at h2; subst h2
        have h1' := ih q' hle' hq'
        have h2' := (List.prefix_append _ _).trans (child_prefix_extends a c side q' i)
        exact h1'.trans h2'
      · rw [h1, Option.some.injEq] at h2; subst h2; exact List.prefix_refl _
  have hlen_ge : ∀ m q, traceStep a c side x m = some q → m ≤ (nodeData a c side q).2.2.length := by
    intro m
    induction m with
    | zero => intro _ _; exact Nat.zero_le _
    | succ m ih =>
      intro q hq
      obtain ⟨q', hq'⟩ := Option.isSome_iff_exists.mp (hinf m)
      obtain ⟨i, hi⟩ := hstep m q' hq'
      rw [hi, Option.some.injEq] at hq; subst hq
      have h1 := ih q' hq'
      have h2 := child_prefix_strict_length a c side q' i
      omega
  rw [mem_cylinder_iff]
  intro k hk
  obtain ⟨q, hq⟩ := Option.isSome_iff_exists.mp (hinf (k + 1))
  simp only [branchBits, hq]
  have hk_lt_q : k < (nodeData a c side q).2.2.length := by
    have := hlen_ge (k + 1) q hq; omega
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hk_lt_q, Option.getD_some]
  rcases le_total n (k + 1) with hle | hle
  · obtain ⟨u, hu⟩ := hpref n (k + 1) p q hle hp hq
    simp only [← hu]
    rw [List.getElem_append_left hk]
  · obtain ⟨u, hu⟩ := hpref (k + 1) n q p hle hq hp
    simp only [← hu]
    rw [List.getElem_append_left hk_lt_q]

/-- The raw real height function `graphVal a c side x` for `x ∈ cylinder (baseWord c)`. -/
noncomputable def graphVal (a : Cantor) (c : ℕ → Bool) (side : Bool) (x : Cantor) : ℝ :=
  open Classical in
  if h : ∃ n, traceStep a c side x n = none then
    let n := Nat.find h
    match traceStep a c side x (n - 1) with
    | some p => (markedHeight (nodeData a c side p).2.1).val
    | none => 1 / 2
  else
    binReal (branchBits a c side x)

theorem graphVal_at_assigned {a : Cantor} {c : ℕ → Bool} {side : Bool} {x : Cantor}
    (hx : x ∈ cylinder (baseWord c)) {n : ℕ} {p : List ℕ}
    (hp : traceStep a c side x n = some p) (hxeq : x = pickPt (nodeData a c side p).2.1) :
    graphVal a c side x = (markedHeight (nodeData a c side p).2.1).val := by
  classical
  have hnext : traceStep a c side x (n + 1) = none :=
    (traceStep_succ_none_iff hp (traceStep_spec hx n p hp).2).mpr hxeq
  have hex : ∃ m, traceStep a c side x m = none := ⟨n + 1, hnext⟩
  have hfind : Nat.find hex = n + 1 := by
    rw [Nat.find_eq_iff]
    refine ⟨hnext, fun m hm hnone ↦ ?_⟩
    obtain ⟨k, hk, q, hq, hxq⟩ := (traceStep_none_iff hx m).mp hnone
    have hn_none : traceStep a c side x n = none :=
      (traceStep_none_iff hx n).mpr ⟨k, by omega, q, hq, hxq⟩
    rw [hp] at hn_none
    exact Option.some_ne_none p hn_none
  simp only [graphVal, dite_eq_left hex, hfind, Nat.add_sub_cancel, hp]

theorem graphVal_mem_binIcc_of_trace {a : Cantor} {c : ℕ → Bool} {side : Bool} {x : Cantor}
    (hx : x ∈ cylinder (baseWord c)) {n : ℕ} {p : List ℕ}
    (hp : traceStep a c side x n = some p) :
    graphVal a c side x ∈ binIcc (nodeData a c side p).2.2 := by
  -- Helper: monotonicity of `binIcc` along `traceStep`.
  have hpref : ∀ m₁ m₂ q₁ q₂, m₁ ≤ m₂ →
      traceStep a c side x m₁ = some q₁ → traceStep a c side x m₂ = some q₂ →
      (nodeData a c side q₁).2.2 <+: (nodeData a c side q₂).2.2 := by
    intro m₁ m₂ q₁ q₂ hle h1 h2
    induction m₂ generalizing q₂ with
    | zero =>
      have : m₁ = 0 := by omega
      subst this; rw [h1, Option.some.injEq] at h2; subst h2; exact List.prefix_refl _
    | succ m₂ ih =>
      rcases Nat.le_succ_iff.mp hle with hle' | rfl
      · cases hprev : traceStep a c side x m₂ with
        | none => simp only [traceStep, hprev, reduceCtorEq] at h2
        | some q' =>
          simp only [traceStep, hprev] at h2
          split_ifs at h2 with hcond
          · simp only [Option.some.injEq] at h2; subst h2
            exact (ih q' hle' hprev).trans
              ((List.prefix_append _ _).trans (child_prefix_extends a c side q' _))
      · rw [h1, Option.some.injEq] at h2; subst h2; exact List.prefix_refl _
  by_cases hex : ∃ m, traceStep a c side x m = none
  · classical
    set m := Nat.find hex
    have hm_none : traceStep a c side x m = none := Nat.find_spec hex
    have hm_pos : 0 < m := by
      by_contra h0
      have : m = 0 := by omega
      rw [this] at hm_none; simp only [traceStep, reduceCtorEq] at hm_none
    have hprev_ne : traceStep a c side x (m - 1) ≠ none :=
      Nat.find_min hex (show m - 1 < m by omega)
    obtain ⟨q, hq⟩ := Option.ne_none_iff_exists'.mp hprev_ne
    have hn_lt : n < m := by
      by_contra hge
      push Not at hge
      obtain ⟨k, hk, r, hr, hxr⟩ := (traceStep_none_iff hx m).mp hm_none
      have hn_none : traceStep a c side x n = none :=
        (traceStep_none_iff hx n).mpr ⟨k, by omega, r, hr, hxr⟩
      rw [hp] at hn_none; exact Option.some_ne_none p hn_none
    have hle : n ≤ m - 1 := by omega
    have hsub : binIcc (nodeData a c side q).2.2 ⊆ binIcc (nodeData a c side p).2.2 :=
      binIcc_subset_of_prefix (hpref n (m - 1) p q hle hp hq)
    have hval : graphVal a c side x = (markedHeight (nodeData a c side q).2.1).val := by
      simp only [graphVal, dite_eq_left hex, m, hq]
    rw [hval, ← (nodeData_invariants a c side q).2.2.2.2.1]
    exact hsub (binVal_mem_binIcc _)
  · have hinf : ∀ m, (traceStep a c side x m).isSome := by
      intro m
      rw [Option.isSome_iff_ne_none]
      intro hnone
      exact hex ⟨m, hnone⟩
    have hval : graphVal a c side x = binReal (branchBits a c side x) := by
      simp only [graphVal, one_div, dite_eq_right hex]
    rw [hval]
    exact binReal_mem_binIcc (branchBits_mem_cylinder hinf n hp)

theorem graphVal_mem_binIcc_root {a : Cantor} {c : ℕ → Bool} {side : Bool} {x : Cantor}
    (hx : x ∈ cylinder (baseWord c)) :
    graphVal a c side x ∈ binIcc (rootNode c side).2.2 :=
  graphVal_mem_binIcc_of_trace hx (n := 0) (p := []) rfl

theorem graphVal_lt_sides (a : Cantor) (c : ℕ → Bool) {x : Cantor}
    (hx : x ∈ cylinder (baseWord c)) :
    0 < graphVal a c false x ∧
    graphVal a c false x < graphVal a c true x ∧
    graphVal a c true x < 1 := by
  have h0 := graphVal_mem_binIcc_root (a := a) (c := c) (side := false) hx
  have h1 := graphVal_mem_binIcc_root (a := a) (c := c) (side := true) hx
  by_cases hred : IsRedColoring c
  · classical
    have hpref0 : [false, true, false, false] <+: (rootNode c false).2.2 := by
      simp only [rootNode, hred, ↓reduceIte, redRootPref, Bool.false_eq_true]
      have hex := exists_isValidRedChoice (V := []) (w := [false, true, false]) hred
      simp only [pickRedStep, dite_eq_left hex, List.append_assoc]
      exact List.prefix_append [false, true, false, false] _
    have hpref1 : [true, false, false, false] <+: (rootNode c true).2.2 := by
      simp only [rootNode, hred, ↓reduceIte, redRootPref]
      have hex := exists_isValidRedChoice (V := []) (w := [true, false, false]) hred
      simp only [pickRedStep, dite_eq_left hex, List.append_assoc]
      exact List.prefix_append [true, false, false, false] _
    have h0' := binIcc_subset_of_prefix hpref0 h0
    have h1' := binIcc_subset_of_prefix hpref1 h1
    simp only [binIcc, binVal, List.length_cons, List.length_nil] at h0' h1'
    norm_num at h0' h1'
    exact ⟨by linarith, by linarith, by linarith⟩
  · set w := (enumWordPair (bluePairIdx c)).2
    have hr0 : (rootNode c false).2.2 = w ++ [false, false, false, true, false, false] := by
      simp only [rootNode, hred, ↓reduceIte, blueRootPref, Bool.false_eq_true, w]
    have hr1 : (rootNode c true).2.2 = w ++ [false, true, false, false] := by
      simp only [rootNode, hred, ↓reduceIte, blueRootPref, w]
    rw [hr0] at h0
    rw [hr1] at h1
    simp only [binIcc, binVal_append, List.length_append, List.length_cons, List.length_nil,
      pow_add] at h0 h1
    have hv0 : binVal [false, false, false, true, false, false] = 1 / 16 := by
      simp [binVal]; norm_num
    have hv1 : binVal [false, true, false, false] = 1 / 4 := by
      simp [binVal]; norm_num
    rw [hv0] at h0
    rw [hv1] at h1
    have hw0 : 0 ≤ binVal w := binVal_nonneg w
    have hw1 : binVal w + 1 / (2 : ℝ) ^ w.length ≤ 1 := binVal_add_inv_pow_le_one w
    have hpos : (0 : ℝ) < (2 : ℝ) ^ w.length := by positivity
    have h0a : 0 < binVal w + (1 / 16 : ℝ) / (2 : ℝ) ^ w.length := by positivity
    have h0b : (1 / 16 : ℝ) / (2 : ℝ) ^ w.length + 1 / ((2 : ℝ) ^ w.length * (2 : ℝ) ^ 6) <
        (1 / 4 : ℝ) / (2 : ℝ) ^ w.length := by
      have : (1 / 16 : ℝ) / (2 : ℝ) ^ w.length + 1 / ((2 : ℝ) ^ w.length * (2 : ℝ) ^ 6) =
          (5 / 64 : ℝ) / (2 : ℝ) ^ w.length := by ring
      rw [this]
      exact div_lt_div_of_pos_right (by norm_num) hpos
    have h1b : (1 / 4 : ℝ) / (2 : ℝ) ^ w.length + 1 / ((2 : ℝ) ^ w.length * (2 : ℝ) ^ 4) <
        1 / (2 : ℝ) ^ w.length := by
      have : (1 / 4 : ℝ) / (2 : ℝ) ^ w.length + 1 / ((2 : ℝ) ^ w.length * (2 : ℝ) ^ 4) =
          (5 / 16 : ℝ) / (2 : ℝ) ^ w.length := by ring
      rw [this]
      exact div_lt_div_of_pos_right (by norm_num) hpos
    exact ⟨by linarith [h0.1], by linarith [h0.2, h1.1], by linarith [h1.2]⟩

theorem traceStep_agree_of_mem_cylinder {a : Cantor} {c : ℕ → Bool} {side : Bool}
    {x y : Cantor} {n : ℕ} {p : List ℕ}
    (hp : traceStep a c side x n = some p) (hy : y ∈ cylinder (nodeData a c side p).1) :
    traceStep a c side y n = some p := by
  classical
  induction n generalizing p with
  | zero =>
    simp only [traceStep, Option.some.injEq] at hp ⊢
    exact hp
  | succ n ih =>
    simp only [traceStep] at hp ⊢
    cases hprev : traceStep a c side x n with
    | none => simp only [hprev, reduceCtorEq] at hp
    | some q =>
      simp only [hprev] at hp
      split_ifs at hp with hcond
      · simp only [Option.some.injEq] at hp
        subst hp
        set i := Nat.find hcond
        have hcyl_eq : (nodeData a c side (i :: q)).1 =
            childCyl (nodeData a c side q).1 (pickPt (nodeData a c side q).2.1) i := by
          rcases hq : nodeData a c side q with ⟨V', ptIdx, s⟩
          simp only [nodeData, hq, childNode]
          split_ifs <;> rfl
        rw [hcyl_eq] at hy
        have hy_q : y ∈ cylinder (nodeData a c side q).1 :=
          cylinder_childCyl_subset _ _ i hy
        exact traceStep_succ_eq_some_of_mem_childCyl (ih hprev hy_q) hy

theorem continuous_graphVal (a : Cantor) (c : ℕ → Bool) (side : Bool) :
    Continuous fun x : cylinder (baseWord c) ↦ graphVal a c side x.val := by
  classical
  rw [continuous_iff_continuousAt]
  intro ⟨x, hx⟩
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  have h2N : 1 / (2 : ℝ) ^ N < ε := by
    have h1 : (N : ℝ) < (2 : ℝ) ^ N := by exact_mod_cast Nat.lt_two_pow_self
    have h2 : 1 / ε < (2 : ℝ) ^ N := hN.trans h1
    rw [div_lt_iff₀ (by positivity)]
    have := (div_lt_iff₀ hε).mp h2
    linarith
  by_cases hex : ∃ n, traceStep a c side x n = none
  · -- Case 1: `x` is an assigned point at some node `p` of depth `m - 1`.
    set m := Nat.find hex
    have hm_none : traceStep a c side x m = none := Nat.find_spec hex
    have hm_pos : 0 < m := by
      by_contra h0
      have : m = 0 := by omega
      rw [this] at hm_none; simp only [traceStep, reduceCtorEq] at hm_none
    obtain ⟨p, hp⟩ := Option.ne_none_iff_exists'.mp (Nat.find_min hex (show m - 1 < m by omega))
    have hxeq : x = pickPt (nodeData a c side p).2.1 :=
      (traceStep_succ_none_iff hp (traceStep_spec hx (m - 1) p hp).2).mp
        (by rwa [Nat.sub_add_cancel hm_pos])
    let V' := (nodeData a c side p).1
    let Wword : List Bool := List.ofFn fun j : Fin (V'.length + N) ↦ x j.val
    have hxW : x ∈ cylinder Wword := by
      intro ⟨k, hk⟩
      simp only [Fin.getElem_fin, List.getElem_ofFn, Wword]
    have hW_sub_V' : cylinder Wword ⊆ cylinder V' := by
      intro y hy
      rw [mem_cylinder_iff]
      intro k hk
      have hxV' := (traceStep_spec hx (m - 1) p hp).2
      have hk' : k < Wword.length := by simp only [List.length_ofFn, Wword]; omega
      have h1 := mem_cylinder_iff.mp hy k hk'
      simp only [Wword, List.getElem_ofFn] at h1
      rw [h1, mem_cylinder_iff.mp hxV' k hk]
    have hW_open : IsOpen (Subtype.val ⁻¹' cylinder Wword : Set (cylinder (baseWord c))) :=
      (isOpen_cylinder Wword).preimage continuous_subtypeVal
    refine Filter.mem_of_superset (hW_open.mem_nhds hxW) ?_
    rintro ⟨y, hy⟩ hyW
    change dist (graphVal a c side y) (graphVal a c side x) < ε
    by_cases hyx : y = x
    · subst hyx; simpa only [dist_self, gt_iff_lt] using hε
    · have hyV' : y ∈ cylinder V' := hW_sub_V' hyW
      have htr_y : traceStep a c side y (m - 1) = some p :=
        traceStep_agree_of_mem_cylinder hp hyV'
      have hcond_y : y ∈ cylinder V' ∧ y ≠ pickPt (nodeData a c side p).2.1 :=
        ⟨hyV', hxeq ▸ hyx⟩
      set i := Nat.find (exists_childCyl_of_ne (nodeData_invariants a c side p).1
        hcond_y.1 hcond_y.2)
      have hy_child : y ∈ cylinder (childCyl V' (pickPt (nodeData a c side p).2.1) i) :=
        Nat.find_spec (exists_childCyl_of_ne (nodeData_invariants a c side p).1
          hcond_y.1 hcond_y.2)
      have htr_y_next : traceStep a c side y ((m - 1) + 1) = some (i :: p) :=
        traceStep_succ_eq_some_of_mem_childCyl htr_y hy_child
      have hi_ge : N ≤ i := by
        by_contra hlt
        push Not at hlt
        have hflip := (mem_cylinder_childCyl_iff.mp hy_child).2.2
        have hk : V'.length + i < Wword.length := by simp [Wword]; omega
        have hagree := mem_cylinder_iff.mp hyW (V'.length + i) hk
        simp only [Wword, List.getElem_ofFn] at hagree
        rw [hagree, ← hxeq] at hflip
        cases h : x (V'.length + i) <;> simp [h] at hflip
      have hgy_icc := graphVal_mem_binIcc_of_trace hy htr_y_next
      have hgy_ext := binIcc_subset_of_prefix (child_prefix_extends a c side p i) hgy_icc
      set s := (nodeData a c side p).2.2
      have hgx : graphVal a c side x = binVal s := by
        rw [graphVal_at_assigned hx hp hxeq, (nodeData_invariants a c side p).2.2.2.2.1]
      rw [binIcc, binVal_append_replicate_false, List.length_append,
        List.length_replicate] at hgy_ext
      rw [Real.dist_eq, hgx, abs_of_nonneg (sub_nonneg.mpr hgy_ext.1)]
      have hpow_le : 1 / (2 : ℝ) ^ (s.length + (p.length + i + 2)) ≤ 1 / (2 : ℝ) ^ N := by
        refine one_div_le_one_div_of_le (by positivity) ?_
        exact pow_le_pow_right₀ (by norm_num) (by omega)
      linarith [hgy_ext.2]
  · -- Case 2: `x` lies on an infinite branch.
    have hinf : ∀ n, (traceStep a c side x n).isSome := by
      intro n
      rw [Option.isSome_iff_ne_none]
      intro hnone; exact hex ⟨n, hnone⟩
    obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp (hinf N)
    have hx_p := (traceStep_spec hx N p hp).2
    have hW_open : IsOpen (Subtype.val ⁻¹' cylinder (nodeData a c side p).1 :
        Set (cylinder (baseWord c))) :=
      (isOpen_cylinder _).preimage continuous_subtypeVal
    refine Filter.mem_of_superset (hW_open.mem_nhds hx_p) ?_
    rintro ⟨y, hy⟩ hy_p
    change dist (graphVal a c side y) (graphVal a c side x) < ε
    have htr_y : traceStep a c side y N = some p := traceStep_agree_of_mem_cylinder hp hy_p
    have hgx := graphVal_mem_binIcc_of_trace hx hp
    have hgy := graphVal_mem_binIcc_of_trace hy htr_y
    have hlen_ge : N ≤ (nodeData a c side p).2.2.length := by
      -- Prove by induction on `n` that `n ≤ (nodeData p_n).2.2.length`.
      have haux : ∀ n q, traceStep a c side x n = some q →
          n ≤ (nodeData a c side q).2.2.length := by
        intro n
        induction n with
        | zero => intro _ _; exact Nat.zero_le _
        | succ n ih =>
          intro q hq
          obtain ⟨q', hq'⟩ := Option.isSome_iff_exists.mp (hinf n)
          simp only [traceStep, hq'] at hq
          split_ifs at hq with hcond
          · simp only [Option.some.injEq] at hq; subst hq
            have h1 := ih q' hq'
            have h2 := child_prefix_strict_length a c side q' (Nat.find hcond)
            omega
      exact haux N p hp
    have hpow_le : 1 / (2 : ℝ) ^ (nodeData a c side p).2.2.length ≤ 1 / (2 : ℝ) ^ N := by
      refine one_div_le_one_div_of_le (by positivity) ?_
      exact pow_le_pow_right₀ (by norm_num) hlen_ge
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [hgx.1, hgx.2, hgy.1, hgy.2]

/-- The bundled height function `graphFun a c side : cylinder (baseWord c) → (0, 1)`. -/
noncomputable def graphFun (a : Cantor) (c : ℕ → Bool) (side : Bool) :
    cylinder (baseWord c) → Set.Ioo (0 : ℝ) 1 :=
  fun x ↦
    let h := graphVal_lt_sides a c x.property
    ⟨graphVal a c side x.val, by
      cases side
      · exact ⟨h.1, h.2.1.trans h.2.2⟩
      · exact ⟨h.1.trans h.2.1, h.2.2⟩⟩

theorem continuous_graphFun (a : Cantor) (c : ℕ → Bool) (side : Bool) :
    Continuous (graphFun a c side) :=
  Continuous.subtype_mk (continuous_graphVal a c side) _

/-- Every node's assigned marked point lies on the graph `graphFun a c side`. -/
theorem traceStep_of_nodeData (a : Cantor) (c : ℕ → Bool) (side : Bool) (p : List ℕ) :
    traceStep a c side (pickPt (nodeData a c side p).2.1) p.length = some p := by
  classical
  induction p with
  | nil => rfl
  | cons i p ih =>
    have hpt_child : pickPt (nodeData a c side (i :: p)).2.1 ∈
        cylinder (nodeData a c side (i :: p)).1 :=
      (nodeData_invariants a c side (i :: p)).1
    have hcyl_eq : (nodeData a c side (i :: p)).1 =
        childCyl (nodeData a c side p).1 (pickPt (nodeData a c side p).2.1) i := by
      rcases hp : nodeData a c side p with ⟨V', ptIdx, s⟩
      simp only [nodeData, hp, childNode]
      split_ifs <;> rfl
    rw [hcyl_eq] at hpt_child
    have hpt_parent : pickPt (nodeData a c side (i :: p)).2.1 ∈
        cylinder (nodeData a c side p).1 :=
      cylinder_childCyl_subset _ _ i hpt_child
    have hne : pickPt (nodeData a c side (i :: p)).2.1 ≠
        pickPt (nodeData a c side p).2.1 := fun hEq ↦
      not_mem_childCyl _ _ i (hEq ▸ hpt_child)
    have htr_prev : traceStep a c side (pickPt (nodeData a c side (i :: p)).2.1) p.length =
        some p :=
      traceStep_agree_of_mem_cylinder ih hpt_parent
    exact traceStep_succ_eq_some_of_mem_childCyl htr_prev hpt_child

theorem markedPt_mem_graph (a : Cantor) (c : ℕ → Bool) (side : Bool) (p : List ℕ) :
    let ptIdx := (nodeData a c side p).2.1
    ∃ hx : pickPt ptIdx ∈ cylinder (baseWord c),
      openChart (pickPt ptIdx, graphFun a c side ⟨pickPt ptIdx, hx⟩) = markedPt ptIdx := by
  have hinv := nodeData_invariants a c side p
  have hx : pickPt (nodeData a c side p).2.1 ∈ cylinder (baseWord c) :=
    cylinder_subset_of_prefix hinv.2.2.2.2.2.2.1 hinv.1
  refine ⟨hx, ?_⟩
  simp only [markedPt, graphFun]
  congr 1
  refine Prod.ext rfl (Subtype.ext ?_)
  exact graphVal_at_assigned hx (traceStep_of_nodeData a c side p) rfl

theorem dense_assigned_graph (a : Cantor) (c : ℕ → Bool) (side : Bool) :
    Dense {x : cylinder (baseWord c) | openChart (x.val, graphFun a c side x) ∈ D} := by
  classical
  rw [dense_iff_inter_open]
  intro U hUo ⟨⟨x, hx⟩, hxU⟩
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨w, hxw, hwW⟩ := exists_cylinder_subset_of_isOpen hWo hxU
  by_cases hex : ∃ n, traceStep a c side x n = none
  · set m := Nat.find hex
    have hm_none : traceStep a c side x m = none := Nat.find_spec hex
    have hm_pos : 0 < m := by
      by_contra h0
      have : m = 0 := by omega
      rw [this] at hm_none; simp only [traceStep, reduceCtorEq] at hm_none
    obtain ⟨p, hp⟩ := Option.ne_none_iff_exists'.mp (Nat.find_min hex (show m - 1 < m by omega))
    have hxeq : x = pickPt (nodeData a c side p).2.1 :=
      (traceStep_succ_none_iff hp (traceStep_spec hx (m - 1) p hp).2).mp
        (by rwa [Nat.sub_add_cancel hm_pos])
    refine ⟨⟨x, hx⟩, hxU, ?_⟩
    obtain ⟨hx', hEq⟩ := markedPt_mem_graph a c side p
    change openChart (x, graphFun a c side ⟨x, hx⟩) ∈ D
    have hEq' : openChart (x, graphFun a c side ⟨x, hx⟩) =
        markedPt (nodeData a c side p).2.1 := by
      subst hxeq; exact hEq
    rw [hEq']
    exact mem_range_self _
  · have hinf : ∀ n, (traceStep a c side x n).isSome := by
      intro n
      rw [Option.isSome_iff_ne_none]
      intro hnone; exact hex ⟨n, hnone⟩
    obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp (hinf w.length)
    obtain ⟨hplen, hxp⟩ := traceStep_spec hx w.length p hp
    have hlen_ge : w.length ≤ (nodeData a c side p).1.length := by
      have := (nodeData_invariants a c side p).2.2.2.2.2.2.2
      omega
    obtain ⟨hy_base, hEq⟩ := markedPt_mem_graph a c side p
    set y := pickPt (nodeData a c side p).2.1
    have hy_p : y ∈ cylinder (nodeData a c side p).1 := (nodeData_invariants a c side p).1
    have hy_w : y ∈ cylinder w := by
      rw [mem_cylinder_iff]
      intro k hk
      have hk' : k < (nodeData a c side p).1.length := lt_of_lt_of_le hk hlen_ge
      have hxw' : x ∈ cylinder w := hxw
      rw [mem_cylinder_iff.mp hy_p k hk', ← mem_cylinder_iff.mp hxp k hk',
        mem_cylinder_iff.mp hxw' k hk]
    refine ⟨⟨y, hy_base⟩, hwW hy_w, ?_⟩
    change openChart (y, graphFun a c side ⟨y, hy_base⟩) ∈ D
    rw [hEq]
    exact mem_range_self _

/-! ### Irrationality of unmarked points and decoding `a` from their heights -/

theorem branchBits_infinite_properties {a : Cantor} {c : ℕ → Bool} {side : Bool} {x : Cantor}
    (hinf : ∀ n, (traceStep a c side x n).isSome) :
    (∀ N, ∃ k ≥ N, branchBits a c side x k = true) ∧
    (∀ M N, ∃ k ≥ N, ∀ j < M, branchBits a c side x (k + j) = false) := by
  classical
  have hstep : ∀ n p, traceStep a c side x n = some p →
      ∃ i, traceStep a c side x (n + 1) = some (i :: p) := by
    intro n p hp
    have hs := hinf (n + 1)
    simp only [traceStep, hp] at hs ⊢
    split_ifs at hs ⊢ with hcond
    · exact ⟨_, rfl⟩
    · simp only [Option.isSome_none, Bool.false_eq_true] at hs
  have hlen_ge : ∀ n p, traceStep a c side x n = some p →
      n ≤ (nodeData a c side p).2.2.length := by
    intro n
    induction n with
    | zero => intro _ _; exact Nat.zero_le _
    | succ n ih =>
      intro p hp
      obtain ⟨p', hp'⟩ := Option.isSome_iff_exists.mp (hinf n)
      obtain ⟨i, hi⟩ := hstep n p' hp'
      rw [hi, Option.some.injEq] at hp; subst hp
      have := ih p' hp'
      have := child_prefix_strict_length a c side p' i
      omega
  constructor
  · intro N
    obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp (hinf N)
    obtain ⟨i, hi⟩ := hstep N p hp
    have hcyl := branchBits_mem_cylinder hinf (N + 1) hi
    set s := (nodeData a c side p).2.2
    set s' := (nodeData a c side (i :: p)).2.2
    -- Show there is a `true` in `s'` at index `≥ s.length ≥ N`.
    have hex_true : ∃ k, s.length ≤ k ∧ k < s'.length ∧ s'[k]? = some true := by
      rcases hpd : nodeData a c side p with ⟨V', ptIdx, s0⟩
      have hs0 : s0 = s := by simp only [hpd, s]
      subst hs0
      simp only [s', nodeData, hpd, childNode]
      by_cases hred : IsRedColoring c
      · simp only [hred, decide_true, ↓reduceIte]
        set prescribed := s ++ List.replicate (p.length + i + 2) false ++
          [true, true, false, a p.length, false]
        have hex := exists_isValidRedChoice (V := childCyl V' (pickPt ptIdx) i)
          (w := prescribed) hred
        simp only [pickRedStep, dite_eq_left hex]
        refine ⟨s.length + (p.length + i + 2), by omega, ?_, ?_⟩
        · simp only [prescribed, List.length_append, List.length_replicate,
            List.length_cons, List.length_nil]
          omega
        · simp only [prescribed, List.append_assoc]
          rw [List.getElem?_append_right (Nat.le_add_right _ _), Nat.add_sub_cancel_left,
            List.getElem?_append_right (by simp), List.length_replicate, Nat.sub_self]
          rfl
      · simp only [hred, decide_false, Bool.false_eq_true, ↓reduceIte]
        set m0 := p.length + i + 2
        set targetParity := if a p.length then 1 else 0
        set m := if (trailingZeros s + m0) % 2 == targetParity then m0 else m0 + 1
        refine ⟨s.length + m, by omega, ?_, ?_⟩
        · simp only [List.length_append, List.length_replicate, List.length_cons, List.length_nil]
          omega
        · simp only [List.append_assoc]
          rw [List.getElem?_append_right (Nat.le_add_right _ _), Nat.add_sub_cancel_left,
            List.getElem?_append_right (by simp), List.length_replicate, Nat.sub_self]
          rfl
    obtain ⟨k, hks, hks', hkt⟩ := hex_true
    have hNle : N ≤ s.length := hlen_ge N p hp
    refine ⟨k, by omega, ?_⟩
    have h1 := mem_cylinder_iff.mp hcyl k hks'
    rw [List.getElem?_eq_getElem hks', Option.some.injEq] at hkt
    rw [h1, hkt]
  · intro M N
    let n := max M N
    obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp (hinf n)
    obtain ⟨i, hi⟩ := hstep n p hp
    have hcyl := branchBits_mem_cylinder hinf (n + 1) hi
    have hlen_p : n ≤ (nodeData a c side p).2.2.length := hlen_ge n p hp
    have hplen : p.length = n := by
      -- We don't even need `x ∈ baseWord`: `traceStep` always gives `p.length = n`!
      have haux : ∀ m q, traceStep a c side x m = some q → q.length = m := by
        intro m
        induction m with
        | zero => intro q hq; simp only [traceStep, Option.some.injEq] at hq; subst hq; rfl
        | succ m ih =>
          intro q hq
          simp only [traceStep] at hq
          cases hprev : traceStep a c side x m with
          | none => simp only [hprev, reduceCtorEq] at hq
          | some q' =>
            simp only [hprev] at hq
            split_ifs at hq with hcond
            · simp only [Option.some.injEq] at hq; subst hq
              simp [ih q' hprev]
      exact haux n p hp
    obtain ⟨u, hu⟩ := child_prefix_extends a c side p i
    refine ⟨(nodeData a c side p).2.2.length, by omega, fun j hj ↦ ?_⟩
    have hkj : (nodeData a c side p).2.2.length + j <
        (nodeData a c side (i :: p)).2.2.length := by
      rw [← hu, List.length_append, List.length_append, List.length_replicate]
      omega
    have h1 := mem_cylinder_iff.mp hcyl ((nodeData a c side p).2.2.length + j) hkj
    rw [h1]
    simp only [← hu]
    have hlt1 : (nodeData a c side p).2.2.length + j <
        ((nodeData a c side p).2.2 ++ List.replicate (p.length + i + 2) false).length := by
      rw [List.length_append, List.length_replicate]; omega
    rw [List.getElem_append_left hlt1,
      List.getElem_append_right (Nat.le_add_right _ _)]
    exact List.getElem_replicate _

theorem irrational_unmarked_graph (a : Cantor) (c : ℕ → Bool) (side : Bool)
    (x : cylinder (baseWord c)) (hnotD : openChart (x.val, graphFun a c side x) ∉ D) :
    Irrational (graphFun a c side x).val := by
  classical
  have hinf : ∀ n, (traceStep a c side x.val n).isSome := by
    intro n
    rw [Option.isSome_iff_ne_none]
    intro hnone
    have hex : ∃ m, traceStep a c side x.val m = none := ⟨n, hnone⟩
    set m := Nat.find hex
    have hm_none : traceStep a c side x.val m = none := Nat.find_spec hex
    have hm_pos : 0 < m := by
      by_contra h0
      have : m = 0 := by omega
      rw [this] at hm_none; simp only [traceStep, reduceCtorEq] at hm_none
    obtain ⟨p, hp⟩ := Option.ne_none_iff_exists'.mp (Nat.find_min hex (show m - 1 < m by omega))
    have hxeq : x.val = pickPt (nodeData a c side p).2.1 :=
      (traceStep_succ_none_iff hp (traceStep_spec x.property (m - 1) p hp).2).mp
        (by rwa [Nat.sub_add_cancel hm_pos])
    obtain ⟨hx', hEq⟩ := markedPt_mem_graph a c side p
    have hmemD : openChart (x.val, graphFun a c side x) ∈ D := by
      have hxsub : x = ⟨pickPt (nodeData a c side p).2.1, hx'⟩ := Subtype.ext hxeq
      rw [hxsub, hEq]
      exact mem_range_self _
    exact hnotD hmemD
  have hval : (graphFun a c side x).val = binReal (branchBits a c side x.val) := by
    have hnot : ¬∃ n, traceStep a c side x.val n = none := by
      rintro ⟨n, hn⟩
      have := hinf n
      rw [hn] at this; simp only [Option.isSome_none, Bool.false_eq_true] at this
    simp only [graphFun, graphVal, one_div, dite_eq_right hnot]
  rw [hval]
  obtain ⟨htrue, hzeros⟩ := branchBits_infinite_properties hinf
  exact irrational_binReal htrue hzeros

/-- The admissible pair of graphs `J(a, c)` of Lemma 3. -/
noncomputable def codePair (a : Cantor) (c : ℕ → Bool) : AdmissiblePair where
  word := baseWord c
  g₀ := graphFun a c false
  g₁ := graphFun a c true
  cont₀ := continuous_graphFun a c false
  cont₁ := continuous_graphFun a c true
  lt := fun x ↦ (graphVal_lt_sides a c x.property).2.1
  dense₀ := dense_assigned_graph a c false
  dense₁ := dense_assigned_graph a c true
  irrational_unmarked := fun x ↦
    ⟨irrational_unmarked_graph a c false x, irrational_unmarked_graph a c true x⟩

/-- Lemma 3 (1): all marked points in `(codePair a c).carrier ∩ D` have color `chosenColor c`. -/
theorem codePair_monochromatic (a : Cantor) (c : ℕ → Bool) :
    ∀ n : ℕ, markedPt n ∈ (codePair a c).carrier → c n = chosenColor c := by
  classical
  intro n hn
  have hside : ∀ side : Bool, ∀ x : cylinder (baseWord c),
      openChart (x.val, graphFun a c side x) = markedPt n → c n = chosenColor c := by
    intro side x hEq
    -- Since `markedPt n ∈ D`, `x` cannot be on an infinite branch (otherwise height is irrational).
    have hex : ∃ m, traceStep a c side x.val m = none := by
      by_contra hno
      have hinf : ∀ m, (traceStep a c side x.val m).isSome := by
        intro m
        rw [Option.isSome_iff_ne_none]
        intro hnone; exact hno ⟨m, hnone⟩
      have hval : (graphFun a c side x).val = binReal (branchBits a c side x.val) := by
        simp only [graphFun, graphVal, one_div, dite_eq_right hno]
      obtain ⟨htrue, hzeros⟩ := branchBits_infinite_properties hinf
      have hirr : Irrational (graphFun a c side x).val := hval ▸ irrational_binReal htrue hzeros
      have hht : (graphFun a c side x).val = (markedHeight n).val :=
        congrArg (fun p : Cantor × Set.Ioo (0 : ℝ) 1 ↦ p.2.val) (openChart_injective hEq)
      rw [hht] at hirr
      obtain ⟨_, _, k, m, hq⟩ := (enumTask n).1.property
      exact hirr ⟨(m : ℚ) / (2 : ℚ) ^ k, by push_cast; exact hq.symm⟩
    set m := Nat.find hex
    have hm_none : traceStep a c side x.val m = none := Nat.find_spec hex
    have hm_pos : 0 < m := by
      by_contra h0
      have : m = 0 := by omega
      rw [this] at hm_none; simp only [traceStep, reduceCtorEq] at hm_none
    obtain ⟨p, hp⟩ := Option.ne_none_iff_exists'.mp (Nat.find_min hex (show m - 1 < m by omega))
    have hxeq : x.val = pickPt (nodeData a c side p).2.1 :=
      (traceStep_succ_none_iff hp (traceStep_spec x.property (m - 1) p hp).2).mp
        (by rwa [Nat.sub_add_cancel hm_pos])
    have hxn : pickPt (nodeData a c side p).2.1 = pickPt n := by
      rw [← hxeq]
      exact congrArg Prod.fst (openChart_injective hEq)
    have hn_eq : (nodeData a c side p).2.1 = n := by
      by_contra hne
      exact distinct_orbits_pickPt hne 0 (by simpa only [odometerPow_zero] using hxn)
    rw [← hn_eq]
    exact (nodeData_invariants a c side p).2.1
  rcases hn with ⟨x, hx⟩ | ⟨x, hx⟩
  · exact hside false x hx
  · exact hside true x hx

/-! ### Partial Borel decoders `decoderDom` and `decoder` (Lemma 3 (2)) -/

/-- Find the least index `p ≥ start` with `β p = true ∧ β (p + 1) = true ∧ β (p + 2) = false`,
returning `some (p + 3)` (the position of the coded bit), or `none` if no such `p` exists. -/
noncomputable def next110 (β : Cantor) (start : ℕ) : Option ℕ :=
  open Classical in
  if h : ∃ p ≥ start, β p = true ∧ β (p + 1) = true ∧ β (p + 2) = false then
    some (Nat.find h + 3)
  else none

/-- Position of the `n`-th coded bit in the red case starting from index `k₀`. -/
noncomputable def redBitPos (β : Cantor) (k₀ : ℕ) : ℕ → Option ℕ
  | 0 => next110 β k₀
  | n + 1 => (redBitPos β k₀ n).bind (fun p ↦ next110 β (p + 1))

/-- Find the least index `p > start` (i.e. `p ≥ start + 1`) with `β p = true`. -/
noncomputable def nextOne (β : Cantor) (start : ℕ) : Option ℕ :=
  open Classical in
  if h : ∃ p ≥ start + 1, β p = true then
    some (Nat.find h)
  else none

/-- Position of the `n`-th `1` after the root's last `1` at `k₀` (with `0 ↦ some k₀`). -/
noncomputable def blueOnePos (β : Cantor) (k₀ : ℕ) : ℕ → Option ℕ
  | 0 => some k₀
  | n + 1 => (blueOnePos β k₀ n).bind (nextOne β)

theorem measurable_next110 (start : ℕ) : Measurable fun β : Cantor ↦ next110 β start := by
  classical
  refine measurable_of_preimage_singleton fun o ↦ ?_
  have hhit : ∀ p : ℕ, MeasurableSet {β : Cantor |
      p ≥ start ∧ β p = true ∧ β (p + 1) = true ∧ β (p + 2) = false} := fun p ↦ by
    by_cases hp : p ≥ start
    · have hEq : {β : Cantor | p ≥ start ∧ β p = true ∧ β (p + 1) = true ∧ β (p + 2) = false} =
          ((fun β : Cantor ↦ β p) ⁻¹' {true}) ∩
          ((fun β : Cantor ↦ β (p + 1)) ⁻¹' {true}) ∩
          ((fun β : Cantor ↦ β (p + 2)) ⁻¹' {false}) := by
        ext β; simp only [ge_iff_le, hp, true_and, mem_ofPred_eq, mem_inter_iff, mem_preimage,
            mem_singleton_iff, and_assoc]
      rw [hEq]
      exact (((measurableSet_singleton true).preimage (measurable_pi_apply p)).inter
        ((measurableSet_singleton true).preimage (measurable_pi_apply (p + 1)))).inter
        ((measurableSet_singleton false).preimage (measurable_pi_apply (p + 2)))
    · have : {β : Cantor | p ≥ start ∧ β p = true ∧ β (p + 1) = true ∧ β (p + 2) = false} = ∅ := by
        ext β; simp only [ge_iff_le, hp, false_and, ofPred_false, mem_empty_iff_false]
      rw [this]; exact MeasurableSet.empty
  cases o with
  | none =>
    have hEq : (fun β ↦ next110 β start) ⁻¹' {none} =
        ⋂ p : ℕ, {β : Cantor | p ≥ start ∧ β p = true ∧ β (p + 1) = true ∧ β (p + 2) = false}ᶜ := by
      ext β
      simp only [mem_preimage, mem_singleton_iff, mem_iInter, mem_compl_iff, mem_ofPred_eq, next110]
      split_ifs with h
      · simp [h]
      · simp only [true_iff]
        intro p hp
        exact h ⟨p, hp⟩
    rw [hEq]
    exact MeasurableSet.iInter fun p ↦ (hhit p).compl
  | some m =>
    by_cases hm : m < 3
    · have hEq : (fun β ↦ next110 β start) ⁻¹' {some m} = ∅ := by
        ext β
        simp only [mem_preimage, mem_singleton_iff, mem_empty_iff_false, iff_false, next110]
        split_ifs
        · simp only [ge_iff_le, Option.some.injEq]; omega
        · simp only [not_false_eq_true]
      rw [hEq]; exact MeasurableSet.empty
    · have hEq : (fun β ↦ next110 β start) ⁻¹' {some m} =
          {β : Cantor | m - 3 ≥ start ∧ β (m - 3) = true ∧
            β (m - 3 + 1) = true ∧ β (m - 3 + 2) = false} ∩
          ⋂ j ∈ Finset.range (m - 3),
            {β : Cantor | j ≥ start ∧ β j = true ∧ β (j + 1) = true ∧ β (j + 2) = false}ᶜ := by
        ext β
        simp only [mem_preimage, mem_singleton_iff, mem_inter_iff, mem_iInter, Finset.mem_range,
          mem_compl_iff, mem_ofPred_eq, next110]
        split_ifs with h
        · simp only [Option.some.injEq]
          have h1 : Nat.find h + 3 = m ↔ Nat.find h = m - 3 := by omega
          rw [h1, Nat.find_eq_iff]
        · simp only [false_iff, not_and]
          intro h1
          exact False.elim (h ⟨m - 3, h1⟩)
      rw [hEq]
      exact (hhit (m - 3)).inter (MeasurableSet.biInter (Set.to_countable _) fun j _ ↦
        (hhit j).compl)

theorem measurable_redBitPos (k₀ n : ℕ) : Measurable fun β : Cantor ↦ redBitPos β k₀ n := by
  induction n with
  | zero => exact measurable_next110 k₀
  | succ n ih =>
    refine measurable_of_preimage_singleton fun o ↦ ?_
    have hEq : (fun β ↦ redBitPos β k₀ (n + 1)) ⁻¹' {o} =
        ⋃ prev : Option ℕ,
          ((fun β ↦ redBitPos β k₀ n) ⁻¹' {prev}) ∩
          match prev with
          | none => if o = none then univ else ∅
          | some p => (fun β ↦ next110 β (p + 1)) ⁻¹' {o} := by
      ext β
      simp only [mem_preimage, mem_singleton_iff, mem_iUnion, mem_inter_iff, redBitPos]
      constructor
      · intro h
        refine ⟨redBitPos β k₀ n, rfl, ?_⟩
        cases hprev : redBitPos β k₀ n with
        | none => rw [hprev] at h; simp only [h.symm, Option.bind_none, ↓reduceIte, mem_univ]
        | some p => rw [hprev] at h; exact h
      · rintro ⟨prev, hprev, h2⟩
        rw [hprev]
        cases prev with
        | none =>
          simp only [Option.bind_none]
          split_ifs at h2 with ho
          · exact ho.symm
          · exact False.elim h2
        | some p => exact h2
    rw [hEq]
    refine MeasurableSet.iUnion fun prev ↦ (ih (measurableSet_singleton prev)).inter ?_
    cases prev with
    | none => split_ifs <;> simp
    | some p => exact measurable_next110 (p + 1) (measurableSet_singleton o)

theorem measurable_nextOne (start : ℕ) : Measurable fun β : Cantor ↦ nextOne β start := by
  classical
  refine measurable_of_preimage_singleton fun o ↦ ?_
  have hhit : ∀ p : ℕ, MeasurableSet {β : Cantor | p ≥ start + 1 ∧ β p = true} := fun p ↦ by
    by_cases hp : p ≥ start + 1
    · have : {β : Cantor | p ≥ start + 1 ∧ β p = true} = {β : Cantor | β p = true} := by
        ext β; simp only [ge_iff_le, hp, true_and, mem_ofPred_eq]
      rw [this]; exact (measurableSet_singleton true).preimage (measurable_pi_apply p)
    · have : {β : Cantor | p ≥ start + 1 ∧ β p = true} = ∅ := by ext β; simp only [ge_iff_le, hp,
        false_and, ofPred_false, mem_empty_iff_false]
      rw [this]; exact MeasurableSet.empty
  cases o with
  | none =>
    have hEq : (fun β ↦ nextOne β start) ⁻¹' {none} =
        ⋂ p : ℕ, {β : Cantor | p ≥ start + 1 ∧ β p = true}ᶜ := by
      ext β
      simp only [mem_preimage, mem_singleton_iff, mem_iInter, mem_compl_iff, mem_ofPred_eq, nextOne]
      split_ifs with h
      · simp only [false_iff, not_forall, not_not]
        exact h
      · simp only [true_iff]
        intro p hp
        exact h ⟨p, hp⟩
    rw [hEq]
    exact MeasurableSet.iInter fun p ↦ (hhit p).compl
  | some m =>
    have hEq : (fun β ↦ nextOne β start) ⁻¹' {some m} =
        {β : Cantor | m ≥ start + 1 ∧ β m = true} ∩
        ⋂ j ∈ Finset.range m, {β : Cantor | j ≥ start + 1 ∧ β j = true}ᶜ := by
      ext β
      simp only [mem_preimage, mem_singleton_iff, mem_inter_iff, mem_iInter, Finset.mem_range,
        mem_compl_iff, mem_ofPred_eq, nextOne]
      split_ifs with h
      · rw [Option.some.injEq, Nat.find_eq_iff]
      · simp only [false_iff, not_and]
        intro h1; exact False.elim (h ⟨m, h1⟩)
    rw [hEq]
    exact (hhit m).inter (MeasurableSet.biInter (Set.to_countable _) fun j _ ↦
      (hhit j).compl)

theorem measurable_blueOnePos (k₀ n : ℕ) : Measurable fun β : Cantor ↦ blueOnePos β k₀ n := by
  induction n with
  | zero => exact measurable_const
  | succ n ih =>
    refine measurable_of_preimage_singleton fun o ↦ ?_
    have hEq : (fun β ↦ blueOnePos β k₀ (n + 1)) ⁻¹' {o} =
        ⋃ prev : Option ℕ,
          ((fun β ↦ blueOnePos β k₀ n) ⁻¹' {prev}) ∩
          match prev with
          | none => if o = none then univ else ∅
          | some p => (fun β ↦ nextOne β p) ⁻¹' {o} := by
      ext β
      simp only [mem_preimage, mem_singleton_iff, mem_iUnion, mem_inter_iff, blueOnePos]
      constructor
      · intro h
        refine ⟨blueOnePos β k₀ n, rfl, ?_⟩
        cases hprev : blueOnePos β k₀ n with
        | none => rw [hprev] at h; simp only [h.symm, Option.bind_none, ↓reduceIte, mem_univ]
        | some p => rw [hprev] at h; exact h
      · rintro ⟨prev, hprev, h2⟩
        rw [hprev]
        cases prev with
        | none =>
          simp only [Option.bind_none]
          split_ifs at h2 with ho
          · exact ho.symm
          · exact False.elim h2
        | some p => exact h2
    rw [hEq]
    refine MeasurableSet.iUnion fun prev ↦ (ih (measurableSet_singleton prev)).inter ?_
    cases prev with
    | none => split_ifs <;> simp
    | some p => exact measurable_nextOne p (measurableSet_singleton o)

/-- Domain of the `j`-th partial Borel decoder `b_j` on `ℝ`:
even `j = 2 * k₀` tries red decoding from index `k₀`;
odd `j = 2 * k₀ + 1` tries blue decoding from index `k₀`. -/
def decoderDom (j : ℕ) : Set ℝ :=
  if j % 2 = 0 then
    {t | ∀ n, (redBitPos (binExpand t) (j / 2) n).isSome}
  else
    {t | ∀ n, (blueOnePos (binExpand t) (j / 2) n).isSome}

/-- The `j`-th partial Borel decoder `b_j : ℝ → Cantor`. -/
noncomputable def decoder (j : ℕ) (t : ℝ) : Cantor :=
  if j % 2 = 0 then
    fun n ↦ match redBitPos (binExpand t) (j / 2) n with
      | some p => binExpand t p
      | none => false
  else
    fun n ↦ match blueOnePos (binExpand t) (j / 2) n, blueOnePos (binExpand t) (j / 2) (n + 1) with
      | some p₁, some p₂ => decide ((p₂ - p₁ - 1) % 2 = 1)
      | _, _ => false

theorem measurableSet_decoderDom (j : ℕ) : MeasurableSet (decoderDom j) := by
  simp only [decoderDom]
  split_ifs
  · have hEq : {t : ℝ | ∀ n, (redBitPos (binExpand t) (j / 2) n).isSome} =
        ⋂ n : ℕ, ((fun t ↦ redBitPos (binExpand t) (j / 2) n) ⁻¹' {none})ᶜ := by
      ext t; simp only [Option.isSome_iff_ne_none, ne_eq, mem_ofPred_eq, mem_iInter, mem_compl_iff,
          mem_preimage, mem_singleton_iff]
    rw [hEq]
    exact MeasurableSet.iInter fun n ↦
      (((measurable_redBitPos (j / 2) n).comp measurable_binExpand)
        (measurableSet_singleton none)).compl
  · have hEq : {t : ℝ | ∀ n, (blueOnePos (binExpand t) (j / 2) n).isSome} =
        ⋂ n : ℕ, ((fun t ↦ blueOnePos (binExpand t) (j / 2) n) ⁻¹' {none})ᶜ := by
      ext t; simp only [Option.isSome_iff_ne_none, ne_eq, mem_ofPred_eq, mem_iInter, mem_compl_iff,
          mem_preimage, mem_singleton_iff]
    rw [hEq]
    exact MeasurableSet.iInter fun n ↦
      (((measurable_blueOnePos (j / 2) n).comp measurable_binExpand)
        (measurableSet_singleton none)).compl

theorem measurable_decoder (j : ℕ) : Measurable (decoder j) := by
  refine measurable_pi_iff.mpr fun n ↦ ?_
  simp only [decoder]
  split_ifs
  · refine measurable_of_preimage_singleton fun b ↦ ?_
    have hEq : (fun t : ℝ ↦ match redBitPos (binExpand t) (j / 2) n with
        | some p => binExpand t p | none => false) ⁻¹' {b} =
        ((fun t ↦ redBitPos (binExpand t) (j / 2) n) ⁻¹' {none} ∩ if b = false then univ else ∅) ∪
        ⋃ p : ℕ, ((fun t ↦ redBitPos (binExpand t) (j / 2) n) ⁻¹' {some p} ∩
          (fun t ↦ binExpand t p) ⁻¹' {b}) := by
      ext t
      simp only [mem_preimage, mem_singleton_iff, mem_union, mem_inter_iff, mem_iUnion]
      cases h : redBitPos (binExpand t) (j / 2) n with
      | none =>
        simp only [reduceCtorEq, false_and, exists_false, or_false, true_and]
        split_ifs with hb <;> simp [hb]
      | some p =>
        simp only [reduceCtorEq, false_and, false_or, Option.some.injEq]
        exact ⟨fun ht ↦ ⟨p, rfl, ht⟩, fun ⟨_, hp, ht⟩ ↦ hp ▸ ht⟩
    refine hEq ▸ (((((measurable_redBitPos (j / 2) n).comp measurable_binExpand)
        (measurableSet_singleton none)).inter (by split_ifs <;> simp))).union ?_
    exact MeasurableSet.iUnion fun p ↦
      (((measurable_redBitPos (j / 2) n).comp measurable_binExpand)
        (measurableSet_singleton (some p))).inter
        (((measurable_pi_apply p).comp measurable_binExpand) (measurableSet_singleton b))
  · have hpair : Measurable fun t : ℝ ↦
        (blueOnePos (binExpand t) (j / 2) n, blueOnePos (binExpand t) (j / 2) (n + 1)) :=
      ((measurable_blueOnePos (j / 2) n).comp measurable_binExpand).prodMk
        ((measurable_blueOnePos (j / 2) (n + 1)).comp measurable_binExpand)
    exact (measurable_of_countable fun o : Option ℕ × Option ℕ ↦
      match o.1, o.2 with
      | some p₁, some p₂ => decide ((p₂ - p₁ - 1) % 2 = 1)
      | _, _ => false).comp hpair

/-- Single-step helper for red-case decoding: given a prefix `s`, bit `bit`, gap `gap ≥ 2`,
and `hasNo11 v`, if `β` extends `s ++ 0^gap ++ [1,1,0,bit,0,0] ++ v ++ [0]` and has no `11`
from `startPos` up to `s.length`, then `next110 β startPos` lands on `bit` and there is no `11`
between that bit and the end of the extended prefix. -/
private theorem decode_red_step {β : Cantor} {s v : List Bool} {bit : Bool} {gap startPos : ℕ}
    (hgap : 2 ≤ gap) (hv11 : hasNo11 v = true)
    (hstart : startPos ≤ s.length)
    (hprev : ∀ q, startPos ≤ q → q + 1 < s.length → ¬(β q = true ∧ β (q + 1) = true))
    (hcyl : β ∈ cylinder (s ++ List.replicate gap false ++ [true, true, false, bit, false] ++
      [false] ++ v ++ [false])) :
    let marker := s.length + gap
    next110 β startPos = some (marker + 3) ∧
    β (marker + 3) = bit ∧
    marker + 3 + 1 < (s ++ List.replicate gap false ++ [true, true, false, bit, false] ++
      [false] ++ v ++ [false]).length ∧
    ∀ q, marker + 3 + 1 ≤ q →
      q + 1 < (s ++ List.replicate gap false ++ [true, true, false, bit, false] ++
        [false] ++ v ++ [false]).length → ¬(β q = true ∧ β (q + 1) = true) := by
  classical
  set prescribed := s ++ List.replicate gap false ++ [true, true, false, bit, false]
  set marker := s.length + gap
  have hβ_lt : ∀ j (hj : j < (prescribed ++ [false] ++ v ++ [false]).length),
      β j = (prescribed ++ [false] ++ v ++ [false])[j]'hj :=
    fun j hj ↦ mem_cylinder_iff.mp hcyl j hj
  have hlen : (prescribed ++ [false] ++ v ++ [false]).length = marker + 6 + v.length + 1 := by
    simp only [prescribed, marker, List.length_append, List.length_replicate,
      List.length_cons, List.length_nil]
  have hzeros_gap : ∀ q, s.length ≤ q → q < marker → β q = false := by
    intro q hq1 hq2
    rw [hβ_lt q (by omega)]
    simp only [prescribed, List.append_assoc]
    rw [List.getElem_append_right hq1,
      List.getElem_append_left (by simp only [List.length_replicate, marker] at hq2 ⊢; omega),
      List.getElem_replicate]
  have hget_off : ∀ j (hj : j < 6),
      β (marker + j) = ([true, true, false, bit, false, false] : List Bool)[j]'hj := by
    intro j hj
    rw [hβ_lt (marker + j) (by omega)]
    simp only [prescribed, List.append_assoc]
    rw [List.getElem_append_right (by simp only [marker]; omega),
      List.getElem_append_right (by simp only [List.length_replicate, marker]; omega)]
    have hidx : marker + j - s.length - gap = j := by simp only [marker]; omega
    simp only [List.length_replicate, hidx]
    change ([true, true, false, bit, false, false] ++ (v ++ [false]))[j]'_ = _
    rw [List.getElem_append_left (by simp; omega)]
  have hnext : next110 β startPos = some (marker + 3) := by
    have hle : startPos ≤ marker := by omega
    have hex110 : ∃ p ≥ startPos, β p = true ∧ β (p + 1) = true ∧ β (p + 2) = false :=
      ⟨marker, hle, hget_off 0 (by omega), hget_off 1 (by omega), hget_off 2 (by omega)⟩
    simp only [next110, dite_eq_left hex110, Option.some.injEq]
    have hfind : Nat.find hex110 = marker := by
      rw [Nat.find_eq_iff]
      refine ⟨⟨hle, hget_off 0 (by omega), hget_off 1 (by omega),
        hget_off 2 (by omega)⟩, fun q hq ⟨hq1, hqt1, hqt2, _⟩ ↦ ?_⟩
      by_cases hqs : q + 1 < s.length
      · exact hprev q hq1 hqs ⟨hqt1, hqt2⟩
      · by_cases hqs2 : q + 1 = s.length
        · have hβ_s : β s.length = false := hzeros_gap s.length le_rfl (by omega)
          rw [hqs2, hβ_s] at hqt2; exact absurd hqt2 (by decide)
        · have hβ_q : β q = false := hzeros_gap q (by omega) hq
          rw [hβ_q] at hqt1; exact absurd hqt1 (by decide)
    omega
  refine ⟨hnext, hget_off 3 (by omega), by omega, ?_⟩
  intro q hq1 hq2
  by_cases hq4 : q = marker + 4
  · subst hq4; simp only [hget_off 4 (by omega), List.getElem_cons_succ, List.getElem_cons_zero,
      Bool.false_eq_true, false_and, not_false_eq_true]
  · by_cases hq5 : q = marker + 5
    · subst hq5; simp only [hget_off 5 (by omega), List.getElem_cons_succ, List.getElem_cons_zero,
        Bool.false_eq_true, false_and, not_false_eq_true]
    · have hq6 : marker + 6 ≤ q := by omega
      have hlen_pre : (prescribed ++ [false]).length = marker + 6 := by
        simp only [prescribed, marker, List.length_append, List.length_replicate,
          List.length_cons, List.length_nil]
      by_cases hqlast : q + 1 = marker + 6 + v.length
      · have hβlast : β (q + 1) = false := by
          rw [hβ_lt (q + 1) (by omega)]
          rw [List.getElem_append_right (by rw [List.length_append, hlen_pre]; omega)]
          simp only [List.append_assoc, List.cons_append, List.nil_append, List.length_append,
              List.length_cons, List.getElem_singleton]
        simp only [hβlast, Bool.false_eq_true, and_false, not_false_eq_true]
      · have hqv : q - (marker + 6) + 1 < v.length := by omega
        have hβq : β q = v[q - (marker + 6)]'(by omega) := by
          rw [hβ_lt q (by omega)]
          rw [List.getElem_append_left (by rw [List.length_append, hlen_pre]; omega),
            List.getElem_append_right (by omega)]
          congr 1; omega
        have hβq1 : β (q + 1) = v[q - (marker + 6) + 1]'hqv := by
          rw [hβ_lt (q + 1) (by omega)]
          rw [List.getElem_append_left (by rw [List.length_append, hlen_pre]; omega),
            List.getElem_append_right (by omega)]
          congr 1; omega
        rw [hβq, hβq1]
        exact (hasNo11_iff v).mp hv11 _ hqv

/-- Helper for Lemma 3 (2): decode `a` from an infinite branch in the red case. -/
private theorem decode_red_branch {a : Cantor} {c : ℕ → Bool} {side : Bool}
    {y : cylinder (baseWord c)} {t : ℝ}
    (hinf : ∀ n, (traceStep a c side y.val n).isSome)
    (hbin : binExpand t = branchBits a c side y.val) (hred : IsRedColoring c) :
    ∃ j : ℕ, t ∈ decoderDom j ∧ decoder j t = a := by
  classical
  set β := branchBits a c side y.val
  let pAt : ℕ → List ℕ := fun n ↦ (traceStep a c side y.val n).get (hinf n)
  have hpAt_eq : ∀ n, traceStep a c side y.val n = some (pAt n) := fun n ↦
    (Option.some_get (hinf n)).symm
  have hpAt_len : ∀ n, (pAt n).length = n := fun n ↦
    (traceStep_spec y.property n (pAt n) (hpAt_eq n)).1
  have hpAt_step : ∀ n, ∃ i, pAt (n + 1) = i :: pAt n := fun n ↦ by
    have h1 := hpAt_eq (n + 1)
    simp only [traceStep, hpAt_eq n] at h1
    split_ifs at h1 with hcond
    · exact ⟨_, (Option.some.inj h1).symm⟩
  have hβ_pref : ∀ n, β ∈ cylinder (nodeData a c side (pAt n)).2.2 := fun n ↦
    branchBits_mem_cylinder hinf n (hpAt_eq n)
  let k₀ := (rootNode c side).2.2.length
  have hclaim : ∀ n, ∃ pos,
      redBitPos β k₀ n = some pos ∧
      β pos = a n ∧
      pos + 1 < (nodeData a c side (pAt (n + 1))).2.2.length ∧
      ∀ q, pos + 1 ≤ q → q + 1 < (nodeData a c side (pAt (n + 1))).2.2.length →
        ¬(β q = true ∧ β (q + 1) = true) := by
    intro n
    induction n with
    | zero =>
      obtain ⟨i, hi⟩ := hpAt_step 0
      have hp0 : pAt 0 = [] := by
        have := hpAt_eq 0; simp [traceStep] at this; exact this.symm
      rcases hr0 : rootNode c side with ⟨V0, pt0, s0⟩
      have hk₀ : k₀ = s0.length := by simp only [hr0, k₀]
      set prescribed := s0 ++ List.replicate (0 + i + 2) false ++
        [true, true, false, a 0, false]
      have hex := exists_isValidRedChoice (V := childCyl V0 (pickPt pt0) i)
        (w := prescribed) hred
      set v := enumWord (Nat.unpair (Nat.find hex)).2
      have hs1 : (nodeData a c side (pAt 1)).2.2 =
          prescribed ++ [false] ++ v ++ [false] := by
        rw [hi, hp0]
        simp only [nodeData, hr0, childNode, decide_eq_true hred, ↓reduceIte, List.length_nil]
        change (pickRedStep (childCyl V0 (pickPt pt0) i) prescribed c).2 = _
        simp only [pickRedStep, dite_eq_left hex, v]
      have hres := decode_red_step (β := β) (s := s0) (v := v) (bit := a 0)
        (gap := 0 + i + 2) (startPos := k₀) (by omega) (Nat.find_spec hex).2.2.1 (by omega)
        (fun q hq1 hq2 ↦ by omega) (hs1 ▸ hβ_pref 1)
      refine ⟨s0.length + (0 + i + 2) + 3, hres.1, hres.2.1, ?_, ?_⟩
      · rw [hs1]; exact hres.2.2.1
      · intro q hq1 hq2; rw [hs1] at hq2; exact hres.2.2.2 q hq1 hq2
    | succ n ih =>
      obtain ⟨prevPos, hprevPos, _, hprev_lt, hprev_no11⟩ := ih
      obtain ⟨i, hi⟩ := hpAt_step (n + 1)
      set pn := pAt (n + 1)
      have hpn_len : pn.length = n + 1 := hpAt_len (n + 1)
      rcases hnd : nodeData a c side pn with ⟨V', ptIdx, s⟩
      have hs_eq : (nodeData a c side pn).2.2 = s := by simp only [hnd]
      set prescribed := s ++ List.replicate (pn.length + i + 2) false ++
        [true, true, false, a pn.length, false]
      have hex := exists_isValidRedChoice (V := childCyl V' (pickPt ptIdx) i)
        (w := prescribed) hred
      set v := enumWord (Nat.unpair (Nat.find hex)).2
      have hs_next : (nodeData a c side (pAt (n + 2))).2.2 =
          prescribed ++ [false] ++ v ++ [false] := by
        rw [hi]
        simp only [nodeData, hnd, childNode, decide_eq_true hred, ↓reduceIte]
        change (pickRedStep (childCyl V' (pickPt ptIdx) i) prescribed c).2 = _
        simp only [pickRedStep, dite_eq_left hex, v]
      have hres := decode_red_step (β := β) (s := s) (v := v) (bit := a pn.length)
        (gap := pn.length + i + 2) (startPos := prevPos + 1) (by omega)
        (Nat.find_spec hex).2.2.1 (by rw [hs_eq] at hprev_lt; omega)
        (fun q hq1 hq2 ↦ hprev_no11 q hq1 (hs_eq.symm ▸ hq2)) (hs_next ▸ hβ_pref (n + 2))
      refine ⟨s.length + (pn.length + i + 2) + 3, by simp [redBitPos, hprevPos, hres.1],
        hpn_len ▸ hres.2.1, ?_, ?_⟩
      · rw [hs_next]; exact hres.2.2.1
      · intro q hq1 hq2; rw [hs_next] at hq2; exact hres.2.2.2 q hq1 hq2
  have hdiv : 2 * k₀ / 2 = k₀ := Nat.mul_div_right k₀ (by omega)
  have hmod : 2 * k₀ % 2 = 0 := Nat.mul_mod_right 2 k₀
  refine ⟨2 * k₀, ?_, ?_⟩
  · simp only [decoderDom, hmod, ↓reduceIte, hdiv]
    change ∀ n, (redBitPos (binExpand t) k₀ n).isSome
    rw [hbin]
    intro n
    obtain ⟨pos, hpos, _⟩ := hclaim n
    simp only [hpos, Option.isSome_some]
  · ext n
    simp only [decoder, hmod, ↓reduceIte, hdiv, hbin]
    obtain ⟨pos, hpos, hbit, _⟩ := hclaim n
    simp only [hpos, hbit]

/-- Helper for Lemma 3 (2): decode `a` from an infinite branch in the blue case. -/
private theorem decode_blue_branch {a : Cantor} {c : ℕ → Bool} {side : Bool}
    {y : cylinder (baseWord c)} {t : ℝ}
    (hinf : ∀ n, (traceStep a c side y.val n).isSome)
    (hbin : binExpand t = branchBits a c side y.val) (hred : ¬IsRedColoring c) :
    ∃ j : ℕ, t ∈ decoderDom j ∧ decoder j t = a := by
  classical
  set β := branchBits a c side y.val
  let pAt : ℕ → List ℕ := fun n ↦ (traceStep a c side y.val n).get (hinf n)
  have hpAt_eq : ∀ n, traceStep a c side y.val n = some (pAt n) := fun n ↦
    (Option.some_get (hinf n)).symm
  have hpAt_len : ∀ n, (pAt n).length = n := fun n ↦
    (traceStep_spec y.property n (pAt n) (hpAt_eq n)).1
  have hpAt_step : ∀ n, ∃ i, pAt (n + 1) = i :: pAt n := fun n ↦ by
    have h1 := hpAt_eq (n + 1)
    simp only [traceStep, hpAt_eq n] at h1
    split_ifs at h1 with hcond
    · exact ⟨_, (Option.some.inj h1).symm⟩
  have hβ_pref : ∀ n, β ∈ cylinder (nodeData a c side (pAt n)).2.2 := fun n ↦
    branchBits_mem_cylinder hinf n (hpAt_eq n)
  let k₀ := lastTrueIdx (rootNode c side).2.2
  have hpos_ind : ∀ n,
      blueOnePos β k₀ n = some (lastTrueIdx (nodeData a c side (pAt n)).2.2) := by
    intro n
    induction n with
    | zero =>
      have hp0 : pAt 0 = [] := by
        have := hpAt_eq 0; simp [traceStep] at this; exact this.symm
      simp only [blueOnePos, hp0, nodeData, k₀]
    | succ n ih =>
      obtain ⟨i, hi⟩ := hpAt_step n
      set pn := pAt n
      rcases hnd : nodeData a c side pn with ⟨V', ptIdx, s⟩
      have hs_eq : (nodeData a c side pn).2.2 = s := by simp only [hnd]
      have htrue_s : true ∈ s := hs_eq ▸ (nodeData_invariants a c side pn).2.2.1
      have htz_lt : trailingZeros s < s.length := trailingZeros_lt_length_of_mem_true htrue_s
      set m0 := pn.length + i + 2
      set targetParity := if a pn.length then 1 else 0
      set m := if (trailingZeros s + m0) % 2 == targetParity then m0 else m0 + 1
      have hs_next : (nodeData a c side (pAt (n + 1))).2.2 =
          s ++ List.replicate m false ++ [true, false] := by
        rw [hi]
        simp only [nodeData, hnd, childNode, decide_eq_false hred, Bool.false_eq_true, ↓reduceIte]
        rfl
      have hcyl := hβ_pref (n + 1)
      rw [hs_next] at hcyl
      have hlast_next : lastTrueIdx (s ++ List.replicate m false ++ [true, false]) =
          s.length + m := by
        simp only [lastTrueIdx, trailingZeros_append_true_false, List.length_append,
          List.length_replicate, List.length_cons, List.length_nil]
        omega
      have hβ_true : β (s.length + m) = true := by
        have hlt : s.length + m < (s ++ List.replicate m false ++ [true, false]).length := by
          simp only [List.append_assoc, List.length_append, List.length_replicate,
              List.length_cons, List.length_nil, zero_add, Nat.reduceAdd, add_lt_add_iff_left,
              lt_add_iff_pos_right, Order.lt_two_iff, zero_le]
        have h1 := mem_cylinder_iff.mp hcyl (s.length + m) hlt
        rw [h1]
        rw [List.getElem_append_right (by rw [List.length_append, List.length_replicate])]
        simp only [List.length_append, List.length_replicate, tsub_self, List.getElem_cons_zero]
      have hβ_between : ∀ q, lastTrueIdx s < q → q < s.length + m → β q = false := by
        intro q hq1 hq2
        have hlt : q < (s ++ List.replicate m false ++ [true, false]).length := by
          simp; omega
        have h1 := mem_cylinder_iff.mp hcyl q hlt
        rw [h1]
        have hlt1 : q < (s ++ List.replicate m false).length := by
          rw [List.length_append, List.length_replicate]; omega
        rw [List.getElem_append_left hlt1]
        by_cases hqs : q < s.length
        · rw [List.getElem_append_left hqs]
          exact getElem_gt_lastTrueIdx htrue_s hq1 hqs
        · rw [List.getElem_append_right (by omega), List.getElem_replicate]
      have hnext : nextOne β (lastTrueIdx s) = some (s.length + m) := by
        have hgt : s.length + m ≥ lastTrueIdx s + 1 := by
          unfold lastTrueIdx; omega
        have hex1 : ∃ p ≥ lastTrueIdx s + 1, β p = true := ⟨s.length + m, hgt, hβ_true⟩
        simp only [nextOne, dite_eq_left hex1, Option.some.injEq]
        rw [Nat.find_eq_iff]
        refine ⟨⟨hgt, hβ_true⟩, fun q hq ⟨hq1, hqt⟩ ↦ ?_⟩
        have := hβ_between q (by omega) hq
        rw [this] at hqt; exact absurd hqt (by decide)
      simp only [blueOnePos, ih, hs_eq, Option.bind_some, hnext, hs_next, hlast_next]
  have hdiv : (2 * k₀ + 1) / 2 = k₀ := by omega
  have hmod : (2 * k₀ + 1) % 2 ≠ 0 := by omega
  refine ⟨2 * k₀ + 1, ?_, ?_⟩
  · simp only [decoderDom, hmod, ↓reduceIte, hdiv]
    change ∀ n, (blueOnePos (binExpand t) k₀ n).isSome
    rw [hbin]
    intro n
    simp only [hpos_ind n, Option.isSome_some]
  · ext n
    simp only [decoder, hmod, ↓reduceIte, hdiv, hbin, hpos_ind n, hpos_ind (n + 1)]
    obtain ⟨i, hi⟩ := hpAt_step n
    set pn := pAt n
    have hpn_len : pn.length = n := hpAt_len n
    rcases hnd : nodeData a c side pn with ⟨V', ptIdx, s⟩
    have hs_eq : (nodeData a c side pn).2.2 = s := by simp only [hnd]
    have htrue_s : true ∈ s := hs_eq ▸ (nodeData_invariants a c side pn).2.2.1
    have htz_lt : trailingZeros s < s.length := trailingZeros_lt_length_of_mem_true htrue_s
    set m0 := pn.length + i + 2
    set targetParity := if a pn.length then 1 else 0
    set m := if (trailingZeros s + m0) % 2 == targetParity then m0 else m0 + 1
    have hs_next : (nodeData a c side (pAt (n + 1))).2.2 =
        s ++ List.replicate m false ++ [true, false] := by
      rw [hi]
      simp only [nodeData, hnd, childNode, decide_eq_false hred, Bool.false_eq_true, ↓reduceIte]
      rfl
    dsimp only
    rw [hs_next]
    have hlast_next : lastTrueIdx (s ++ List.replicate m false ++ [true, false]) =
        s.length + m := by
      simp only [lastTrueIdx, trailingZeros_append_true_false, List.length_append,
        List.length_replicate, List.length_cons, List.length_nil]
      omega
    rw [hlast_next]
    have hdiff : s.length + m - lastTrueIdx s - 1 = trailingZeros s + m := by
      unfold lastTrueIdx; omega
    rw [hdiff]
    have hpar : (trailingZeros s + m) % 2 = targetParity := by
      simp only [m]
      split_ifs with hcond
      · exact beq_iff_eq.mp hcond
      · have hne : (trailingZeros s + m0) % 2 ≠ targetParity := by
          simpa only [ne_eq, beq_iff_eq] using hcond
        have htp : targetParity = 0 ∨ targetParity = 1 := by
          simp only [targetParity]; split_ifs <;> simp
        omega
    rw [hpar]
    simp only [targetParity, hpn_len]
    cases a n <;> simp

/-- Lemma 3 (2): every unmarked point `(x, t) ∈ (codePair a c).carrier \ D` has its height `t`
in `decoderDom j` with `decoder j t = a` for some `j : ℕ`. -/
theorem exists_decoder_of_mem_codePair_sdiff_D {a : Cantor} {c : ℕ → Bool}
    {x : Cantor} {t : Set.Ioo (0 : ℝ) 1}
    (hmem : openChart (x, t) ∈ (codePair a c).carrier \ D) :
    ∃ j : ℕ, t.val ∈ decoderDom j ∧ decoder j t.val = a := by
  classical
  have hside : ∀ side : Bool, ∀ y : cylinder (baseWord c),
      openChart (y.val, graphFun a c side y) = openChart (x, t) →
      openChart (x, t) ∉ D →
      ∃ j : ℕ, t.val ∈ decoderDom j ∧ decoder j t.val = a := by
    intro side y hEq hnotD
    have hgt : (graphFun a c side y).val = t.val :=
      congrArg (fun p : Cantor × Set.Ioo (0 : ℝ) 1 ↦ p.2.val) (openChart_injective hEq)
    have hinf : ∀ n, (traceStep a c side y.val n).isSome := by
      intro n
      rw [Option.isSome_iff_ne_none]
      intro hnone
      have hex : ∃ m, traceStep a c side y.val m = none := ⟨n, hnone⟩
      set m := Nat.find hex
      have hm_none : traceStep a c side y.val m = none := Nat.find_spec hex
      have hm_pos : 0 < m := by
        by_contra h0
        have : m = 0 := by omega
        rw [this] at hm_none; simp only [traceStep, reduceCtorEq] at hm_none
      obtain ⟨p, hp⟩ := Option.ne_none_iff_exists'.mp
        (Nat.find_min hex (show m - 1 < m by omega))
      have hyeq : y.val = pickPt (nodeData a c side p).2.1 :=
        (traceStep_succ_none_iff hp (traceStep_spec y.property (m - 1) p hp).2).mp
          (by rwa [Nat.sub_add_cancel hm_pos])
      obtain ⟨hy', hD⟩ := markedPt_mem_graph a c side p
      have hysub : y = ⟨pickPt (nodeData a c side p).2.1, hy'⟩ := Subtype.ext hyeq
      rw [hysub, hD] at hEq
      exact hnotD (hEq ▸ mem_range_self _)
    have hnot_none : ¬∃ n, traceStep a c side y.val n = none := by
      rintro ⟨n, hn⟩; have := hinf n; rw [hn] at this; simp only [Option.isSome_none,
          Bool.false_eq_true] at this
    have ht_eq : t.val = binReal (branchBits a c side y.val) := by
      rw [← hgt]; simp only [graphFun, graphVal, one_div, dite_eq_right hnot_none]
    obtain ⟨_, hzeros⟩ := branchBits_infinite_properties hinf
    have hinf_false : ∀ N, ∃ k ≥ N, branchBits a c side y.val k = false := fun N ↦ by
      obtain ⟨k, hk, hblk⟩ := hzeros 1 N
      exact ⟨k, hk, hblk 0 (by omega)⟩
    have hbin : binExpand t.val = branchBits a c side y.val := ht_eq ▸ binExpand_binReal hinf_false
    by_cases hred : IsRedColoring c
    · exact decode_red_branch hinf hbin hred
    · exact decode_blue_branch hinf hbin hred
  rcases hmem.1 with ⟨y, hy⟩ | ⟨y, hy⟩
  · exact hside false y hy hmem.2
  · exact hside true y hy hmem.2

/-! ### Borel measurability of membership in `(codePair a c).carrier` -/

/-- Each graph of `codePair a c` is the closure in `K` of its countable set of assigned
marked points `p ↦ markedPt (nodeData a c side p).2.1`. -/
theorem graph_eq_closure_assigned (a : Cantor) (c : ℕ → Bool) (side : Bool) :
    (range fun x : cylinder (baseWord c) ↦ openChart (x.val, graphFun a c side x)) =
      closure (range fun p : List ℕ ↦ markedPt (nodeData a c side p).2.1) := by
  classical
  have hcomp : IsCompact (range fun x : cylinder (baseWord c) ↦
      openChart (x.val, graphFun a c side x)) := by
    have : CompactSpace (cylinder (baseWord c)) :=
      isCompact_iff_compactSpace.mp (isClosed_cylinder (baseWord c)).isCompact
    exact isCompact_range (continuous_openChart.comp
      (continuous_subtypeVal.prodMk (continuous_graphFun a c side)))
  apply Subset.antisymm
  · rintro _ ⟨x, rfl⟩
    rw [mem_closure_iff]
    intro U hUo hxU
    have hpre : IsOpen ((fun y : cylinder (baseWord c) ↦
        openChart (y.val, graphFun a c side y)) ⁻¹' U) :=
      hUo.preimage (continuous_openChart.comp
        (continuous_subtypeVal.prodMk (continuous_graphFun a c side)))
    obtain ⟨y, hyU, hyD⟩ := (dense_iff_inter_open.mp (dense_assigned_graph a c side)) _
      hpre ⟨x, hxU⟩
    -- `y` is an assigned point of some node `p` (otherwise irrational height, contradicting `hyD`).
    have hex : ∃ m, traceStep a c side y.val m = none := by
      by_contra hno
      have hinf : ∀ m, (traceStep a c side y.val m).isSome := by
        intro m; rw [Option.isSome_iff_ne_none]; intro h; exact hno ⟨m, h⟩
      have hval : (graphFun a c side y).val = binReal (branchBits a c side y.val) := by
        simp only [graphFun, graphVal, one_div, dite_eq_right hno]
      obtain ⟨htrue, hzeros⟩ := branchBits_infinite_properties hinf
      have hirr : Irrational (graphFun a c side y).val := hval ▸ irrational_binReal htrue hzeros
      obtain ⟨n, hn⟩ := hyD
      have hht : (graphFun a c side y).val = (markedHeight n).val :=
        congrArg (fun p : Cantor × Set.Ioo (0 : ℝ) 1 ↦ p.2.val) (openChart_injective hn.symm)
      rw [hht] at hirr
      obtain ⟨_, _, k, m, hq⟩ := (enumTask n).1.property
      exact hirr ⟨(m : ℚ) / (2 : ℚ) ^ k, by push_cast; exact hq.symm⟩
    set m := Nat.find hex
    have hm_none : traceStep a c side y.val m = none := Nat.find_spec hex
    have hm_pos : 0 < m := by
      by_contra h0; have : m = 0 := by omega
      rw [this] at hm_none; simp only [traceStep, reduceCtorEq] at hm_none
    obtain ⟨p, hp⟩ := Option.ne_none_iff_exists'.mp (Nat.find_min hex (show m - 1 < m by omega))
    have hyeq : y.val = pickPt (nodeData a c side p).2.1 :=
      (traceStep_succ_none_iff hp (traceStep_spec y.property (m - 1) p hp).2).mp
        (by rwa [Nat.sub_add_cancel hm_pos])
    obtain ⟨hy', hEq⟩ := markedPt_mem_graph a c side p
    have hysub : y = ⟨pickPt (nodeData a c side p).2.1, hy'⟩ := Subtype.ext hyeq
    refine ⟨markedPt (nodeData a c side p).2.1, ?_, mem_range_self p⟩
    have hptEq : markedPt (nodeData a c side p).2.1 = openChart (y.val, graphFun a c side y) := by
      rw [hysub]; exact hEq.symm
    rw [hptEq]
    exact hyU
  · refine closure_minimal ?_ hcomp.isClosed
    rintro _ ⟨p, rfl⟩
    obtain ⟨hx, hEq⟩ := markedPt_mem_graph a c side p
    exact ⟨⟨pickPt (nodeData a c side p).2.1, hx⟩, hEq⟩

/-- The membership relation `{((a, c), u) | u ∈ (codePair a c).carrier}` is Borel measurable
in `(Cantor × (ℕ → Bool)) × K`. -/
theorem measurableSet_mem_codePair :
    MeasurableSet {p : (Cantor × (ℕ → Bool)) × K | p.2 ∈ (codePair p.1.1 p.1.2).carrier} := by
  have hside : ∀ side : Bool,
      MeasurableSet {p : (Cantor × (ℕ → Bool)) × K |
        p.2 ∈ range fun x : cylinder (baseWord p.1.2) ↦
          openChart (x.val, graphFun p.1.1 p.1.2 side x)} := by
    intro side
    -- Use a countable basis `B` of open sets in the second-countable space `K`.
    obtain ⟨B, hBcnt, _, hBbasis⟩ := TopologicalSpace.exists_countable_basis K
    have hEq : {p : (Cantor × (ℕ → Bool)) × K |
          p.2 ∈ range fun x : cylinder (baseWord p.1.2) ↦
            openChart (x.val, graphFun p.1.1 p.1.2 side x)} =
        ⋂ U ∈ B,
          (Prod.snd ⁻¹' Uᶜ) ∪
          (⋃ q : List ℕ, Prod.fst ⁻¹'
            ((fun ac : Cantor × (ℕ → Bool) ↦ markedPt (nodeData ac.1 ac.2 side q).2.1) ⁻¹' U)) := by
      ext ⟨⟨a, c⟩, u⟩
      rw [mem_ofPred_eq, graph_eq_closure_assigned a c side]
      simp only [mem_iInter, mem_union, mem_preimage, mem_compl_iff, mem_iUnion]
      constructor
      · intro hu U hUB
        by_cases huU : u ∈ U
        · right
          obtain ⟨v, hvU, ⟨q, rfl⟩⟩ := mem_closure_iff.mp hu U (hBbasis.isOpen hUB) huU
          exact ⟨q, hvU⟩
        · left; exact huU
      · intro h
        rw [mem_closure_iff]
        intro V hVo huV
        obtain ⟨U, hUB, huU, hUV⟩ := hBbasis.isOpen_iff.mp hVo u huV
        rcases h U hUB with hnot | ⟨q, hqU⟩
        · exact absurd huU hnot
        · exact ⟨markedPt (nodeData a c side q).2.1, hUV hqU, mem_range_self q⟩
    rw [hEq]
    refine MeasurableSet.biInter hBcnt fun U hUB ↦ ?_
    refine ((hBbasis.isOpen hUB).measurableSet.compl.preimage measurable_snd).union ?_
    refine MeasurableSet.iUnion fun q ↦ ?_
    have hmeas_q : Measurable fun ac : Cantor × (ℕ → Bool) ↦
        markedPt (nodeData ac.1 ac.2 side q).2.1 :=
      (measurable_of_countable fun d : NodeData ↦ markedPt d.2.1).comp
        (measurable_nodeData side q)
    exact (hmeas_q (hBbasis.isOpen hUB).measurableSet).preimage measurable_fst
  have hEq : {p : (Cantor × (ℕ → Bool)) × K | p.2 ∈ (codePair p.1.1 p.1.2).carrier} =
      {p : (Cantor × (ℕ → Bool)) × K |
        p.2 ∈ range fun x : cylinder (baseWord p.1.2) ↦
          openChart (x.val, graphFun p.1.1 p.1.2 false x)} ∪
      {p : (Cantor × (ℕ → Bool)) × K |
        p.2 ∈ range fun x : cylinder (baseWord p.1.2) ↦
          openChart (x.val, graphFun p.1.1 p.1.2 true x)} := by
    ext ⟨⟨a, c⟩, u⟩
    rfl
  rw [hEq]
  exact (hside false).union (hside true)

end TopologyByExample.PolishBiconnectedVL
