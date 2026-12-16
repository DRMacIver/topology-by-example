/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import TopologyByExample.Theorems.Polish.Bundle14
public import TopologyByExample.Theorems.PolishBiconnectedVL.Bundle02

/-!
# `TopologyByExample.Theorems.PolishBiconnectedVL.Bundle03`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
section _Consolidated_001

/-!
# The totally disconnected Polish jump-strip `Z` (Lemma 5)

This module formalises Section 4 of Vinicius de Oliveira Rodrigues,
*A Polish biconnected space without a dispersion point under `V = L`*.

We equip `Cantor = ℕ → Bool` with the lexicographic order (embedded continuously and
order-preservingly into `ℝ` via the middle-thirds Cantor map), construct pairwise disjoint
countable dense sets `BSet j ⊂ Cantor` (`j : ℕ`) of two-sided limit points, form the completed
jump graphs `H_j` with isolated midpoints `M_j` arranged so that `M_j ∩ H_i = ∅` for `i ≠ j`,
and define the `G_δ` subspace
`ZSet = M_0 ∪ (Ω \ ((B_0 × ℝ) ∪ ⋃_{j ≥ 1} (H_j \ M_j)))` of `Cantor × ℝ`.

We prove that `ZSpace = ↥ZSet` is a totally disconnected Polish space, `projZ : ZSpace → Cantor`
is a continuous surjection with `projZ ⁻¹' B_0 = PStar` closed and discrete and
`projZ ⁻¹' {b_n} = {e_n}`, and establish the three coloring-detection properties of Lemma 5
via Baire category on the generic upper half-strip `W = Ω ∩ (G' × ℝ)`.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PolishBiconnectedVL

/-! ### Lexicographic order on `Cantor` via the middle-thirds embedding -/

/-- The middle-thirds Cantor embedding `Cantor → ℝ`, sending `x` to `∑' n, (2 * x n) / 3^(n+1)`. -/
def cantorOrderVal (x : Cantor) : ℝ :=
  ∑' n : ℕ, (if x n then (2 : ℝ) else 0) / (3 : ℝ) ^ (n + 1)

theorem summable_cantorOrderVal (x : Cantor) :
    Summable fun n : ℕ ↦ (if x n then (2 : ℝ) else 0) / (3 : ℝ) ^ (n + 1) := by
  have hgeom : Summable fun n : ℕ ↦ (2 / 3 : ℝ) * ((1 / 3 : ℝ) ^ n) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  refine Summable.of_nonneg_of_le (fun _ ↦ by positivity) (fun n ↦ ?_) hgeom
  have hpow : (2 : ℝ) / (3 : ℝ) ^ (n + 1) = (2 / 3 : ℝ) * ((1 / 3 : ℝ) ^ n) := by
    rw [one_div_pow, pow_succ']; ring
  split_ifs
  · exact le_of_eq hpow
  · rw [zero_div]; positivity

theorem continuous_cantorOrderVal : Continuous cantorOrderVal := by
  have hbound : Summable fun n : ℕ ↦ (2 / 3 : ℝ) * ((1 / 3 : ℝ) ^ n) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  refine continuous_tsum (fun n ↦ ?_) hbound (fun n x ↦ ?_)
  · exact ((continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (2 : ℝ) else 0)).comp
      (continuous_apply n)).div_const _
  · rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    have hpow : (2 : ℝ) / (3 : ℝ) ^ (n + 1) = (2 / 3 : ℝ) * ((1 / 3 : ℝ) ^ n) := by
      rw [one_div_pow, pow_succ']; ring
    split_ifs
    · exact le_of_eq hpow
    · rw [zero_div]; positivity

/-- Strict lexicographic order on `Cantor`. -/
def cantorLt (x y : Cantor) : Prop :=
  ∃ n : ℕ, (∀ i < n, x i = y i) ∧ x n = false ∧ y n = true

/-- Non-strict lexicographic order on `Cantor`. -/
def cantorLe (x y : Cantor) : Prop :=
  x = y ∨ cantorLt x y

theorem cantorLt_iff_orderVal_lt {x y : Cantor} :
    cantorLt x y ↔ cantorOrderVal x < cantorOrderVal y := by
  have htail_le : ∀ (z : Cantor) (n : ℕ),
      ∑' k : ℕ, (if z (n + 1 + k) then (2 : ℝ) else 0) / (3 : ℝ) ^ (n + 1 + k + 1) ≤
        1 / (3 : ℝ) ^ (n + 1) := by
    intro z n
    have hsum : Summable fun k : ℕ ↦ (2 / (3 : ℝ) ^ (n + 2)) * ((1 / 3 : ℝ) ^ k) :=
      (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
    have hval : ∑' k : ℕ, (2 / (3 : ℝ) ^ (n + 2)) * ((1 / 3 : ℝ) ^ k) = 1 / (3 : ℝ) ^ (n + 1) := by
      rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
      have hpow : (3 : ℝ) ^ (n + 2) = (3 : ℝ) ^ (n + 1) * 3 := pow_succ _ _
      rw [hpow]; ring
    rw [← hval]
    have hs : Summable fun k : ℕ ↦
        (if z (n + 1 + k) then (2 : ℝ) else 0) / (3 : ℝ) ^ (n + 1 + k + 1) :=
      (summable_cantorOrderVal z).comp_injective (add_right_injective (n + 1))
    refine hs.tsum_le_tsum (fun k ↦ ?_) hsum
    have hpow : (2 : ℝ) / (3 : ℝ) ^ (n + 1 + k + 1) =
        (2 / (3 : ℝ) ^ (n + 2)) * ((1 / 3 : ℝ) ^ k) := by
      have : n + 1 + k + 1 = (n + 2) + k := by omega
      rw [this, pow_add, one_div_pow]; ring
    split_ifs
    · exact le_of_eq hpow
    · rw [zero_div]; positivity
  have hlt_of_lex : ∀ {a b : Cantor}, cantorLt a b → cantorOrderVal a < cantorOrderVal b := by
    rintro a b ⟨n, hagree, han, hbn⟩
    have ha := (summable_cantorOrderVal a).sum_add_tsum_nat_add (n + 1)
    have hb := (summable_cantorOrderVal b).sum_add_tsum_nat_add (n + 1)
    rw [cantorOrderVal, ← ha, cantorOrderVal, ← hb]
    rw [Finset.sum_range_succ, Finset.sum_range_succ]
    have hsum_eq : ∑ i ∈ Finset.range n, (if a i then (2 : ℝ) else 0) / (3 : ℝ) ^ (i + 1) =
        ∑ i ∈ Finset.range n, (if b i then (2 : ℝ) else 0) / (3 : ℝ) ^ (i + 1) :=
      Finset.sum_congr rfl fun i hi ↦ by rw [hagree i (Finset.mem_range.mp hi)]
    rw [hsum_eq, han, hbn]
    simp only [Bool.false_eq_true, ↓reduceIte, zero_div, add_zero]
    have hcomm : ∀ z : Cantor,
        ∑' k : ℕ, (if z (k + (n + 1)) then (2 : ℝ) else 0) / (3 : ℝ) ^ (k + (n + 1) + 1) =
        ∑' k : ℕ, (if z (n + 1 + k) then (2 : ℝ) else 0) / (3 : ℝ) ^ (n + 1 + k + 1) :=
      fun z ↦ tsum_congr fun k ↦ by rw [add_comm k (n + 1)]
    rw [hcomm a, hcomm b]
    have htail_a := htail_le a n
    have htail_b :
        0 ≤ ∑' k : ℕ, (if b (n + 1 + k) then (2 : ℝ) else 0) / (3 : ℝ) ^ (n + 1 + k + 1) :=
      tsum_nonneg fun _ ↦ by positivity
    have hpos : (0 : ℝ) < 1 / (3 : ℝ) ^ (n + 1) := by positivity
    have h2 : (2 : ℝ) / (3 : ℝ) ^ (n + 1) = 2 * (1 / (3 : ℝ) ^ (n + 1)) := by ring
    linarith
  constructor
  · exact hlt_of_lex
  · intro hlt
    by_contra hnot
    by_cases hEq : x = y
    · subst hEq; exact lt_irrefl _ hlt
    · have hex : ∃ n, x n ≠ y n := by
        by_contra hall; push Not at hall; exact hEq (funext hall)
      classical
      let n := Nat.find hex
      have hagree : ∀ i < n, x i = y i := fun i hi ↦ by
        by_contra hne; exact Nat.find_min hex hi hne
      have hne : x n ≠ y n := Nat.find_spec hex
      cases hx : x n <;> cases hy : y n
      · exact hne (hx.trans hy.symm)
      · exact hnot ⟨n, hagree, hx, hy⟩
      · have hgt : cantorOrderVal y < cantorOrderVal x :=
          hlt_of_lex ⟨n, fun i hi ↦ (hagree i hi).symm, hy, hx⟩
        linarith
      · exact hne (hx.trans hy.symm)

theorem cantorOrderVal_injective : Function.Injective cantorOrderVal := by
  intro x y hEq
  by_contra hne
  have hex : ∃ n, x n ≠ y n := by
    by_contra hall; push Not at hall; exact hne (funext hall)
  classical
  let n := Nat.find hex
  have hagree : ∀ i < n, x i = y i := fun i hi ↦ by
    by_contra h; exact Nat.find_min hex hi h
  have hnen : x n ≠ y n := Nat.find_spec hex
  cases hx : x n <;> cases hy : y n
  · exact hnen (hx.trans hy.symm)
  · exact absurd hEq (ne_of_lt (cantorLt_iff_orderVal_lt.mp ⟨n, hagree, hx, hy⟩))
  · exact absurd hEq.symm (ne_of_lt (cantorLt_iff_orderVal_lt.mp
      ⟨n, fun i hi ↦ (hagree i hi).symm, hy, hx⟩))
  · exact hnen (hx.trans hy.symm)

theorem cantorOrderVal_nonneg (x : Cantor) : 0 ≤ cantorOrderVal x :=
  tsum_nonneg fun _ ↦ by positivity

theorem cantorOrderVal_le_one (x : Cantor) : cantorOrderVal x ≤ 1 := by
  have hgeom : Summable fun n : ℕ ↦ (2 / 3 : ℝ) * ((1 / 3 : ℝ) ^ n) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have hval : ∑' n : ℕ, (2 / 3 : ℝ) * ((1 / 3 : ℝ) ^ n) = 1 := by
    rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; norm_num
  rw [← hval]
  refine (summable_cantorOrderVal x).tsum_le_tsum (fun n ↦ ?_) hgeom
  have hpow : (2 : ℝ) / (3 : ℝ) ^ (n + 1) = (2 / 3 : ℝ) * ((1 / 3 : ℝ) ^ n) := by
    rw [one_div_pow, pow_succ']; ring
  split_ifs
  · exact le_of_eq hpow
  · rw [zero_div]; positivity

/-- Every nonempty open real interval `(a, b)` is uncountable (via the injective middle-thirds
Cantor embedding `cantorOrderVal`). -/
theorem not_countable_Ioo {a b : ℝ} (hab : a < b) : ¬(Set.Ioo a b).Countable := by
  intro hcnt
  let f : Cantor → ℝ := fun x ↦ a + (b - a) * (1 / 4 + cantorOrderVal x / 2)
  have hf_mem : ∀ x, f x ∈ Set.Ioo a b := fun x ↦ by
    have h0 := cantorOrderVal_nonneg x
    have h1 := cantorOrderVal_le_one x
    exact ⟨by simp only [f]; nlinarith, by simp only [f]; nlinarith⟩
  have hf_inj : Function.Injective f := fun x y hEq ↦ by
    apply cantorOrderVal_injective
    have hpos : (0 : ℝ) < b - a := sub_pos.mpr hab
    simp only [f] at hEq
    nlinarith
  have hcnt_C : (univ : Set Cantor).Countable :=
    (hcnt.preimage hf_inj).mono fun x _ ↦ hf_mem x
  rw [Set.countable_iff_exists_surjective (by exact ⟨fun _ ↦ false, mem_univ _⟩)] at hcnt_C
  obtain ⟨g, hg⟩ := hcnt_C
  let d : Cantor := fun n ↦ !(g n).val n
  obtain ⟨n, hn⟩ := hg ⟨d, mem_univ _⟩
  have hbit := congrArg (fun x : Cantor ↦ x n) (congrArg Subtype.val hn)
  simp only [d] at hbit
  cases h : (g n).val n <;> simp [h] at hbit

theorem cantorLe_iff_orderVal_le {x y : Cantor} :
    cantorLe x y ↔ cantorOrderVal x ≤ cantorOrderVal y := by
  simp only [cantorLe, cantorLt_iff_orderVal_lt, le_iff_eq_or_lt, cantorOrderVal_injective.eq_iff]

theorem isOpen_cantorLt_left (a : Cantor) : IsOpen {x : Cantor | cantorLt a x} := by
  have hEq : {x : Cantor | cantorLt a x} = cantorOrderVal ⁻¹' Ioi (cantorOrderVal a) := by
    ext x; simp [cantorLt_iff_orderVal_lt]
  rw [hEq]
  exact isOpen_Ioi.preimage continuous_cantorOrderVal

theorem isOpen_cantorLt_right (b : Cantor) : IsOpen {x : Cantor | cantorLt x b} := by
  have hEq : {x : Cantor | cantorLt x b} = cantorOrderVal ⁻¹' Iio (cantorOrderVal b) := by
    ext x; simp [cantorLt_iff_orderVal_lt]
  rw [hEq]
  exact isOpen_Iio.preimage continuous_cantorOrderVal

/-! ### Pairwise disjoint countable dense sets `BSet j` of two-sided limit points -/

/-- The unique tail for code `c : ℕ`: `false`, then `c + 2` copies of `true`, then
alternating `false, true, false, true, ...` (no `true, true` after the marker run). -/
def markerTail (c : ℕ) (k : ℕ) : Bool :=
  if k = 0 then false
  else if k ≤ c + 2 then true
  else decide ((k - (c + 2)) % 2 = 0)

/-- The `n`-th point of the `j`-th countable dense set `B_j ⊂ Cantor`. -/
def bPt (j n : ℕ) : Cantor :=
  prependWord (enumWord n) (markerTail (Nat.pair j n))

/-- The `j`-th countable dense set `B_j = range (bPt j) ⊂ Cantor`. -/
def BSet (j : ℕ) : Set Cantor :=
  range (bPt j)

theorem bPt_mem_cylinder (j n : ℕ) : bPt j n ∈ cylinder (enumWord n) :=
  prependWord_mem_cylinder (enumWord n) _

theorem dense_BSet (j : ℕ) : Dense (BSet j) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨w, -, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  obtain ⟨n, hn⟩ := enumWord_surjective w
  exact ⟨bPt j n, hwU (hn ▸ bPt_mem_cylinder j n), mem_range_self n⟩

/-- The marker block of `bPt j n` uniquely determines `(j, n)`. -/
theorem bPt_injective : Function.Injective (fun p : ℕ × ℕ ↦ bPt p.1 p.2) := by
  -- Helper: the last position `p` with `x p = true ∧ x (p + 1) = true` in `bPt j n` is
  -- `L + c + 1`, where `L = (enumWord n).length` and `c = Nat.pair j n`, and the run of `true`s
  -- ending at `L + c + 2` has exact length `c + 2`.
  have hlast : ∀ (j n : ℕ),
      let L := (enumWord n).length
      let c := Nat.pair j n
      let x := bPt j n
      x L = false ∧
      (∀ k, 1 ≤ k → k ≤ c + 2 → x (L + k) = true) ∧
      x (L + c + 3) = false ∧
      (∀ m ≥ L + c + 2, ¬(x m = true ∧ x (m + 1) = true)) := by
    intro j n L c x
    have hprep : ∀ k, x (L + k) = markerTail c k := fun k ↦ by
      simp only [x, bPt, prependWord, L]
      have hnot : ¬L + k < L := by omega
      rw [dite_eq_right (fun h ↦ absurd h hnot), Nat.add_sub_cancel_left]
    refine ⟨by simpa [markerTail] using hprep 0, fun k hk1 hk2 ↦ ?_, ?_, fun m hm ↦ ?_⟩
    · rw [hprep k]
      simp only [markerTail]
      have h0 : k ≠ 0 := by omega
      simp [h0, hk2]
    · have h1 : L + c + 3 = L + (c + 3) := by omega
      rw [h1, hprep (c + 3)]
      simp [markerTail]
    · intro ⟨hm1, hm2⟩
      have h1 : m = L + (m - L) := by omega
      have h2 : m + 1 = L + (m - L + 1) := by omega
      rw [h1, hprep (m - L)] at hm1
      rw [h2, hprep (m - L + 1)] at hm2
      by_cases hEq : m = L + c + 2
      · have hm1' : m - L + 1 = c + 3 := by omega
        rw [hm1'] at hm2
        simp [markerTail] at hm2
      · have hgt1 : ¬m - L ≤ c + 2 := by omega
        have hgt2 : ¬m - L + 1 ≤ c + 2 := by omega
        have hne1 : m - L ≠ 0 := by omega
        have hne2 : m - L + 1 ≠ 0 := by omega
        simp only [markerTail, hne1, hne2, hgt1, hgt2, ↓reduceIte, decide_eq_true_eq] at hm1 hm2
        omega
  rintro ⟨j₁, n₁⟩ ⟨j₂, n₂⟩ hEq
  dsimp only at hEq
  have h1 := hlast j₁ n₁
  have h2 := hlast j₂ n₂
  set L₁ := (enumWord n₁).length
  set L₂ := (enumWord n₂).length
  set c₁ := Nat.pair j₁ n₁
  set c₂ := Nat.pair j₂ n₂
  -- The end of the last `11` block is `L + c + 2` in both, so `L₁ + c₁ + 2 = L₂ + c₂ + 2`.
  have hend : L₁ + c₁ + 2 = L₂ + c₂ + 2 := by
    have h11_1 : bPt j₁ n₁ (L₁ + c₁ + 1) = true ∧ bPt j₁ n₁ (L₁ + c₁ + 2) = true :=
      ⟨h1.2.1 (c₁ + 1) (by omega) (by omega), h1.2.1 (c₁ + 2) (by omega) (by omega)⟩
    have h11_2 : bPt j₂ n₂ (L₂ + c₂ + 1) = true ∧ bPt j₂ n₂ (L₂ + c₂ + 2) = true :=
      ⟨h2.2.1 (c₂ + 1) (by omega) (by omega), h2.2.1 (c₂ + 2) (by omega) (by omega)⟩
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := h1.2.2.2 (L₂ + c₂ + 1) (by omega)
      rw [hEq] at this
      exact this h11_2
    · have := h2.2.2.2 (L₁ + c₁ + 1) (by omega)
      rw [← hEq] at this
      exact this h11_1
  -- The start of the block is `L + 1` in both (preceded by `false` at `L`), so `L₁ = L₂`.
  have hL : L₁ = L₂ := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hfalse : bPt j₂ n₂ L₂ = false := h2.1
      have htrue : bPt j₁ n₁ L₂ = true := by
        have : L₂ = L₁ + (L₂ - L₁) := by omega
        rw [this]
        exact h1.2.1 (L₂ - L₁) (by omega) (by omega)
      rw [hEq, hfalse] at htrue
      exact absurd htrue (by decide)
    · have hfalse : bPt j₁ n₁ L₁ = false := h1.1
      have htrue : bPt j₂ n₂ L₁ = true := by
        have : L₁ = L₂ + (L₁ - L₂) := by omega
        rw [this]
        exact h2.2.1 (L₁ - L₂) (by omega) (by omega)
      rw [← hEq, hfalse] at htrue
      exact absurd htrue (by decide)
  have hc : c₁ = c₂ := by omega
  have hp := congrArg Nat.unpair hc
  simp only [c₁, c₂, Nat.unpair_pair] at hp
  exact Prod.ext (congrArg Prod.fst hp) (congrArg Prod.snd hp)

theorem bPt_injective_right (j : ℕ) : Function.Injective (bPt j) := fun m n h ↦
  congrArg Prod.snd (bPt_injective (a₁ := (j, m)) (a₂ := (j, n)) h)

theorem BSet_disjoint {i j : ℕ} (hij : i ≠ j) : Disjoint (BSet i) (BSet j) := by
  rw [Set.disjoint_left]
  rintro _ ⟨m, rfl⟩ ⟨n, hEq⟩
  exact hij (congrArg Prod.fst (bPt_injective (a₁ := (j, n)) (a₂ := (i, m)) hEq)).symm

theorem twoSided_bPt (j n : ℕ) :
    (∀ N, ∃ k ≥ N, bPt j n k = true) ∧ (∀ N, ∃ k ≥ N, bPt j n k = false) := by
  set L := (enumWord n).length
  set c := Nat.pair j n
  have hprep : ∀ k, bPt j n (L + k) = markerTail c k := fun k ↦ by
    simp only [bPt, prependWord, L]
    have hnot : ¬L + k < L := by omega
    rw [dite_eq_right (fun h ↦ absurd h hnot), Nat.add_sub_cancel_left]
  constructor
  · intro N
    let m := max N (L + c + 4)
    refine ⟨L + (c + 2 + 2 * (m + 1)), by omega, ?_⟩
    rw [hprep]
    simp only [markerTail]
    have h1 : c + 2 + 2 * (m + 1) ≠ 0 := by omega
    have h2 : ¬c + 2 + 2 * (m + 1) ≤ c + 2 := by omega
    simp only [h1, h2, ↓reduceIte, decide_eq_true_eq]
    omega
  · intro N
    let m := max N (L + c + 4)
    refine ⟨L + (c + 2 + (2 * (m + 1) + 1)), by omega, ?_⟩
    rw [hprep]
    simp only [markerTail]
    have h1 : c + 2 + (2 * (m + 1) + 1) ≠ 0 := by omega
    have h2 : ¬c + 2 + (2 * (m + 1) + 1) ≤ c + 2 := by omega
    simp only [h1, h2, ↓reduceIte, decide_eq_false_iff_not]
    omega

/-- Every point `x` with infinitely many `true` bits has elements of `BSet j` strictly to its
left in every open neighborhood. -/
theorem exists_bPt_lt_in_open (j : ℕ) {x : Cantor} (htrue : ∀ N, ∃ k ≥ N, x k = true)
    {U : Set Cantor} (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ m : ℕ, bPt j m ∈ U ∧ cantorLt (bPt j m) x := by
  obtain ⟨w, hxw, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  obtain ⟨k, hk, hxk⟩ := htrue w.length
  let v : List Bool := (List.ofFn fun i : Fin k ↦ x i.val) ++ [false]
  have hv_sub : cylinder v ⊆ cylinder w := by
    intro y hy ⟨i, hi⟩
    have hik : i < v.length := by simp [v]; omega
    have h1 : y i = v[i]'hik := hy ⟨i, hik⟩
    have h2 : v[i]'hik = x i := by
      simp only [v]
      rw [List.getElem_append_left (by simp; omega), List.getElem_ofFn]
    rw [h1, h2, hxw ⟨i, hi⟩]
  obtain ⟨m, hm⟩ := enumWord_surjective v
  refine ⟨m, hwU (hv_sub (hm ▸ bPt_mem_cylinder j m)), k, fun i hi ↦ ?_, ?_, hxk⟩
  · have hik : i < v.length := by simp [v]; omega
    have h1 : bPt j m i = v[i]'hik := (hm ▸ bPt_mem_cylinder j m) ⟨i, hik⟩
    rw [h1]
    simp only [v]
    rw [List.getElem_append_left (by simp; omega), List.getElem_ofFn]
  · have hkk : k < v.length := by simp [v]
    have h1 : bPt j m k = v[k]'hkk := (hm ▸ bPt_mem_cylinder j m) ⟨k, hkk⟩
    rw [h1]
    simp only [v]
    rw [List.getElem_append_right (by simp)]
    simp

/-- Every point `x` with infinitely many `false` bits has elements of `BSet j` strictly to its
right in every open neighborhood. -/
theorem exists_bPt_gt_in_open (j : ℕ) {x : Cantor} (hfalse : ∀ N, ∃ k ≥ N, x k = false)
    {U : Set Cantor} (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ m : ℕ, bPt j m ∈ U ∧ cantorLt x (bPt j m) := by
  obtain ⟨w, hxw, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  obtain ⟨k, hk, hxk⟩ := hfalse w.length
  let v : List Bool := (List.ofFn fun i : Fin k ↦ x i.val) ++ [true]
  have hv_sub : cylinder v ⊆ cylinder w := by
    intro y hy ⟨i, hi⟩
    have hik : i < v.length := by simp [v]; omega
    have h1 : y i = v[i]'hik := hy ⟨i, hik⟩
    have h2 : v[i]'hik = x i := by
      simp only [v]
      rw [List.getElem_append_left (by simp; omega), List.getElem_ofFn]
    rw [h1, h2, hxw ⟨i, hi⟩]
  obtain ⟨m, hm⟩ := enumWord_surjective v
  refine ⟨m, hwU (hv_sub (hm ▸ bPt_mem_cylinder j m)), k, fun i hi ↦ ?_, hxk, ?_⟩
  · have hik : i < v.length := by simp [v]; omega
    have h1 : bPt j m i = v[i]'hik := (hm ▸ bPt_mem_cylinder j m) ⟨i, hik⟩
    rw [h1]
    simp only [v]
    rw [List.getElem_append_left (by simp; omega), List.getElem_ofFn]
  · have hkk : k < v.length := by simp [v]
    have h1 : bPt j m k = v[k]'hkk := (hm ▸ bPt_mem_cylinder j m) ⟨k, hkk⟩
    rw [h1]
    simp only [v]
    rw [List.getElem_append_right (by simp)]
    simp

/-- The generic `G_δ` subset `G = Cantor \ ⋃ j, BSet j`. -/
def GSet : Set Cantor :=
  (⋃ j : ℕ, BSet j)ᶜ

theorem countable_union_BSet : (⋃ j : ℕ, BSet j).Countable :=
  Set.countable_iUnion fun j ↦ Set.countable_range (bPt j)

/-! ### Completed jump graphs `H_j` and midpoints `M_j` -/

/-- Summand for `baseL j x`: `2^{-(n+1)}` if `bPt j n <ₗ x`, else `0`. -/
def baseLTerm (j : ℕ) (x : Cantor) (n : ℕ) : ℝ :=
  open Classical in if cantorLt (bPt j n) x then (1 : ℝ) / (2 : ℝ) ^ (n + 1) else 0

/-- Summand for `baseU j x`: `2^{-(n+1)}` if `bPt j n ≤ₗ x`, else `0`. -/
def baseUTerm (j : ℕ) (x : Cantor) (n : ℕ) : ℝ :=
  open Classical in if cantorLe (bPt j n) x then (1 : ℝ) / (2 : ℝ) ^ (n + 1) else 0

/-- Base left-jump sum `∑' n, baseLTerm j x n`. -/
def baseL (j : ℕ) (x : Cantor) : ℝ :=
  ∑' n : ℕ, baseLTerm j x n

/-- Base right-jump sum `∑' n, baseUTerm j x n`. -/
def baseU (j : ℕ) (x : Cantor) : ℝ :=
  ∑' n : ℕ, baseUTerm j x n

theorem summable_baseL (j : ℕ) (x : Cantor) : Summable (baseLTerm j x) := by
  have hgeom : Summable fun n : ℕ ↦ (1 / 2 : ℝ) * ((1 / 2 : ℝ) ^ n) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  refine Summable.of_nonneg_of_le (fun _ ↦ by simp only [baseLTerm]; split_ifs <;> positivity)
    (fun n ↦ ?_) hgeom
  have hpow : (1 : ℝ) / (2 : ℝ) ^ (n + 1) = (1 / 2 : ℝ) * ((1 / 2 : ℝ) ^ n) := by
    rw [one_div_pow, pow_succ']; ring
  simp only [baseLTerm]
  split_ifs
  · exact le_of_eq hpow
  · positivity

theorem summable_baseU (j : ℕ) (x : Cantor) : Summable (baseUTerm j x) := by
  have hgeom : Summable fun n : ℕ ↦ (1 / 2 : ℝ) * ((1 / 2 : ℝ) ^ n) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  refine Summable.of_nonneg_of_le (fun _ ↦ by simp only [baseUTerm]; split_ifs <;> positivity)
    (fun n ↦ ?_) hgeom
  have hpow : (1 : ℝ) / (2 : ℝ) ^ (n + 1) = (1 / 2 : ℝ) * ((1 / 2 : ℝ) ^ n) := by
    rw [one_div_pow, pow_succ']; ring
  simp only [baseUTerm]
  split_ifs
  · exact le_of_eq hpow
  · positivity

theorem baseL_nonneg (j : ℕ) (x : Cantor) : 0 ≤ baseL j x :=
  tsum_nonneg fun _ ↦ by simp only [baseLTerm]; split_ifs <;> positivity

theorem baseU_le_one (j : ℕ) (x : Cantor) : baseU j x ≤ 1 := by
  have h1 : (fun n : ℕ ↦ (1 : ℝ) / (2 : ℝ) ^ (n + 1)) =
      fun n : ℕ ↦ (1 / 2 : ℝ) * ((1 / 2 : ℝ) ^ n) := by
    ext n; rw [one_div_pow, pow_succ']; ring
  have hgeom : ∑' n : ℕ, (1 : ℝ) / (2 : ℝ) ^ (n + 1) = 1 := by
    rw [h1, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; norm_num
  have hs : Summable fun n : ℕ ↦ (1 : ℝ) / (2 : ℝ) ^ (n + 1) := by
    rw [h1]; exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  rw [← hgeom]
  refine (summable_baseU j x).tsum_le_tsum (fun n ↦ ?_) hs
  simp only [baseUTerm]
  split_ifs
  · exact le_rfl
  · positivity

theorem baseL_le_baseU (j : ℕ) (x : Cantor) : baseL j x ≤ baseU j x := by
  refine (summable_baseL j x).tsum_le_tsum (fun n ↦ ?_) (summable_baseU j x)
  simp only [baseLTerm, baseUTerm]
  split_ifs with h1 h2
  · exact le_rfl
  · exact absurd (Or.inr h1) h2
  · positivity
  · exact le_rfl

theorem baseL_eq_baseU_of_not_mem (j : ℕ) {x : Cantor} (hx : x ∉ BSet j) :
    baseL j x = baseU j x := by
  refine tsum_congr fun n ↦ ?_
  have hne : bPt j n ≠ x := fun hEq ↦ hx ⟨n, hEq⟩
  have hiff : cantorLe (bPt j n) x ↔ cantorLt (bPt j n) x := by
    simp [cantorLe, hne]
  by_cases h1 : cantorLt (bPt j n) x
  · have h2 : cantorLe (bPt j n) x := hiff.mpr h1
    simp [baseLTerm, baseUTerm, h1, h2]
  · have h2 : ¬cantorLe (bPt j n) x := fun h ↦ h1 (hiff.mp h)
    simp [baseLTerm, baseUTerm, h1, h2]

theorem baseU_sub_baseL_at_bPt (j n : ℕ) :
    baseU j (bPt j n) - baseL j (bPt j n) = (1 : ℝ) / (2 : ℝ) ^ (n + 1) := by
  rw [baseU, baseL, ← (summable_baseU j _).tsum_sub (summable_baseL j _)]
  rw [tsum_eq_single n]
  · have hle : cantorLe (bPt j n) (bPt j n) := Or.inl rfl
    have hlt : ¬cantorLt (bPt j n) (bPt j n) := by
      rw [cantorLt_iff_orderVal_lt]; exact lt_irrefl _
    simp [baseUTerm, baseLTerm, hle, hlt]
  · intro m hmn
    have hne : bPt j m ≠ bPt j n := fun hEq ↦ hmn (bPt_injective_right j hEq)
    have hiff : cantorLe (bPt j m) (bPt j n) ↔ cantorLt (bPt j m) (bPt j n) := by
      simp [cantorLe, hne]
    by_cases h1 : cantorLt (bPt j m) (bPt j n)
    · have h2 : cantorLe (bPt j m) (bPt j n) := hiff.mpr h1
      simp [baseUTerm, baseLTerm, h1, h2]
    · have h2 : ¬cantorLe (bPt j m) (bPt j n) := fun h ↦ h1 (hiff.mp h)
      simp [baseUTerm, baseLTerm, h1, h2]

theorem baseU_le_baseL_of_lt (j : ℕ) {x y : Cantor} (hxy : cantorLt x y) :
    baseU j x ≤ baseL j y := by
  refine (summable_baseU j x).tsum_le_tsum (fun n ↦ ?_) (summable_baseL j y)
  simp only [baseUTerm, baseLTerm]
  split_ifs with h1 h2
  · exact le_rfl
  · exfalso
    rw [cantorLe_iff_orderVal_le] at h1
    rw [cantorLt_iff_orderVal_lt] at hxy h2
    exact h2 (lt_of_le_of_lt h1 hxy)
  · positivity
  · exact le_rfl

/-- Tail mass bound: `∑'_{k ≥ N} 2^{-(k+1)} = 2^{-N}`. -/
private theorem tsum_inv_two_pow_tail (N : ℕ) :
    ∑' k : ℕ, (1 : ℝ) / (2 : ℝ) ^ (N + k + 1) = 1 / (2 : ℝ) ^ N := by
  have h1 : (fun k : ℕ ↦ (1 : ℝ) / (2 : ℝ) ^ (N + k + 1)) =
      fun k : ℕ ↦ (1 / (2 : ℝ) ^ (N + 1)) * ((1 / 2 : ℝ) ^ k) := by
    ext k
    have : N + k + 1 = (N + 1) + k := by omega
    rw [this, pow_add, one_div_pow]; ring
  rw [h1, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num), pow_succ]
  ring

/-- `baseL j` is lower semicontinuous: `{x | r < baseL j x}` is open for every `r : ℝ`. -/
theorem isOpen_baseL_gt (j : ℕ) (r : ℝ) : IsOpen {x : Cantor | r < baseL j x} := by
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / (baseL j x - r))
  have h2N : 1 / (2 : ℝ) ^ N < baseL j x - r := by
    have h1 : (N : ℝ) < (2 : ℝ) ^ N := by exact_mod_cast Nat.lt_two_pow_self
    have h2 : 1 / (baseL j x - r) < (2 : ℝ) ^ N := hN.trans h1
    have hpos : 0 < baseL j x - r := sub_pos.mpr hx
    rw [div_lt_iff₀ (by positivity)]
    have := (div_lt_iff₀ hpos).mp h2
    linarith
  -- Finite sum over `n < N` of terms with `bPt j n <ₗ x` already exceeds `r`!
  let S : Finset ℕ := (Finset.range N).filter fun n ↦
    open Classical in decide (cantorLt (bPt j n) x)
  let U : Set Cantor := ⋂ n ∈ S, {y : Cantor | cantorLt (bPt j n) y}
  have hUo : IsOpen U := isOpen_biInter_finset fun n _ ↦ isOpen_cantorLt_left (bPt j n)
  have hxU : x ∈ U := by
    simp only [U, mem_iInter]
    intro n hn
    simp only [S, Finset.mem_filter, decide_eq_true_eq] at hn
    exact hn.2
  refine ⟨U, fun y hy ↦ ?_, hUo, hxU⟩
  have hsplit := (summable_baseL j x).sum_add_tsum_nat_add N
  have htail : ∑' k : ℕ, baseLTerm j x (N + k) ≤ 1 / (2 : ℝ) ^ N := by
    rw [← tsum_inv_two_pow_tail N]
    have hs1 : Summable fun k : ℕ ↦ baseLTerm j x (N + k) :=
      (summable_baseL j x).comp_injective (add_right_injective N)
    have hs2 : Summable fun k : ℕ ↦ (1 : ℝ) / (2 : ℝ) ^ (N + k + 1) := by
      have h1 : (fun k : ℕ ↦ (1 : ℝ) / (2 : ℝ) ^ (N + k + 1)) =
          fun k : ℕ ↦ (1 / (2 : ℝ) ^ (N + 1)) * ((1 / 2 : ℝ) ^ k) := by
        ext k; rw [show N + k + 1 = (N + 1) + k by omega, pow_add, one_div_pow]; ring
      rw [h1]; exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
    refine hs1.tsum_le_tsum (fun k ↦ ?_) hs2
    simp only [baseLTerm]
    split_ifs
    · exact le_rfl
    · positivity
  have hfin_le_y : ∑ n ∈ Finset.range N, baseLTerm j x n ≤ baseL j y := by
    calc ∑ n ∈ Finset.range N, baseLTerm j x n
        ≤ ∑ n ∈ Finset.range N, baseLTerm j y n := by
          refine Finset.sum_le_sum fun n hn ↦ ?_
          simp only [baseLTerm]
          split_ifs with h1 h2
          · exact le_rfl
          · exfalso
            have hnS : n ∈ S := by simp [S, hn, h1]
            exact h2 (mem_iInter₂.mp hy n hnS)
          · positivity
          · exact le_rfl
      _ ≤ baseL j y :=
          (summable_baseL j y).sum_le_tsum (Finset.range N) fun _ _ ↦ by
            simp only [baseLTerm]; split_ifs <;> positivity
  change r < baseL j y
  have hcomm : ∑' k : ℕ, baseLTerm j x (k + N) = ∑' k : ℕ, baseLTerm j x (N + k) :=
    tsum_congr fun k ↦ by rw [add_comm]
  have hEqx : baseL j x =
      ∑ n ∈ Finset.range N, baseLTerm j x n + ∑' k : ℕ, baseLTerm j x (N + k) := by
    rw [← hcomm]; exact hsplit.symm
  linarith [hEqx, htail, hfin_le_y]

/-- `baseU j` is upper semicontinuous: `{x | baseU j x < r}` is open for every `r : ℝ`. -/
theorem isOpen_baseU_lt (j : ℕ) (r : ℝ) : IsOpen {x : Cantor | baseU j x < r} := by
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / (r - baseU j x))
  have h2N : 1 / (2 : ℝ) ^ N < r - baseU j x := by
    have h1 : (N : ℝ) < (2 : ℝ) ^ N := by exact_mod_cast Nat.lt_two_pow_self
    have h2 : 1 / (r - baseU j x) < (2 : ℝ) ^ N := hN.trans h1
    have hpos : 0 < r - baseU j x := sub_pos.mpr hx
    rw [div_lt_iff₀ (by positivity)]
    have := (div_lt_iff₀ hpos).mp h2
    linarith
  let S : Finset ℕ := (Finset.range N).filter fun n ↦
    open Classical in decide (cantorLt x (bPt j n))
  let U : Set Cantor := ⋂ n ∈ S, {y : Cantor | cantorLt y (bPt j n)}
  have hUo : IsOpen U := isOpen_biInter_finset fun n _ ↦ isOpen_cantorLt_right (bPt j n)
  have hxU : x ∈ U := by
    simp only [U, mem_iInter]
    intro n hn
    simp only [S, Finset.mem_filter, decide_eq_true_eq] at hn
    exact hn.2
  refine ⟨U, fun y hy ↦ ?_, hUo, hxU⟩
  have hsplit_y := (summable_baseU j y).sum_add_tsum_nat_add N
  have htail_y : ∑' k : ℕ, baseUTerm j y (N + k) ≤ 1 / (2 : ℝ) ^ N := by
    rw [← tsum_inv_two_pow_tail N]
    have hs1 : Summable fun k : ℕ ↦ baseUTerm j y (N + k) :=
      (summable_baseU j y).comp_injective (add_right_injective N)
    have hs2 : Summable fun k : ℕ ↦ (1 : ℝ) / (2 : ℝ) ^ (N + k + 1) := by
      have h1 : (fun k : ℕ ↦ (1 : ℝ) / (2 : ℝ) ^ (N + k + 1)) =
          fun k : ℕ ↦ (1 / (2 : ℝ) ^ (N + 1)) * ((1 / 2 : ℝ) ^ k) := by
        ext k; rw [show N + k + 1 = (N + 1) + k by omega, pow_add, one_div_pow]; ring
      rw [h1]; exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
    refine hs1.tsum_le_tsum (fun k ↦ ?_) hs2
    simp only [baseUTerm]
    split_ifs
    · exact le_rfl
    · positivity
  have hfin_le_x : ∑ n ∈ Finset.range N, baseUTerm j y n ≤ baseU j x := by
    calc ∑ n ∈ Finset.range N, baseUTerm j y n
        ≤ ∑ n ∈ Finset.range N, baseUTerm j x n := by
          refine Finset.sum_le_sum fun n hn ↦ ?_
          simp only [baseUTerm]
          split_ifs with h1 h2
          · exact le_rfl
          · exfalso
            have hlt_x : cantorLt x (bPt j n) := by
              rw [cantorLt_iff_orderVal_lt]
              rw [cantorLe_iff_orderVal_le] at h2
              exact lt_of_not_ge h2
            have hnS : n ∈ S := by simp [S, hn, hlt_x]
            have hlt_y : cantorLt y (bPt j n) := mem_iInter₂.mp hy n hnS
            rw [cantorLt_iff_orderVal_lt] at hlt_y
            rw [cantorLe_iff_orderVal_le] at h1
            linarith
          · positivity
          · exact le_rfl
      _ ≤ baseU j x :=
          (summable_baseU j x).sum_le_tsum (Finset.range N) fun _ _ ↦ by
            simp only [baseUTerm]; split_ifs <;> positivity
  change baseU j y < r
  have hcomm : ∑' k : ℕ, baseUTerm j y (k + N) = ∑' k : ℕ, baseUTerm j y (N + k) :=
    tsum_congr fun k ↦ by rw [add_comm]
  have hEqy : baseU j y =
      ∑ n ∈ Finset.range N, baseUTerm j y n + ∑' k : ℕ, baseUTerm j y (N + k) := by
    rw [← hcomm]; exact hsplit_y.symm
  linarith [hEqy, htail_y, hfin_le_x]

/-! ### Enumerating rational open intervals and choosing non-colliding translations -/

/-- A fixed enumeration of pairs of rationals `(q₁, q₂)` with `q₁ < q₂`. -/
def enumRatIoo : ℕ → {p : ℚ × ℚ // p.1 < p.2} :=
  have : Nonempty {p : ℚ × ℚ // p.1 < p.2} := ⟨⟨(0, 1), by norm_num⟩⟩
  (exists_surjective_nat {p : ℚ × ℚ // p.1 < p.2}).choose

theorem enumRatIoo_surjective : Function.Surjective enumRatIoo := by
  have : Nonempty {p : ℚ × ℚ // p.1 < p.2} := ⟨⟨(0, 1), by norm_num⟩⟩
  exact (exists_surjective_nat {p : ℚ × ℚ // p.1 < p.2}).choose_spec

/-- Scale factor `scale j > 0` for the `j`-th graph (`scale 0 = 1`; for `j ≥ 1`,
`scale j = (q₂ - q₁) / 4`). -/
def jumpScale : ℕ → ℝ
  | 0 => 1
  | j + 1 =>
    let p := (enumRatIoo j).val
    ((p.2 : ℝ) - (p.1 : ℝ)) / 4

theorem jumpScale_pos (j : ℕ) : 0 < jumpScale j := by
  cases j with
  | zero => simp [jumpScale]
  | succ j =>
    simp only [jumpScale]
    have h : (enumRatIoo j).val.1 < (enumRatIoo j).val.2 := (enumRatIoo j).property
    have hr : ((enumRatIoo j).val.1 : ℝ) < ((enumRatIoo j).val.2 : ℝ) := by exact_mod_cast h
    linarith

/-- Countable forbidden set of vertical translations for graph `j + 1` given previous offsets. -/
def chooseOffsetBad (j : ℕ) (prev : List ℝ) : Set ℝ :=
  ⋃ (i : Fin prev.length),
    (⋃ n : ℕ, {prev[i] + jumpScale i.val * baseL i.val (bPt (j + 1) n) -
      jumpScale (j + 1) * ((baseL (j + 1) (bPt (j + 1) n) +
        baseU (j + 1) (bPt (j + 1) n)) / 2)}) ∪
    (⋃ n : ℕ, {prev[i] + jumpScale i.val * ((baseL i.val (bPt i.val n) +
        baseU i.val (bPt i.val n)) / 2) -
      jumpScale (j + 1) * baseL (j + 1) (bPt i.val n)})

theorem chooseOffset_exists (j : ℕ) (prev : List ℝ) :
    let p := (enumRatIoo j).val
    ∃ a : ℝ, a ∈ Set.Ioo (p.1 : ℝ) ((p.1 : ℝ) + ((p.2 : ℝ) - (p.1 : ℝ)) / 2) ∧
      a ∉ chooseOffsetBad j prev := by
  let p := (enumRatIoo j).val
  let lo : ℝ := (p.1 : ℝ)
  let hi : ℝ := (p.1 : ℝ) + ((p.2 : ℝ) - (p.1 : ℝ)) / 2
  have hcnt : (chooseOffsetBad j prev).Countable :=
    Set.countable_iUnion fun _ ↦
      (Set.countable_iUnion fun _ ↦ Set.countable_singleton _).union
      (Set.countable_iUnion fun _ ↦ Set.countable_singleton _)
  have hlo_lt_hi : lo < hi := by
    have h : (p.1 : ℝ) < (p.2 : ℝ) := by exact_mod_cast (enumRatIoo j).property
    simp only [lo, hi]; linarith
  have hne : (Set.Ioo lo hi \ chooseOffsetBad j prev).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    exact not_countable_Ioo hlo_lt_hi (hcnt.mono hemp)
  obtain ⟨a, ha1, ha2⟩ := hne
  exact ⟨a, ha1, ha2⟩

/-- Helper: given previous offsets `prev` (for `i ≤ j`), choose `a_{j+1}` in
`(q₁, q₁ + (q₂ - q₁) / 2)` avoiding `chooseOffsetBad j prev`. -/
def chooseOffset (j : ℕ) (prev : List ℝ) : ℝ :=
  (chooseOffset_exists j prev).choose

theorem chooseOffset_spec (j : ℕ) (prev : List ℝ) :
    let p := (enumRatIoo j).val
    chooseOffset j prev ∈ Set.Ioo (p.1 : ℝ) ((p.1 : ℝ) + ((p.2 : ℝ) - (p.1 : ℝ)) / 2) ∧
      chooseOffset j prev ∉ chooseOffsetBad j prev :=
  (chooseOffset_exists j prev).choose_spec

/-- List `[jumpOffset 0, ..., jumpOffset (n - 1)]` built by structural recursion. -/
def jumpOffsetList : ℕ → List ℝ
  | 0 => []
  | 1 => [0]
  | n + 2 => jumpOffsetList (n + 1) ++ [chooseOffset n (jumpOffsetList (n + 1))]

theorem length_jumpOffsetList (n : ℕ) : (jumpOffsetList n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => rfl
    | succ m => simp [jumpOffsetList, ih]

/-- The vertical translation `a_j` of the `j`-th completed jump graph (`a_0 = 0`). -/
def jumpOffset (j : ℕ) : ℝ :=
  (jumpOffsetList (j + 1))[j]'(by rw [length_jumpOffsetList]; omega)

theorem jumpOffset_zero : jumpOffset 0 = 0 := rfl

theorem jumpOffsetList_getElem {i n : ℕ} (hi : i < n) :
    (jumpOffsetList n)[i]'(by rw [length_jumpOffsetList]; omega) = jumpOffset i := by
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero =>
      have : i = 0 := by omega
      subst this; rfl
    | succ m =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · simp only [jumpOffsetList]
        rw [List.getElem_append_left (by rw [length_jumpOffsetList]; omega)]
        exact ih hlt
      · rfl

theorem jumpOffset_mem_Ioo (j : ℕ) :
    let p := (enumRatIoo j).val
    (p.1 : ℝ) < jumpOffset (j + 1) ∧
      jumpOffset (j + 1) < (p.1 : ℝ) + ((p.2 : ℝ) - (p.1 : ℝ)) / 2 := by
  have hEq : jumpOffset (j + 1) = chooseOffset j (jumpOffsetList (j + 1)) := by
    simp only [jumpOffset, jumpOffsetList]
    rw [List.getElem_append_right (by rw [length_jumpOffsetList])]
    simp [length_jumpOffsetList]
  rw [hEq]
  exact (chooseOffset_spec j (jumpOffsetList (j + 1))).1

/-- Lower function `l_j(x) = a_j + scale_j * baseL j x`. -/
def jumpL (j : ℕ) (x : Cantor) : ℝ :=
  jumpOffset j + jumpScale j * baseL j x

/-- Upper function `u_j(x) = a_j + scale_j * baseU j x`. -/
def jumpU (j : ℕ) (x : Cantor) : ℝ :=
  jumpOffset j + jumpScale j * baseU j x

/-- Midpoint height of the `n`-th jump of graph `j`. -/
def jumpMid (j n : ℕ) : ℝ :=
  (jumpL j (bPt j n) + jumpU j (bPt j n)) / 2

/-- Completed jump graph `H_j = {(x, t) | l_j x ≤ t ≤ u_j x}`. -/
def HSet (j : ℕ) : Set (Cantor × ℝ) :=
  {p | jumpL j p.1 ≤ p.2 ∧ p.2 ≤ jumpU j p.1}

/-- The set `M_j` of midpoints of the nontrivial vertical intervals of `H_j`. -/
def MSet (j : ℕ) : Set (Cantor × ℝ) :=
  range fun n : ℕ ↦ (bPt j n, jumpMid j n)

theorem jumpL_le_jumpU (j : ℕ) (x : Cantor) : jumpL j x ≤ jumpU j x := by
  simp only [jumpL, jumpU]
  have hpos := (jumpScale_pos j).le
  have hle := baseL_le_baseU j x
  nlinarith

theorem jumpL_lt_jumpMid (j n : ℕ) : jumpL j (bPt j n) < jumpMid j n := by
  have hsub := baseU_sub_baseL_at_bPt j n
  have hsc := jumpScale_pos j
  simp only [jumpMid, jumpL, jumpU]
  have hpos : (0 : ℝ) < 1 / (2 : ℝ) ^ (n + 1) := by positivity
  nlinarith

theorem jumpMid_lt_jumpU (j n : ℕ) : jumpMid j n < jumpU j (bPt j n) := by
  have hsub := baseU_sub_baseL_at_bPt j n
  have hsc := jumpScale_pos j
  simp only [jumpMid, jumpL, jumpU]
  have hpos : (0 : ℝ) < 1 / (2 : ℝ) ^ (n + 1) := by positivity
  nlinarith

theorem MSet_subset_HSet (j : ℕ) : MSet j ⊆ HSet j := by
  rintro _ ⟨n, rfl⟩
  exact ⟨(jumpL_lt_jumpMid j n).le, (jumpMid_lt_jumpU j n).le⟩

theorem jumpL_eq_jumpU_of_not_mem (j : ℕ) {x : Cantor} (hx : x ∉ BSet j) :
    jumpL j x = jumpU j x := by
  simp [jumpL, jumpU, baseL_eq_baseU_of_not_mem j hx]

theorem jumpU_le_jumpL_of_lt (j : ℕ) {x y : Cantor} (hxy : cantorLt x y) :
    jumpU j x ≤ jumpL j y := by
  simp only [jumpU, jumpL]
  have hsc := (jumpScale_pos j).le
  have hle := baseU_le_baseL_of_lt j hxy
  nlinarith

theorem HSet_subset_Ioo (j : ℕ) :
    HSet (j + 1) ⊆ (univ : Set Cantor) ×ˢ
      Set.Ioo ((enumRatIoo j).val.1 : ℝ) ((enumRatIoo j).val.2 : ℝ) := by
  rintro ⟨x, t⟩ ⟨h1, h2⟩
  refine ⟨mem_univ _, ?_, ?_⟩
  · have ha := (jumpOffset_mem_Ioo j).1
    have h0 : 0 ≤ baseL (j + 1) x := baseL_nonneg (j + 1) x
    have hsc := (jumpScale_pos (j + 1)).le
    simp only [jumpL] at h1
    nlinarith
  · have ha := (jumpOffset_mem_Ioo j).2
    have h1u : baseU (j + 1) x ≤ 1 := baseU_le_one (j + 1) x
    have hsc := (jumpScale_pos (j + 1)).le
    have hsc_eq : jumpScale (j + 1) =
        (((enumRatIoo j).val.2 : ℝ) - ((enumRatIoo j).val.1 : ℝ)) / 4 := rfl
    have hq_lt : ((enumRatIoo j).val.1 : ℝ) < ((enumRatIoo j).val.2 : ℝ) := by
      exact_mod_cast (enumRatIoo j).property
    simp only [jumpU] at h2
    nlinarith

/-- Key disjointness: for `i ≠ j`, `MSet j` is disjoint from `HSet i`. -/
theorem MSet_disjoint_HSet {i j : ℕ} (hij : i ≠ j) : Disjoint (MSet j) (HSet i) := by
  rw [Set.disjoint_left]
  rintro _ ⟨n, rfl⟩ ⟨h1, h2⟩
  -- Since `bPt j n ∉ BSet i`, `jumpL i (bPt j n) = jumpU i (bPt j n)`.
  have hnot : bPt j n ∉ BSet i := fun hmem ↦
    Set.disjoint_left.mp (BSet_disjoint hij) hmem (mem_range_self n)
  have heq_t : jumpMid j n = jumpL i (bPt j n) := by
    have hlu := jumpL_eq_jumpU_of_not_mem i hnot
    linarith
  -- Split by `i < j` vs `j < i`.
  rcases lt_or_gt_of_ne hij with hlt | hgt
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    -- `j = i + k + 1`, so `jumpOffset (i + k + 1)` avoided `MSet (i + k + 1) ∩ HSet i`!
    set m := i + k
    have hi_lt : i < (jumpOffsetList (m + 1)).length := by
      rw [length_jumpOffsetList]; omega
    have hspec := (chooseOffset_spec m (jumpOffsetList (m + 1))).2
    have hoff_eq : jumpOffset (m + 1) = chooseOffset m (jumpOffsetList (m + 1)) := by
      simp only [jumpOffset, jumpOffsetList]
      rw [List.getElem_append_right (by rw [length_jumpOffsetList])]
      simp [length_jumpOffsetList]
    have hoff_i : (jumpOffsetList (m + 1))[i]'hi_lt = jumpOffset i :=
      jumpOffsetList_getElem (by omega)
    apply hspec
    refine Set.mem_iUnion.mpr ⟨⟨i, hi_lt⟩, Or.inl (Set.mem_iUnion.mpr ⟨n, ?_⟩)⟩
    simp only [mem_singleton_iff, ← hoff_eq, Fin.getElem_fin]
    rw [hoff_i]
    have hmid : jumpMid (m + 1) n = jumpOffset (m + 1) +
        jumpScale (m + 1) * ((baseL (m + 1) (bPt (m + 1) n) +
          baseU (m + 1) (bPt (m + 1) n)) / 2) := by
      simp only [jumpMid, jumpL, jumpU]; ring
    simp only [jumpL] at heq_t
    linarith
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hgt
    set m := j + k
    have hj_lt : j < (jumpOffsetList (m + 1)).length := by
      rw [length_jumpOffsetList]; omega
    have hspec := (chooseOffset_spec m (jumpOffsetList (m + 1))).2
    have hoff_eq : jumpOffset (m + 1) = chooseOffset m (jumpOffsetList (m + 1)) := by
      simp only [jumpOffset, jumpOffsetList]
      rw [List.getElem_append_right (by rw [length_jumpOffsetList])]
      simp [length_jumpOffsetList]
    have hoff_j : (jumpOffsetList (m + 1))[j]'hj_lt = jumpOffset j :=
      jumpOffsetList_getElem (by omega)
    apply hspec
    refine Set.mem_iUnion.mpr ⟨⟨j, hj_lt⟩, Or.inr (Set.mem_iUnion.mpr ⟨n, ?_⟩)⟩
    simp only [mem_singleton_iff, ← hoff_eq, Fin.getElem_fin]
    rw [hoff_j]
    have hmid : jumpMid j n = jumpOffset j +
        jumpScale j * ((baseL j (bPt j n) + baseU j (bPt j n)) / 2) := by
      simp only [jumpMid, jumpL, jumpU]; ring
    simp only [jumpL] at heq_t
    linarith

/-! ### Topological properties of `HSet j`, `MSet j`, and `Ω` -/

theorem isOpen_jumpL_lt_snd (j : ℕ) : IsOpen {p : Cantor × ℝ | p.2 < jumpL j p.1} := by
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨x, t⟩ hlt
  change t < jumpL j x at hlt
  set mid := (t + jumpL j x) / 2 with hmid
  have h1 : t < mid := by linarith
  have h2 : mid < jumpL j x := by linarith
  have h2' : (mid - jumpOffset j) / jumpScale j < baseL j x := by
    rw [div_lt_iff₀ (jumpScale_pos j)]
    simp only [jumpL] at h2; linarith
  refine ⟨{y | (mid - jumpOffset j) / jumpScale j < baseL j y} ×ˢ Iio mid, ?_,
    (isOpen_baseL_gt j _).prod isOpen_Iio, h2', h1⟩
  rintro ⟨y, s⟩ ⟨hy, hs⟩
  change s < jumpL j y
  have hyl := (div_lt_iff₀ (jumpScale_pos j)).mp hy
  simp only [jumpL]
  linarith [show s < mid from hs]

theorem isOpen_jumpU_lt_snd (j : ℕ) : IsOpen {p : Cantor × ℝ | jumpU j p.1 < p.2} := by
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨x, t⟩ hlt
  change jumpU j x < t at hlt
  set mid := (jumpU j x + t) / 2 with hmid
  have h1 : jumpU j x < mid := by linarith
  have h2 : mid < t := by linarith
  have h1' : baseU j x < (mid - jumpOffset j) / jumpScale j := by
    rw [lt_div_iff₀ (jumpScale_pos j)]
    simp only [jumpU] at h1; linarith
  refine ⟨{y | baseU j y < (mid - jumpOffset j) / jumpScale j} ×ˢ Ioi mid, ?_,
    (isOpen_baseU_lt j _).prod isOpen_Ioi, h1', h2⟩
  rintro ⟨y, s⟩ ⟨hy, hs⟩
  change jumpU j y < s
  have hyu := (lt_div_iff₀ (jumpScale_pos j)).mp hy
  simp only [jumpU]
  linarith [show mid < s from hs]

theorem isClosed_HSet (j : ℕ) : IsClosed (HSet j) := by
  have hEq : (HSet j)ᶜ = {p : Cantor × ℝ | p.2 < jumpL j p.1} ∪
      {p : Cantor × ℝ | jumpU j p.1 < p.2} := by
    ext ⟨x, t⟩
    simp only [HSet, mem_compl_iff, mem_ofPred_eq, mem_union, not_and_or, not_le]
  rw [← isOpen_compl_iff, hEq]
  exact (isOpen_jumpL_lt_snd j).union (isOpen_jumpU_lt_snd j)

/-- A horizontal band strictly inside the `n`-th jump of `H_j` meets `H_j` only at `bPt j n`. -/
theorem fst_eq_of_mem_HSet_Ioo {j n : ℕ} {x : Cantor} {t : ℝ}
    (hp : (x, t) ∈ HSet j) (ht1 : jumpL j (bPt j n) < t) (ht2 : t < jumpU j (bPt j n)) :
    x = bPt j n := by
  by_contra hne
  have htri : cantorLt x (bPt j n) ∨ cantorLt (bPt j n) x := by
    rcases lt_or_gt_of_ne (fun h ↦ hne (cantorOrderVal_injective h)) with hlt | hgt
    · exact Or.inl (cantorLt_iff_orderVal_lt.mpr hlt)
    · exact Or.inr (cantorLt_iff_orderVal_lt.mpr hgt)
  rcases htri with hlt | hgt
  · have := jumpU_le_jumpL_of_lt j hlt
    linarith [hp.2]
  · have := jumpU_le_jumpL_of_lt j hgt
    linarith [hp.1]

/-- `(HSet j \ MSet j)ᶜ` is `G_δ` in `Cantor × ℝ`. -/
theorem isGδ_compl_HSet_sdiff_MSet (j : ℕ) : IsGδ (HSet j \ MSet j)ᶜ := by
  let rad : ℕ → ℕ → ℝ := fun n k ↦
    min (1 / ((k : ℝ) + 1)) ((jumpU j (bPt j n) - jumpL j (bPt j n)) / 4)
  have hrad_pos : ∀ n k, 0 < rad n k := fun n k ↦
    lt_min (by positivity) (by
      have := jumpL_lt_jumpMid j n; have := jumpMid_lt_jumpU j n; linarith)
  let O : ℕ → Set (Cantor × ℝ) := fun k ↦
    ⋃ n : ℕ, (univ : Set Cantor) ×ˢ Set.Ioo (jumpMid j n - rad n k) (jumpMid j n + rad n k)
  have hO_open : ∀ k, IsOpen (O k) := fun k ↦
    isOpen_iUnion fun n ↦ isOpen_univ.prod isOpen_Ioo
  have hEq : (HSet j \ MSet j)ᶜ = ⋂ k : ℕ, (HSet j)ᶜ ∪ O k := by
    ext ⟨x, t⟩
    simp only [mem_compl_iff, Set.mem_sdiff, not_and, not_not, mem_iInter, mem_union]
    constructor
    · intro h k
      by_cases hp : (x, t) ∈ HSet j
      · right
        obtain ⟨n, hn⟩ := h hp
        have hx : x = bPt j n := (congrArg Prod.fst hn).symm
        have ht : t = jumpMid j n := (congrArg Prod.snd hn).symm
        refine Set.mem_iUnion.mpr ⟨n, mem_univ _, ?_, ?_⟩ <;> linarith [hrad_pos n k]
      · exact Or.inl hp
    · intro h hp
      -- Pick `n` from `k = 0`.
      have h0 : (x, t) ∈ O 0 := (h 0).resolve_left (not_not.mpr hp)
      obtain ⟨n, -, ht1, ht2⟩ := Set.mem_iUnion.mp h0
      have hrad0 : rad n 0 ≤ (jumpU j (bPt j n) - jumpL j (bPt j n)) / 4 := min_le_right _ _
      have hmid_def : jumpMid j n = (jumpL j (bPt j n) + jumpU j (bPt j n)) / 2 := rfl
      have hx : x = bPt j n := fst_eq_of_mem_HSet_Ioo hp (by linarith) (by linarith)
      have ht_eq : t = jumpMid j n := by
        by_contra hne
        have hpos : 0 < |t - jumpMid j n| := abs_pos.mpr (sub_ne_zero.mpr hne)
        obtain ⟨k, hk⟩ := exists_nat_gt (1 / |t - jumpMid j n|)
        have hk_lt : 1 / ((k : ℝ) + 1) < |t - jumpMid j n| := by
          rw [div_lt_iff₀ (by positivity)]
          have h1 := (div_lt_iff₀ hpos).mp hk
          linarith
        have hOk : (x, t) ∈ O k := (h k).resolve_left (not_not.mpr hp)
        obtain ⟨m, -, hm1, hm2⟩ := Set.mem_iUnion.mp hOk
        have hradm : rad m k ≤ (jumpU j (bPt j m) - jumpL j (bPt j m)) / 4 := min_le_right _ _
        have hmid_m : jumpMid j m = (jumpL j (bPt j m) + jumpU j (bPt j m)) / 2 := rfl
        have hxm : x = bPt j m := fst_eq_of_mem_HSet_Ioo hp (by linarith) (by linarith)
        have hmn : m = n := bPt_injective_right j (hxm.symm.trans hx)
        subst hmn
        have hrad_k : rad m k ≤ 1 / ((k : ℝ) + 1) := min_le_left _ _
        have habs : |t - jumpMid j m| < 1 / ((k : ℝ) + 1) := by
          rw [abs_lt]; constructor <;> linarith
        linarith
      exact ⟨n, Prod.ext hx.symm ht_eq.symm⟩
  rw [hEq]
  exact IsGδ.iInter_of_isOpen fun k ↦ (isClosed_HSet j).isOpen_compl.union (hO_open k)

/-! ### The Polish jump-strip space `ZSpace` -/

/-- The open upper half-strip `Ω = {(x, t) ∈ Cantor × ℝ | u_0(x) < t}`. -/
def OmegaSet : Set (Cantor × ℝ) :=
  {p | jumpU 0 p.1 < p.2}

theorem isOpen_omegaSet : IsOpen OmegaSet :=
  isOpen_jumpU_lt_snd 0

/-- The underlying set of `Z` in `Cantor × ℝ`:
`M_0 ∪ (Ω \ ((B_0 × ℝ) ∪ ⋃_{j ≥ 1} (H_j \ M_j)))`. -/
def ZSet : Set (Cantor × ℝ) :=
  MSet 0 ∪ (OmegaSet \ ((BSet 0 ×ˢ (univ : Set ℝ)) ∪ ⋃ j : ℕ, HSet (j + 1) \ MSet (j + 1)))

theorem isGδ_ZSet : IsGδ ZSet := by
  -- `ZSet = {p | jumpL 0 p.1 ≤ p.2} ∩ (HSet 0 \ MSet 0)ᶜ ∩
  --          (⋂ n, ({bPt 0 n} ×ˢ Ioi (jumpU 0 (bPt 0 n)))ᶜ) ∩
  --          (⋂ j, (HSet (j + 1) \ MSet (j + 1))ᶜ)`.
  have hEq : ZSet =
      {p : Cantor × ℝ | jumpL 0 p.1 ≤ p.2} ∩
      (HSet 0 \ MSet 0)ᶜ ∩
      (⋂ n : ℕ, ({bPt 0 n} ×ˢ Set.Ioi (jumpU 0 (bPt 0 n)))ᶜ) ∩
      (⋂ j : ℕ, (HSet (j + 1) \ MSet (j + 1))ᶜ) := by
    ext ⟨x, t⟩
    simp only [ZSet, OmegaSet, mem_union, Set.mem_sdiff, mem_inter_iff, mem_ofPred_eq,
      mem_compl_iff, mem_iInter, mem_prod, mem_singleton_iff, mem_Ioi, mem_iUnion, mem_univ,
      and_true, not_or, not_exists]
    constructor
    · rintro (hM | ⟨hOm, hnotB, hnotH⟩)
      · have hH0 : (x, t) ∈ HSet 0 := MSet_subset_HSet 0 hM
        refine ⟨⟨⟨hH0.1, fun h ↦ h.2 hM⟩, fun n ⟨hx, ht⟩ ↦ ?_⟩, fun j ⟨hHj, _⟩ ↦ ?_⟩
        · subst hx; linarith [hH0.2]
        · exact Set.disjoint_left.mp (MSet_disjoint_HSet (Nat.succ_ne_zero j)) hM hHj
      · refine ⟨⟨⟨(jumpL_le_jumpU 0 x).trans hOm.le, fun ⟨hH0, _⟩ ↦ by linarith [hH0.2]⟩,
          fun n ⟨hx, _⟩ ↦ hnotB ⟨n, hx.symm⟩⟩, hnotH⟩
    · rintro ⟨⟨⟨hL, hnotHM0⟩, hnotB⟩, hnotH⟩
      by_cases hU : jumpU 0 x < t
      · refine Or.inr ⟨hU, ?_, hnotH⟩
        rintro ⟨n, rfl⟩
        exact hnotB n ⟨rfl, hU⟩
      · left
        by_contra hnotM
        exact hnotHM0 ⟨⟨hL, le_of_not_gt hU⟩, hnotM⟩
  rw [hEq]
  have h1 : IsGδ {p : Cantor × ℝ | jumpL 0 p.1 ≤ p.2} := by
    have hcl : IsClosed {p : Cantor × ℝ | jumpL 0 p.1 ≤ p.2} := by
      rw [← isOpen_compl_iff]
      have : {p : Cantor × ℝ | jumpL 0 p.1 ≤ p.2}ᶜ = {p : Cantor × ℝ | p.2 < jumpL 0 p.1} := by
        ext p; simp [not_le]
      rw [this]
      exact isOpen_jumpL_lt_snd 0
    exact hcl.isGδ
  have h3 : IsGδ (⋂ n : ℕ, ({bPt 0 n} ×ˢ Set.Ioi (jumpU 0 (bPt 0 n)))ᶜ) := by
    refine IsGδ.iInter fun n ↦ ?_
    have hEqn : ({bPt 0 n} ×ˢ Set.Ioi (jumpU 0 (bPt 0 n)))ᶜ =
        ⋂ k : ℕ, ({bPt 0 n} ×ˢ Set.Ici (jumpU 0 (bPt 0 n) + 1 / ((k : ℝ) + 1)))ᶜ := by
      ext ⟨x, t⟩
      simp only [mem_compl_iff, mem_prod, mem_singleton_iff, mem_Ioi, mem_iInter, mem_Ici]
      constructor
      · intro h k ⟨hx, ht⟩
        exact h ⟨hx, by linarith [show (0 : ℝ) < 1 / ((k : ℝ) + 1) by positivity]⟩
      · rintro h ⟨rfl, ht⟩
        obtain ⟨k, hk⟩ := exists_nat_gt (1 / (t - jumpU 0 (bPt 0 n)))
        have hpos : 0 < t - jumpU 0 (bPt 0 n) := sub_pos.mpr ht
        have hlt : 1 / ((k : ℝ) + 1) < t - jumpU 0 (bPt 0 n) := by
          rw [div_lt_iff₀ (by positivity)]
          have := (div_lt_iff₀ hpos).mp hk
          linarith
        exact h k ⟨rfl, by linarith⟩
    rw [hEqn]
    exact IsGδ.iInter_of_isOpen fun k ↦
      (isClosed_singleton.prod isClosed_Ici).isOpen_compl
  exact ((h1.inter (isGδ_compl_HSet_sdiff_MSet 0)).inter h3).inter
    (IsGδ.iInter fun j ↦ isGδ_compl_HSet_sdiff_MSet (j + 1))

/-- The totally disconnected Polish jump-strip space `Z`. -/
abbrev ZSpace := ↥ZSet

/-- `Cantor = ℕ → Bool` is a Polish space. -/
local instance instPolishSpaceCantor : PolishSpace Cantor := ⟨⟩

/-- `Cantor × ℝ` is a Polish space. -/
local instance instPolishSpaceCantorReal : PolishSpace (Cantor × ℝ) := ⟨⟩

/-- `ZSpace` is Polish as a `G_δ` subset of `Cantor × ℝ`. -/
instance instPolishSpaceZSpace : PolishSpace ZSpace :=
  isGδ_ZSet.polishSpace

/-- The first projection `p : Z → Cantor`. -/
def projZ (z : ZSpace) : Cantor := z.val.1

theorem continuous_projZ : Continuous projZ :=
  continuous_fst.comp continuous_subtypeVal

/-- The `n`-th marked midpoint `e_n ∈ Z` lying over `bPt 0 n ∈ B_0`. -/
def ePt (n : ℕ) : ZSpace :=
  ⟨(bPt 0 n, jumpMid 0 n), Or.inl (mem_range_self n)⟩

/-- The set `P_* = {e_n : n ∈ ℕ} ⊂ Z` of marked midpoints. -/
def PStar : Set ZSpace :=
  range ePt

theorem projZ_ePt (n : ℕ) : projZ (ePt n) = bPt 0 n := rfl

theorem ePt_injective : Function.Injective ePt := fun _ _ h ↦
  bPt_injective_right 0 (congrArg projZ h)

theorem projZ_preimage_B0 : projZ ⁻¹' BSet 0 = PStar := by
  ext ⟨⟨x, t⟩, hz⟩
  simp only [mem_preimage, projZ, BSet, PStar, mem_range, ePt]
  constructor
  · rintro ⟨n, hn⟩
    rcases hz with ⟨m, hm⟩ | ⟨_, hnotB⟩
    · have hmn : m = n := bPt_injective_right 0 ((congrArg Prod.fst hm).trans hn.symm)
      subst hmn
      exact ⟨m, Subtype.ext hm⟩
    · exact False.elim (hnotB (Or.inl ⟨⟨n, hn⟩, mem_univ _⟩))
  · rintro ⟨n, hn⟩
    exact ⟨n, congrArg (fun z : ZSpace ↦ z.val.1) hn⟩

theorem isClosed_PStar : IsClosed PStar := by
  have hEq : PStar = Subtype.val ⁻¹' HSet 0 := by
    ext ⟨⟨x, t⟩, hz⟩
    simp only [mem_preimage, PStar, mem_range, ePt]
    constructor
    · rintro ⟨n, hEq⟩
      have hv : (bPt 0 n, jumpMid 0 n) = (x, t) := congrArg Subtype.val hEq
      rw [← hv]
      exact MSet_subset_HSet 0 (mem_range_self n)
    · intro hH0
      rcases hz with ⟨n, hn⟩ | ⟨hOm, _⟩
      · exact ⟨n, Subtype.ext hn⟩
      · exact False.elim (not_lt.mpr hH0.2 hOm)
  rw [hEq]
  exact (isClosed_HSet 0).preimage continuous_subtypeVal

theorem isOpen_singleton_ePt_inter_PStar (n : ℕ) :
    ∃ U : Set ZSpace, IsOpen U ∧ U ∩ PStar = {ePt n} := by
  refine ⟨Subtype.val ⁻¹' ((univ : Set Cantor) ×ˢ Set.Ioo (jumpL 0 (bPt 0 n)) (jumpU 0 (bPt 0 n))),
    (isOpen_univ.prod isOpen_Ioo).preimage continuous_subtypeVal, ?_⟩
  ext ⟨⟨x, t⟩, hz⟩
  simp only [mem_inter_iff, mem_preimage, mem_prod, mem_univ, true_and, mem_Ioo, PStar, mem_range,
    mem_singleton_iff, ePt]
  constructor
  · rintro ⟨⟨ht1, ht2⟩, ⟨m, hm⟩⟩
    have hv : (bPt 0 m, jumpMid 0 m) = (x, t) := congrArg Subtype.val hm
    have hH0 : (x, t) ∈ HSet 0 := hv ▸ MSet_subset_HSet 0 (mem_range_self m)
    have hx : x = bPt 0 n := fst_eq_of_mem_HSet_Ioo hH0 ht1 ht2
    have hmn : m = n := bPt_injective_right 0 ((congrArg Prod.fst hv).trans hx)
    subst hmn
    exact hm.symm
  · rintro hEq
    have hv : (x, t) = (bPt 0 n, jumpMid 0 n) := congrArg Subtype.val hEq
    have ht : t = jumpMid 0 n := congrArg Prod.snd hv
    exact ⟨⟨ht ▸ jumpL_lt_jumpMid 0 n, ht ▸ jumpMid_lt_jumpU 0 n⟩, ⟨n, hEq.symm⟩⟩

theorem projZ_surjective : Function.Surjective projZ := by
  intro x
  classical
  by_cases hx : x ∈ BSet 0
  · obtain ⟨n, rfl⟩ := hx
    exact ⟨ePt n, rfl⟩
  · let bad : Set ℝ := ⋃ j : ℕ,
      if x ∈ BSet (j + 1) then ∅ else {jumpL (j + 1) x}
    have hcnt : bad.Countable := Set.countable_iUnion fun j ↦ by
      split_ifs
      · exact Set.countable_empty
      · exact Set.countable_singleton _
    have hlo_ex : ∃ lo : ℝ, jumpU 0 x ≤ lo ∧ ∀ j : ℕ, x ∈ BSet (j + 1) → jumpU (j + 1) x < lo := by
      by_cases hex : ∃ j : ℕ, x ∈ BSet (j + 1)
      · obtain ⟨j₀, hj₀⟩ := hex
        refine ⟨max (jumpU 0 x) (jumpU (j₀ + 1) x + 1), le_max_left _ _, fun j hj ↦ ?_⟩
        have hjj : j = j₀ := by
          by_contra hne
          exact Set.disjoint_left.mp (BSet_disjoint (Nat.succ_ne_succ_iff.mpr hne)) hj hj₀
        subst hjj
        exact lt_of_lt_of_le (by linarith) (le_max_right _ _)
      · push Not at hex
        exact ⟨jumpU 0 x, le_rfl, fun j hj ↦ absurd hj (hex j)⟩
    obtain ⟨lo, hlo0, hlo_j⟩ := hlo_ex
    have hne : (Set.Ioo lo (lo + 1) \ bad).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
      exact not_countable_Ioo (by linarith) (hcnt.mono hemp)
    obtain ⟨t, ⟨ht1, _⟩, htnot⟩ := hne
    refine ⟨⟨(x, t), Or.inr ⟨lt_of_le_of_lt hlo0 ht1, ?_⟩⟩, rfl⟩
    rintro (⟨hxB, _⟩ | hH)
    · exact hx hxB
    · obtain ⟨_, ⟨j, rfl⟩, ⟨hHj, _⟩⟩ := hH
      by_cases hxj : x ∈ BSet (j + 1)
      · linarith [hlo_j j hxj, hHj.2]
      · have hlu := jumpL_eq_jumpU_of_not_mem (j + 1) hxj
        have htEq : t = jumpL (j + 1) x := by linarith [hHj.1, hHj.2]
        exact htnot (Set.mem_iUnion.mpr ⟨j, by simp [hxj, htEq]⟩)

/-- `ZSpace` is totally disconnected: every connected subset projects to a singleton in `Cantor`,
and every fiber misses at least one point of every nonempty open interval `(a, b)`. -/
instance instTotallyDisconnectedSpaceZSpace : TotallyDisconnectedSpace ZSpace := by
  refine ⟨fun S hS hconn ↦ ?_⟩
  have hproj_sub : (projZ '' S).Subsingleton :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ (projZ '' S) (subset_univ _)
      (hconn.image projZ continuous_projZ.continuousOn)
  intro z₁ hz₁ z₂ hz₂
  have hxEq : z₁.val.1 = z₂.val.1 :=
    hproj_sub (mem_image_of_mem projZ hz₁) (mem_image_of_mem projZ hz₂)
  apply Subtype.ext
  apply Prod.ext hxEq
  by_contra hne
  wlog hlt : z₁.val.2 < z₂.val.2 generalizing z₁ z₂
  · exact this hz₂ hz₁ hxEq.symm (Ne.symm hne)
      (lt_of_le_of_ne (le_of_not_gt hlt) (Ne.symm hne))
  -- Pick a rational open interval `(q₁, q₂) ⊆ (z₁.2, z₂.2)` and let `j` be its index.
  obtain ⟨q₁, hq₁a, hq₁b⟩ := exists_rat_btwn hlt
  obtain ⟨q₂, hq₂a, hq₂b⟩ := exists_rat_btwn hq₁b
  have hq12 : q₁ < q₂ := by exact_mod_cast hq₂a
  obtain ⟨j, hj⟩ := enumRatIoo_surjective ⟨(q₁, q₂), hq12⟩
  -- Pick a height `s ∈ (q₁, q₂)` with `(z₁.val.1, s) ∈ HSet (j + 1) \ MSet (j + 1)`!
  -- Specifically, `jumpL (j + 1) z₁.val.1` ALWAYS lies in `HSet (j + 1) \ MSet (j + 1)`!
  set x := z₁.val.1
  set s := jumpL (j + 1) x
  have hs_H : (x, s) ∈ HSet (j + 1) := ⟨le_rfl, jumpL_le_jumpU (j + 1) x⟩
  have hs_notM : (x, s) ∉ MSet (j + 1) := by
    rintro ⟨n, hn⟩
    have hx_eq : x = bPt (j + 1) n := (congrArg Prod.fst hn).symm
    have hs_eq : s = jumpMid (j + 1) n := (congrArg Prod.snd hn).symm
    have hlt_mid := jumpL_lt_jumpMid (j + 1) n
    rw [← hx_eq] at hlt_mid
    linarith
  have hs_Ioo : (q₁ : ℝ) < s ∧ s < (q₂ : ℝ) := by
    have := HSet_subset_Ioo j hs_H
    rw [hj] at this
    exact this.2
  have hs_not_img : s ∉ (fun z : ZSpace ↦ z.val.2) '' S := by
    rintro ⟨z, hzS, hzs⟩
    have hzx : z.val.1 = x := hproj_sub (mem_image_of_mem projZ hzS) (mem_image_of_mem projZ hz₁)
    have hz_eq : z.val = (x, s) := Prod.ext hzx hzs
    rcases z.property with hM0 | ⟨_, hnotH⟩
    · exact Set.disjoint_left.mp (MSet_disjoint_HSet (Nat.succ_ne_zero j)) (hz_eq ▸ hM0) hs_H
    · exact hnotH (Or.inr (Set.mem_iUnion.mpr ⟨j, hz_eq ▸ ⟨hs_H, hs_notM⟩⟩))
  -- Yet `(fun z : ZSpace ↦ z.val.2) '' S` is preconnected in `ℝ`, containing `z₁.2 < s < z₂.2`!
  have hImg_conn : IsPreconnected ((fun z : ZSpace ↦ z.val.2) '' S) :=
    hconn.image (fun z : ZSpace ↦ z.val.2) (continuous_snd.comp continuous_subtypeVal).continuousOn
  have hs_mem : s ∈ (fun z : ZSpace ↦ z.val.2) '' S :=
    hImg_conn.Icc_subset (mem_image_of_mem _ hz₁) (mem_image_of_mem _ hz₂)
      ⟨(hq₁a.trans hs_Ioo.1).le, (hs_Ioo.2.trans hq₂b).le⟩
  exact hs_not_img hs_mem

/-! ### Lemma 5: Coloring detection on `ZSpace` -/

/-- Helper: for any finite `E ⊆ ZSpace` and `x ∈ G \ projZ '' E`, the fiber heights in
`ZSpace \ E` over `x` are dense in `(jumpU 0 x, ∞)`. -/
private theorem dense_generic_fiber {E : Set ZSpace}
    {x : Cantor} (hxG : x ∈ GSet) (hxE : x ∉ projZ '' E) {a b : ℝ}
    (ha : jumpU 0 x < a) (hab : a < b) :
    ∃ (z : ZSpace), z ∉ E ∧ z.val.1 = x ∧ a < z.val.2 ∧ z.val.2 < b := by
  let bad : Set ℝ := ⋃ j : ℕ, {jumpL (j + 1) x}
  have hcnt : bad.Countable := Set.countable_iUnion fun _ ↦ Set.countable_singleton _
  have hne : (Set.Ioo a b \ bad).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    exact not_countable_Ioo hab (hcnt.mono hemp)
  obtain ⟨t, ⟨hta, htb⟩, htnot⟩ := hne
  have hxnotB : ∀ j : ℕ, x ∉ BSet j := fun j hj ↦ hxG (Set.mem_iUnion.mpr ⟨j, hj⟩)
  have hz : (x, t) ∈ ZSet := by
    refine Or.inr ⟨ha.trans hta, ?_⟩
    rintro (⟨hx0, _⟩ | hH)
    · exact hxnotB 0 hx0
    · obtain ⟨_, ⟨j, rfl⟩, ⟨hHj, _⟩⟩ := hH
      have hlu := jumpL_eq_jumpU_of_not_mem (j + 1) (hxnotB (j + 1))
      have htEq : t = jumpL (j + 1) x := by linarith [hHj.1, hHj.2]
      exact htnot (Set.mem_iUnion.mpr ⟨j, htEq⟩)
  refine ⟨⟨(x, t), hz⟩, fun hmem ↦ hxE ⟨⟨(x, t), hz⟩, hmem, rfl⟩, rfl, hta, htb⟩

/-- Helper: `GSet \ projZ '' E` is dense in `Cantor` for finite `E`. -/
private theorem dense_generic_base {E : Set ZSpace} (hE : E.Finite) :
    Dense (GSet \ projZ '' E) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨w, -, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  have hcnt : ((⋃ j : ℕ, BSet j) ∪ projZ '' E).Countable :=
    countable_union_BSet.union (hE.image projZ).countable
  have hne : (cylinder w \ ((⋃ j : ℕ, BSet j) ∪ projZ '' E)).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    exact uncountable_cylinder w (hcnt.mono hemp)
  obtain ⟨y, hyw, hynot⟩ := hne
  exact ⟨y, hwU hyw, fun hB ↦ hynot (Or.inl hB), fun hE' ↦ hynot (Or.inr hE')⟩

/-- Helper: for any `x` with infinitely many `true` bits (e.g., `bPt 0 n`), `GSet \ projZ '' E`
has points strictly to the left of `x` in every open neighborhood of `x`. -/
private theorem exists_generic_lt_in_open {E : Set ZSpace} (hE : E.Finite)
    {x : Cantor} (htrue : ∀ N, ∃ k ≥ N, x k = true)
    {U : Set Cantor} (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ y ∈ GSet \ projZ '' E, y ∈ U ∧ cantorLt y x := by
  obtain ⟨w, hxw, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  obtain ⟨k, hk, hxk⟩ := htrue w.length
  let v : List Bool := (List.ofFn fun i : Fin k ↦ x i.val) ++ [false]
  have hv_sub : cylinder v ⊆ cylinder w := by
    intro y hy ⟨i, hi⟩
    have hik : i < v.length := by simp [v]; omega
    have h1 : y i = v[i]'hik := hy ⟨i, hik⟩
    have h2 : v[i]'hik = x i := by
      simp only [v]; rw [List.getElem_append_left (by simp; omega), List.getElem_ofFn]
    rw [h1, h2, hxw ⟨i, hi⟩]
  obtain ⟨y, hyv, hyG⟩ := (dense_iff_inter_open.mp (dense_generic_base hE)) (cylinder v)
    (isOpen_cylinder v) (nonempty_cylinder v)
  refine ⟨y, hyG, hwU (hv_sub hyv), k, fun i hi ↦ ?_, ?_, hxk⟩
  · have hik : i < v.length := by simp [v]; omega
    have h1 : y i = v[i]'hik := hyv ⟨i, hik⟩
    rw [h1]; simp only [v]; rw [List.getElem_append_left (by simp; omega), List.getElem_ofFn]
  · have hkk : k < v.length := by simp [v]
    have h1 : y k = v[k]'hkk := hyv ⟨k, hkk⟩
    rw [h1]; simp only [v]; rw [List.getElem_append_right (by simp)]; simp

/-- Helper: for any `x` with infinitely many `false` bits (e.g., `bPt j n`), `GSet \ projZ '' E`
has points strictly to the right of `x` in every open neighborhood of `x`. -/
private theorem exists_generic_gt_in_open {E : Set ZSpace} (hE : E.Finite)
    {x : Cantor} (hfalse : ∀ N, ∃ k ≥ N, x k = false)
    {U : Set Cantor} (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ y ∈ GSet \ projZ '' E, y ∈ U ∧ cantorLt x y := by
  obtain ⟨w, hxw, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  obtain ⟨k, hk, hxk⟩ := hfalse w.length
  let v : List Bool := (List.ofFn fun i : Fin k ↦ x i.val) ++ [true]
  have hv_sub : cylinder v ⊆ cylinder w := by
    intro y hy ⟨i, hi⟩
    have hik : i < v.length := by simp [v]; omega
    have h1 : y i = v[i]'hik := hy ⟨i, hik⟩
    have h2 : v[i]'hik = x i := by
      simp only [v]; rw [List.getElem_append_left (by simp; omega), List.getElem_ofFn]
    rw [h1, h2, hxw ⟨i, hi⟩]
  obtain ⟨y, hyv, hyG⟩ := (dense_iff_inter_open.mp (dense_generic_base hE)) (cylinder v)
    (isOpen_cylinder v) (nonempty_cylinder v)
  refine ⟨y, hyG, hwU (hv_sub hyv), k, fun i hi ↦ ?_, hxk, ?_⟩
  · have hik : i < v.length := by simp [v]; omega
    have h1 : y i = v[i]'hik := hyv ⟨i, hik⟩
    rw [h1]; simp only [v]; rw [List.getElem_append_left (by simp; omega), List.getElem_ofFn]
  · have hkk : k < v.length := by simp [v]
    have h1 : y k = v[k]'hkk := hyv ⟨k, hkk⟩
    rw [h1]; simp only [v]; rw [List.getElem_append_right (by simp)]; simp

/-- Closure in `Cantor × ℝ` of the color class `{p | ∃ z ∈ Z \ E, z = p ∧ f z = b}`. -/
private abbrev stripColorClosure {E : Set ZSpace} (f : ↥(Eᶜ : Set ZSpace) → Bool) (b : Bool) :
    Set (Cantor × ℝ) :=
  closure {p | ∃ z : ↥(Eᶜ : Set ZSpace), z.val.val = p ∧ f z = b}

/-- The two color-class closures cover `W = Ω ∩ ((G \ projZ '' E) × ℝ)`. -/
private theorem strip_W_subset_color_closures {E : Set ZSpace}
    (f : ↥(Eᶜ : Set ZSpace) → Bool) :
    OmegaSet ∩ ((GSet \ projZ '' E) ×ˢ (univ : Set ℝ)) ⊆
      stripColorClosure f false ∪ stripColorClosure f true := by
  rintro ⟨x, t⟩ ⟨hOm, hxG', _⟩
  rw [stripColorClosure, stripColorClosure, ← closure_union, mem_closure_iff]
  intro U hUo hxtU
  obtain ⟨V, I, hVo, hIo, hxV, htI, hVI⟩ := isOpen_prod_iff.mp hUo x t hxtU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hIo t htI
  set a := max (jumpU 0 x) (t - ε / 2) with ha
  set b := t + ε / 2 with hb
  have hab : a < b := max_lt (by linarith [show jumpU 0 x < t from hOm]) (by linarith)
  have hlt_a : jumpU 0 x < (a + b) / 2 := by
    linarith [le_max_left (jumpU 0 x) (t - ε / 2)]
  obtain ⟨z, hzE, hzx, hza, hzb⟩ := dense_generic_fiber hxG'.1 hxG'.2 hlt_a (b := b) (by linarith)
  have hz_in_I : z.val.2 ∈ I := by
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have ha_ge : t - ε / 2 ≤ a := le_max_right _ _
    constructor <;> linarith
  refine ⟨z.val, hVI ⟨hzx.symm ▸ hxV, hz_in_I⟩, ?_⟩
  cases hfz : f ⟨z, hzE⟩
  · exact Or.inl ⟨⟨z, hzE⟩, rfl, hfz⟩
  · exact Or.inr ⟨⟨z, hzE⟩, rfl, hfz⟩

/-- No surviving point of `Z \ E` belongs to both color-class closures. -/
private theorem strip_surviving_not_both_closures {E : Set ZSpace}
    (f : ↥(Eᶜ : Set ZSpace) → Bool) (hf : Continuous f) (z : ↥(Eᶜ : Set ZSpace)) :
    ¬(z.val.val ∈ stripColorClosure f false ∧ z.val.val ∈ stripColorClosure f true) := by
  intro ⟨h0, h1⟩
  let col := f z
  have hopen_f : IsOpen (f ⁻¹' {col}) := (isOpen_discrete _).preimage hf
  obtain ⟨U', hU'o, hU'eq⟩ := isOpen_induced_iff.mp hopen_f
  obtain ⟨U, hUo, hUeq⟩ := isOpen_induced_iff.mp hU'o
  have hzU : z.val.val ∈ U := by
    have h1 : z ∈ Subtype.val ⁻¹' U' := by rw [hU'eq]; rfl
    exact (Set.ext_iff.mp hUeq z.val).mpr h1
  have hother : z.val.val ∈ stripColorClosure f (!col) := by cases h : col <;> simp [h0, h1]
  obtain ⟨p, hpU, ⟨w, rfl, hfw⟩⟩ := mem_closure_iff.mp hother U hUo hzU
  have hw_col : f w = col := by
    have hw1 : w.val ∈ U' := (Set.ext_iff.mp hUeq w.val).mp hpU
    exact (Set.ext_iff.mp hU'eq w).mp hw1
  rw [hw_col] at hfw
  cases h : col <;> simp [h] at hfw

/-- Baire-category step: if `H = W ∩ A false ∩ A true` is nonempty, there is an index `j`,
a point `(x₀, t₀) ∈ H`, and an open rectangle `V × I ⊆ Ω` around `(x₀, t₀)` with
`H ∩ (V × I) ⊆ HSet (j + 1)`. -/
private theorem strip_H_baire_rect {E : Set ZSpace} (hE : E.Finite)
    (f : ↥(Eᶜ : Set ZSpace) → Bool) (hf : Continuous f)
    (hne : (OmegaSet ∩ ((GSet \ projZ '' E) ×ˢ (univ : Set ℝ)) ∩
      stripColorClosure f false ∩ stripColorClosure f true).Nonempty) :
    ∃ (j : ℕ) (V : Set Cantor) (I : Set ℝ) (x₀ : Cantor) (t₀ : ℝ),
      IsOpen V ∧ IsOpen I ∧ x₀ ∈ V ∧ t₀ ∈ I ∧ V ×ˢ I ⊆ OmegaSet ∧
      (x₀, t₀) ∈ OmegaSet ∩ ((GSet \ projZ '' E) ×ˢ (univ : Set ℝ)) ∩
        stripColorClosure f false ∩ stripColorClosure f true ∧
      (OmegaSet ∩ ((GSet \ projZ '' E) ×ˢ (univ : Set ℝ)) ∩
        stripColorClosure f false ∩ stripColorClosure f true) ∩ (V ×ˢ I) ⊆ HSet (j + 1) := by
  let A := stripColorClosure f
  let G' : Set Cantor := GSet \ projZ '' E
  let W : Set (Cantor × ℝ) := OmegaSet ∩ (G' ×ˢ (univ : Set ℝ))
  let H : Set (Cantor × ℝ) := W ∩ A false ∩ A true
  have hH_sub : H ⊆ ⋃ j : ℕ, HSet (j + 1) := by
    rintro ⟨x, t⟩ ⟨⟨⟨hOm, hxG', _⟩, h0⟩, h1⟩
    by_contra hnot
    have hxnotB : ∀ j, x ∉ BSet j := fun j hj ↦ hxG'.1 (Set.mem_iUnion.mpr ⟨j, hj⟩)
    have hz : (x, t) ∈ ZSet := by
      refine Or.inr ⟨hOm, ?_⟩
      rintro (⟨hx0, _⟩ | hH)
      · exact hxnotB 0 hx0
      · obtain ⟨_, ⟨j, rfl⟩, ⟨hHj, _⟩⟩ := hH
        exact hnot (Set.mem_iUnion.mpr ⟨j, hHj⟩)
    have hzE : (⟨(x, t), hz⟩ : ZSpace) ∉ E := fun hmem ↦ hxG'.2 ⟨_, hmem, rfl⟩
    exact strip_surviving_not_both_closures f hf ⟨⟨(x, t), hz⟩, hzE⟩ ⟨h0, h1⟩
  have hW_gδ : IsGδ W := by
    have hG'_gδ : IsGδ G' := by
      have hcnt : ((⋃ j : ℕ, BSet j) ∪ projZ '' E).Countable :=
        countable_union_BSet.union (hE.image projZ).countable
      have hEq : G' = ⋂ y ∈ (⋃ j : ℕ, BSet j) ∪ projZ '' E, ({y}ᶜ : Set Cantor) := by
        ext x
        simp only [G', GSet, Set.mem_sdiff, mem_compl_iff, mem_iInter, mem_union,
          mem_singleton_iff]
        exact ⟨fun ⟨h1, h2⟩ y hy hEq ↦ by subst hEq; rcases hy with h | h <;> tauto,
          fun h ↦ ⟨fun h1 ↦ h x (Or.inl h1) rfl, fun h2 ↦ h x (Or.inr h2) rfl⟩⟩
      rw [hEq]
      exact IsGδ.biInter_of_isOpen hcnt fun y _ ↦ isClosed_singleton.isOpen_compl
    have hprod_gδ : IsGδ (G' ×ˢ (univ : Set ℝ)) := by
      have hEq : G' ×ˢ (univ : Set ℝ) = Prod.fst ⁻¹' G' := by ext p; simp
      rw [hEq]
      exact hG'_gδ.preimage continuous_fst
    exact isOpen_omegaSet.isGδ.inter hprod_gδ
  have : PolishSpace W := hW_gδ.polishSpace
  let Hsub : Set W := Subtype.val ⁻¹' H
  have hHsub_closed : IsClosed Hsub := by
    have hEq : Hsub = Subtype.val ⁻¹' (A false ∩ A true) := by
      ext ⟨p, hpW⟩; simp [Hsub, H]
    rw [hEq]
    exact (isClosed_closure.inter isClosed_closure).preimage continuous_subtypeVal
  have : PolishSpace Hsub := hHsub_closed.polishSpace
  have hHsub_cov : (univ : Set Hsub) = ⋃ j : ℕ, (fun u : Hsub ↦ u.val.val) ⁻¹' HSet (j + 1) := by
    ext ⟨⟨p, hpW⟩, hpH⟩
    simp only [mem_univ, mem_iUnion, mem_preimage, true_iff]
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hH_sub hpH
    exact ⟨j, hj⟩
  have hex_int : ∃ j : ℕ,
      (interior ((fun u : Hsub ↦ u.val.val) ⁻¹' HSet (j + 1))).Nonempty := by
    by_contra hall
    push Not at hall
    have hd : ∀ j : ℕ, Dense (((fun u : Hsub ↦ u.val.val) ⁻¹' HSet (j + 1))ᶜ) := fun j ↦ by
      rw [dense_iff_closure_eq, closure_compl, hall j, compl_empty]
    have ho : ∀ j : ℕ, IsOpen (((fun u : Hsub ↦ u.val.val) ⁻¹' HSet (j + 1))ᶜ) := fun j ↦
      ((isClosed_HSet (j + 1)).preimage
        (continuous_subtypeVal.comp continuous_subtypeVal)).isOpen_compl
    have hdense := dense_iInter_of_isOpen ho hd
    obtain ⟨p, hpH⟩ := hne
    have : Nonempty Hsub := ⟨⟨⟨p, hpH.1.1⟩, hpH⟩⟩
    obtain ⟨u, hu⟩ := hdense.nonempty
    have : u ∈ ⋃ j : ℕ, (fun u : Hsub ↦ u.val.val) ⁻¹' HSet (j + 1) := hHsub_cov ▸ mem_univ u
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := this
    exact Set.mem_iInter.mp hu j hj
  obtain ⟨j, ⟨u₀, hu₀_int⟩⟩ := hex_int
  obtain ⟨U₀, hU₀o, hU₀_eq⟩ := isOpen_induced_iff.mp (isOpen_interior (s :=
    (fun u : Hsub ↦ u.val.val) ⁻¹' HSet (j + 1)))
  obtain ⟨U, hUo, hU_eq⟩ := isOpen_induced_iff.mp hU₀o
  have hu₀U : u₀.val.val ∈ U := by
    have h1 : u₀.val ∈ U₀ := (Set.ext_iff.mp hU₀_eq u₀).mpr hu₀_int
    exact (Set.ext_iff.mp hU_eq u₀.val).mpr h1
  set x₀ := u₀.val.val.1
  set t₀ := u₀.val.val.2
  have hUOm : IsOpen (U ∩ OmegaSet) := hUo.inter isOpen_omegaSet
  obtain ⟨V, I, hVo, hIo, hx₀V, ht₀I, hVI⟩ :=
    isOpen_prod_iff.mp hUOm x₀ t₀ ⟨hu₀U, u₀.val.property.1⟩
  refine ⟨j, V, I, x₀, t₀, hVo, hIo, hx₀V, ht₀I, fun p hp ↦ (hVI hp).2, u₀.property, ?_⟩
  rintro p ⟨hpH, hpVI⟩
  have hpU : p ∈ U := (hVI hpVI).1
  have hpU₀ : (⟨p, hpH.1.1⟩ : W) ∈ U₀ := (Set.ext_iff.mp hU_eq ⟨p, hpH.1.1⟩).mp hpU
  have hu : (⟨⟨p, hpH.1.1⟩, hpH⟩ : Hsub) ∈
      interior ((fun u : Hsub ↦ u.val.val) ⁻¹' HSet (j + 1)) :=
    (Set.ext_iff.mp hU₀_eq ⟨⟨p, hpH.1.1⟩, hpH⟩).mp hpU₀
  exact interior_subset (s := (fun u : Hsub ↦ u.val.val) ⁻¹' HSet (j + 1)) hu

/-- Helper for `strip_H_rect_false`: if `A c` holds strictly below and strictly above `H_{j+1}`
on `V' ∩ G'`, then `(x₀, t₀) ∈ V' × (tMinus, tPlus)` cannot lie in `A (!c)`. -/
private theorem strip_H_rect_same_color_false {E : Set ZSpace} (hE : E.Finite)
    (f : ↥(Eᶜ : Set ZSpace) → Bool) (hf : Continuous f)
    {j : ℕ} {V' : Set Cantor} {x₀ : Cantor} {t₀ tMinus tPlus : ℝ} {c : Bool}
    (hV'o : IsOpen V') (hx₀V' : x₀ ∈ V')
    (htM : tMinus < t₀) (htP : t₀ < tPlus)
    (hV'I : V' ×ˢ Set.Ioo tMinus tPlus ⊆ OmegaSet)
    (hbelow : ∀ y ∈ V', y ∈ GSet \ projZ '' E → ∀ t ∈ Set.Icc tMinus (jumpL (j + 1) y),
      t < jumpL (j + 1) y → (y, t) ∈ stripColorClosure f c ∧ (y, t) ∉ stripColorClosure f (!c))
    (habove : ∀ y ∈ V', y ∈ GSet \ projZ '' E → ∀ t ∈ Set.Icc (jumpU (j + 1) y) tPlus,
      jumpU (j + 1) y < t → (y, t) ∈ stripColorClosure f c ∧ (y, t) ∉ stripColorClosure f (!c))
    (hu₀_other : (x₀, t₀) ∈ stripColorClosure f (!c)) : False := by
  have hrect_open : IsOpen (V' ×ˢ Set.Ioo tMinus tPlus) := hV'o.prod isOpen_Ioo
  have hu₀_rect : (x₀, t₀) ∈ V' ×ˢ Set.Ioo tMinus tPlus := ⟨hx₀V', htM, htP⟩
  obtain ⟨p, hpRect, ⟨z, rfl, hfz⟩⟩ := mem_closure_iff.mp hu₀_other _ hrect_open hu₀_rect
  have hopen_f : IsOpen (f ⁻¹' {!c}) := (isOpen_discrete _).preimage hf
  obtain ⟨U₁, hU₁o, hU₁eq⟩ := isOpen_induced_iff.mp hopen_f
  obtain ⟨U₂, hU₂o, hU₂eq⟩ := isOpen_induced_iff.mp hU₁o
  have hzU₂ : z.val.val ∈ U₂ := by
    have h1 : z.val ∈ U₁ := (Set.ext_iff.mp hU₁eq z).mpr hfz
    exact (Set.ext_iff.mp hU₂eq z.val).mpr h1
  have hcomb_open : IsOpen ((V' ×ˢ Set.Ioo tMinus tPlus) ∩ U₂ ∩ OmegaSet) :=
    (hrect_open.inter hU₂o).inter isOpen_omegaSet
  obtain ⟨V₂, I₂, hV₂o, hI₂o, hzV₂, hzI₂, hV₂I₂⟩ :=
    isOpen_prod_iff.mp hcomb_open z.val.val.1 z.val.val.2 ⟨⟨hpRect, hzU₂⟩, hV'I hpRect⟩
  obtain ⟨y, hyV₂, hyG'⟩ :=
    (dense_iff_inter_open.mp (dense_generic_base hE)) V₂ hV₂o ⟨_, hzV₂⟩
  obtain ⟨ε₂, hε₂, hball₂⟩ := Metric.isOpen_iff.mp hI₂o z.val.val.2 hzI₂
  have hlu_y : jumpL (j + 1) y = jumpU (j + 1) y :=
    jumpL_eq_jumpU_of_not_mem (j + 1) fun hm ↦ hyG'.1 (Set.mem_iUnion.mpr ⟨j + 1, hm⟩)
  have hy_t_Om : jumpU 0 y < z.val.val.2 :=
    (hV₂I₂ (show (y, z.val.val.2) ∈ V₂ ×ˢ I₂ from ⟨hyV₂, hzI₂⟩)).2
  set a0 := max (jumpU 0 y) (z.val.val.2 - ε₂ / 2) with ha0_def
  set b0 := z.val.val.2 + ε₂ / 2 with hb0_def
  have ha0_lt_b0 : a0 < b0 := max_lt (by linarith) (by linarith)
  have hsub_int : ∃ a b : ℝ, jumpU 0 y < a ∧ a < b ∧ Set.Ioo a b ⊆ I₂ ∧
      (∀ s ∈ Set.Ioo a b, s ≠ jumpL (j + 1) y) := by
    set mid := (a0 + b0) / 2 with hmid_def
    by_cases hcmp : jumpL (j + 1) y ≤ mid
    · refine ⟨(mid + b0) / 2, b0, by linarith [le_max_left (jumpU 0 y) (z.val.val.2 - ε₂ / 2)],
        by linarith, fun s ⟨hs1, hs2⟩ ↦ hball₂ (by
          rw [Metric.mem_ball, Real.dist_eq, abs_lt]
          constructor <;> linarith [le_max_right (jumpU 0 y) (z.val.val.2 - ε₂ / 2)]),
        fun s ⟨hs1, _⟩ ↦ by linarith⟩
    · refine ⟨a0 + (mid - a0) / 2, mid,
        by linarith [le_max_left (jumpU 0 y) (z.val.val.2 - ε₂ / 2)],
        by linarith, fun s ⟨hs1, hs2⟩ ↦ hball₂ (by
          rw [Metric.mem_ball, Real.dist_eq, abs_lt]
          constructor <;> linarith [le_max_right (jumpU 0 y) (z.val.val.2 - ε₂ / 2)]),
        fun s ⟨_, hs2⟩ ↦ by linarith⟩
  obtain ⟨a, b, ha0, hab, hI₂sub, hne_j⟩ := hsub_int
  obtain ⟨w, hwE, hwy, hwa, hwb⟩ := dense_generic_fiber hyG'.1 hyG'.2 ha0 hab
  have hw_in : w.val ∈ (V' ×ˢ Set.Ioo tMinus tPlus) ∩ U₂ ∩ OmegaSet :=
    hV₂I₂ ⟨hwy.symm ▸ hyV₂, hI₂sub ⟨hwa, hwb⟩⟩
  have hfw : f ⟨w, hwE⟩ = !c := by
    have hw1 : w ∈ U₁ := (Set.ext_iff.mp hU₂eq w).mp hw_in.1.2
    exact (Set.ext_iff.mp hU₁eq ⟨w, hwE⟩).mp hw1
  have hw_mem_A : (y, w.val.2) ∈ stripColorClosure f (!c) :=
    subset_closure ⟨⟨w, hwE⟩, Prod.ext hwy rfl, hfw⟩
  have hyV' : y ∈ V' := hwy ▸ hw_in.1.1.1
  rcases lt_or_gt_of_ne (hne_j w.val.2 ⟨hwa, hwb⟩) with hlt_j | hgt_j
  · exact (hbelow y hyV' hyG' w.val.2 ⟨hw_in.1.1.2.1.le, hlt_j.le⟩ hlt_j).2 hw_mem_A
  · exact (habove y hyV' hyG' w.val.2 ⟨(hlu_y ▸ hgt_j).le, hw_in.1.1.2.2.le⟩
      (hlu_y ▸ hgt_j)).2 hw_mem_A

/-- Helper: if a preconnected real interval `S` avoids `H` over `y ∈ G'` inside `V × I`,
and contains a point `t₀` outside `A (!c)`, then every `t ∈ S` lies in `A c \ A (!c)`. -/
private theorem strip_interval_monochromatic {E : Set ZSpace}
    (f : ↥(Eᶜ : Set ZSpace) → Bool)
    {j : ℕ} {V : Set Cantor} {I S : Set ℝ} {y : Cantor} {t₀ : ℝ} {c : Bool}
    (hS_conn : IsPreconnected S) (hS_I : S ⊆ I) (hVI : V ×ˢ I ⊆ OmegaSet)
    (hyV : y ∈ V) (hyG' : y ∈ GSet \ projZ '' E)
    (hH_VI_sub : (OmegaSet ∩ ((GSet \ projZ '' E) ×ˢ (univ : Set ℝ)) ∩
      stripColorClosure f false ∩ stripColorClosure f true) ∩ (V ×ˢ I) ⊆ HSet (j + 1))
    (hS_disj_H : ∀ s ∈ S, (y, s) ∉ HSet (j + 1))
    (ht₀S : t₀ ∈ S) (ht₀_not : (y, t₀) ∉ stripColorClosure f (!c)) :
    ∀ t ∈ S, (y, t) ∈ stripColorClosure f c ∧ (y, t) ∉ stripColorClosure f (!c) := by
  let A := stripColorClosure f
  have hdisj : Disjoint ((fun s ↦ (y, s)) ⁻¹' A c ∩ S) ((fun s ↦ (y, s)) ⁻¹' A (!c) ∩ S) := by
    rw [Set.disjoint_left]
    rintro s ⟨h1, hsS⟩ ⟨h2, _⟩
    have hsI : s ∈ I := hS_I hsS
    have hsOm : (y, s) ∈ OmegaSet := hVI ⟨hyV, hsI⟩
    have hsH : (y, s) ∈ OmegaSet ∩ ((GSet \ projZ '' E) ×ˢ (univ : Set ℝ)) ∩
        A false ∩ A true := by
      cases c
      · exact ⟨⟨⟨hsOm, hyG', mem_univ _⟩, h1⟩, h2⟩
      · exact ⟨⟨⟨hsOm, hyG', mem_univ _⟩, h2⟩, h1⟩
    exact hS_disj_H s hsS (hH_VI_sub ⟨hsH, hyV, hsI⟩)
  have hcov : S ⊆ (fun s ↦ (y, s)) ⁻¹' A c ∪ (fun s ↦ (y, s)) ⁻¹' A (!c) := fun s hsS ↦ by
    have hsW : (y, s) ∈ OmegaSet ∩ ((GSet \ projZ '' E) ×ˢ (univ : Set ℝ)) :=
      ⟨hVI ⟨hyV, hS_I hsS⟩, hyG', mem_univ _⟩
    rcases strip_W_subset_color_closures f hsW with h | h <;> cases c <;> simp [A, h]
  have hcl1 : IsClosed ((fun s ↦ (y, s)) ⁻¹' A c) :=
    isClosed_closure.preimage (continuous_const.prodMk continuous_id)
  have hcl2 : IsClosed ((fun s ↦ (y, s)) ⁻¹' A (!c)) :=
    isClosed_closure.preimage (continuous_const.prodMk continuous_id)
  have hsub := isPreconnected_iff_subset_of_disjoint_closed.mp hS_conn
    ((fun s ↦ (y, s)) ⁻¹' A c) ((fun s ↦ (y, s)) ⁻¹' A (!c)) hcl1 hcl2 hcov
    (by
      ext s; simp only [mem_inter_iff, mem_empty_iff_false, iff_false]
      rintro ⟨hs, h1, h2⟩; exact Set.disjoint_left.mp hdisj ⟨h1, hs⟩ ⟨h2, hs⟩)
  have hsub1 : S ⊆ (fun s ↦ (y, s)) ⁻¹' A c :=
    hsub.resolve_right fun h2 ↦ ht₀_not (h2 ht₀S)
  intro t htS
  exact ⟨hsub1 htS, fun hnot ↦ Set.disjoint_left.mp hdisj ⟨hsub1 htS, htS⟩ ⟨hnot, htS⟩⟩

/-- Given a Baire rectangle `V × I ⊆ Ω` with `(x₀, t₀) ∈ H ∩ (V × I) ⊆ HSet (j + 1)`,
derive a contradiction by pushing a surviving midpoint of `B_{j+1}` into both closures. -/
private theorem strip_H_rect_false {E : Set ZSpace} (hE : E.Finite)
    (f : ↥(Eᶜ : Set ZSpace) → Bool) (hf : Continuous f)
    {j : ℕ} {V : Set Cantor} {I : Set ℝ} {x₀ : Cantor} {t₀ : ℝ}
    (hVo : IsOpen V) (hIo : IsOpen I) (hx₀V : x₀ ∈ V) (ht₀I : t₀ ∈ I)
    (hVI : V ×ˢ I ⊆ OmegaSet)
    (hu₀H : (x₀, t₀) ∈ OmegaSet ∩ ((GSet \ projZ '' E) ×ˢ (univ : Set ℝ)) ∩
      stripColorClosure f false ∩ stripColorClosure f true)
    (hH_VI_sub : (OmegaSet ∩ ((GSet \ projZ '' E) ×ˢ (univ : Set ℝ)) ∩
      stripColorClosure f false ∩ stripColorClosure f true) ∩ (V ×ˢ I) ⊆ HSet (j + 1)) :
    False := by
  let A := stripColorClosure f
  let G' : Set Cantor := GSet \ projZ '' E
  let W : Set (Cantor × ℝ) := OmegaSet ∩ (G' ×ˢ (univ : Set ℝ))
  let H : Set (Cantor × ℝ) := W ∩ A false ∩ A true
  have hW_cov : W ⊆ A false ∪ A true := strip_W_subset_color_closures f
  have hsurv_disj := strip_surviving_not_both_closures f hf
  have hu₀_Hj : (x₀, t₀) ∈ HSet (j + 1) := hH_VI_sub ⟨hu₀H, hx₀V, ht₀I⟩
  have hx₀_notB : x₀ ∉ BSet (j + 1) := fun hmem ↦
    hu₀H.1.1.2.1.1 (Set.mem_iUnion.mpr ⟨j + 1, hmem⟩)
  have ht₀_eq : jumpL (j + 1) x₀ = t₀ ∧ jumpU (j + 1) x₀ = t₀ := by
    have hlu := jumpL_eq_jumpU_of_not_mem (j + 1) hx₀_notB
    exact ⟨by linarith [hu₀_Hj.1, hu₀_Hj.2], by linarith [hu₀_Hj.1, hu₀_Hj.2]⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hIo t₀ ht₀I
  set tMinus := t₀ - ε / 2 with htM_def
  set tPlus := t₀ + ε / 2 with htP_def
  have htM_I : tMinus ∈ I :=
    hball (by rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith)
  have htP_I : tPlus ∈ I :=
    hball (by rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith)
  have htM_Om : (x₀, tMinus) ∈ OmegaSet := hVI (show (x₀, tMinus) ∈ V ×ˢ I from ⟨hx₀V, htM_I⟩)
  have htP_Om : (x₀, tPlus) ∈ OmegaSet := hVI (show (x₀, tPlus) ∈ V ×ˢ I from ⟨hx₀V, htP_I⟩)
  have htM_notH : (x₀, tMinus) ∉ H := fun hM ↦ by
    have := hH_VI_sub ⟨hM, hx₀V, htM_I⟩
    linarith [this.1, ht₀_eq.1]
  have htP_notH : (x₀, tPlus) ∉ H := fun hP ↦ by
    have := hH_VI_sub ⟨hP, hx₀V, htP_I⟩
    linarith [this.2, ht₀_eq.2]
  have hM_cov := hW_cov ⟨htM_Om, hu₀H.1.1.2.1, mem_univ _⟩
  have hP_cov := hW_cov ⟨htP_Om, hu₀H.1.1.2.1, mem_univ _⟩
  have hex_cM : ∃ cM : Bool, (x₀, tMinus) ∈ A cM ∧ (x₀, tMinus) ∉ A (!cM) := by
    rcases hM_cov with h0 | h1
    · exact ⟨false, h0, fun h1 ↦ htM_notH ⟨⟨⟨htM_Om, hu₀H.1.1.2.1, mem_univ _⟩, h0⟩, h1⟩⟩
    · exact ⟨true, h1, fun h0 ↦ htM_notH ⟨⟨⟨htM_Om, hu₀H.1.1.2.1, mem_univ _⟩, h0⟩, h1⟩⟩
  have hex_cP : ∃ cP : Bool, (x₀, tPlus) ∈ A cP ∧ (x₀, tPlus) ∉ A (!cP) := by
    rcases hP_cov with h0 | h1
    · exact ⟨false, h0, fun h1 ↦ htP_notH ⟨⟨⟨htP_Om, hu₀H.1.1.2.1, mem_univ _⟩, h0⟩, h1⟩⟩
    · exact ⟨true, h1, fun h0 ↦ htP_notH ⟨⟨⟨htP_Om, hu₀H.1.1.2.1, mem_univ _⟩, h0⟩, h1⟩⟩
  obtain ⟨cM, _, hcM_not⟩ := hex_cM
  obtain ⟨cP, _, hcP_not⟩ := hex_cP
  let V' : Set Cantor :=
    V ∩
    {y | (tMinus - jumpOffset (j + 1)) / jumpScale (j + 1) < baseL (j + 1) y} ∩
    {y | baseU (j + 1) y < (tPlus - jumpOffset (j + 1)) / jumpScale (j + 1)} ∩
    ((fun y ↦ (y, tMinus)) ⁻¹' (A (!cM))ᶜ) ∩
    ((fun y ↦ (y, tPlus)) ⁻¹' (A (!cP))ᶜ)
  have hV'o : IsOpen V' :=
    (((hVo.inter (isOpen_baseL_gt (j + 1) _)).inter (isOpen_baseU_lt (j + 1) _)).inter
      (isClosed_closure.isOpen_compl.preimage (continuous_id.prodMk continuous_const))).inter
      (isClosed_closure.isOpen_compl.preimage (continuous_id.prodMk continuous_const))
  have hx₀V' : x₀ ∈ V' := by
    refine ⟨⟨⟨⟨hx₀V, ?_⟩, ?_⟩, hcM_not⟩, hcP_not⟩
    · change (tMinus - jumpOffset (j + 1)) / jumpScale (j + 1) < baseL (j + 1) x₀
      rw [div_lt_iff₀ (jumpScale_pos (j + 1))]
      simp only [jumpL] at ht₀_eq; linarith [ht₀_eq.1]
    · change baseU (j + 1) x₀ < (tPlus - jumpOffset (j + 1)) / jumpScale (j + 1)
      rw [lt_div_iff₀ (jumpScale_pos (j + 1))]
      simp only [jumpU] at ht₀_eq; linarith [ht₀_eq.2]
  have hV'_bounds : ∀ y ∈ V', tMinus < jumpL (j + 1) y ∧ jumpU (j + 1) y < tPlus := by
    intro y hy
    have h1 := (div_lt_iff₀ (jumpScale_pos (j + 1))).mp hy.1.1.1.2
    have h2 := (lt_div_iff₀ (jumpScale_pos (j + 1))).mp hy.1.1.2
    simp only [jumpL, jumpU]
    exact ⟨by linarith, by linarith⟩
  have hbelow : ∀ y ∈ V', y ∈ G' → ∀ t ∈ Set.Icc tMinus (jumpL (j + 1) y),
      t < jumpL (j + 1) y → (y, t) ∈ A cM ∧ (y, t) ∉ A (!cM) := fun y hyV' hyG' t htIcc htlt ↦
    strip_interval_monochromatic f isPreconnected_Ico
      (fun s ⟨hs1, hs2⟩ ↦ hball (by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        have := (hV'_bounds y hyV').2; have := jumpL_le_jumpU (j + 1) y
        constructor <;> linarith))
      hVI hyV'.1.1.1.1 hyG' hH_VI_sub (fun s ⟨_, hs2⟩ hH ↦ by linarith [hH.1])
      ⟨le_rfl, (hV'_bounds y hyV').1⟩ hyV'.1.2 t ⟨htIcc.1, htlt⟩
  have habove : ∀ y ∈ V', y ∈ G' → ∀ t ∈ Set.Icc (jumpU (j + 1) y) tPlus,
      jumpU (j + 1) y < t → (y, t) ∈ A cP ∧ (y, t) ∉ A (!cP) := fun y hyV' hyG' t htIcc htgt ↦
    strip_interval_monochromatic f isPreconnected_Ioc
      (fun s ⟨hs1, hs2⟩ ↦ hball (by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        have := (hV'_bounds y hyV').1; have := jumpL_le_jumpU (j + 1) y
        constructor <;> linarith))
      hVI hyV'.1.1.1.1 hyG' hH_VI_sub (fun s ⟨hs1, _⟩ hH ↦ by linarith [hH.2])
      ⟨(hV'_bounds y hyV').2, le_rfl⟩ hyV'.2 t ⟨htgt, htIcc.2⟩
  have hdiff : cM ≠ cP := by
    intro hEq
    subst hEq
    have hu₀_other : (x₀, t₀) ∈ A (!cM) := by
      cases h : cM
      · exact hu₀H.2
      · exact hu₀H.1.2
    refine strip_H_rect_same_color_false hE f hf hV'o hx₀V' (by linarith) (by linarith)
      (fun p hp ↦ hVI ⟨hp.1.1.1.1.1, hball (by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        constructor <;> linarith [hp.2.1, hp.2.2])⟩)
      hbelow habove hu₀_other
  have hV'_inf : (V' ∩ BSet (j + 1)).Infinite := by
    intro hfin
    have hV'_uncount : ¬V'.Countable := by
      obtain ⟨w, -, hwV'⟩ := exists_cylinder_subset_of_isOpen hV'o hx₀V'
      exact fun hc ↦ uncountable_cylinder w (hc.mono hwV')
    have hne_diff : (V' \ (V' ∩ BSet (j + 1))).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
      exact hV'_uncount (hfin.countable.mono hemp)
    obtain ⟨y, ⟨hyV', hynot⟩, hyB⟩ := (dense_iff_inter_open.mp (dense_BSet (j + 1))) _
      (hV'o.sdiff hfin.isClosed) hne_diff
    exact hynot ⟨hyV', hyB⟩
  have hex_n : ∃ n : ℕ, bPt (j + 1) n ∈ V' ∧ bPt (j + 1) n ∉ projZ '' E := by
    have hne_n : ((V' ∩ BSet (j + 1)) \ projZ '' E).Nonempty :=
      (hV'_inf.sdiff (hE.image projZ)).nonempty
    obtain ⟨_, ⟨hyV', ⟨n, rfl⟩⟩, hynotE⟩ := hne_n
    exact ⟨n, hyV', hynotE⟩
  obtain ⟨n, hnV', hnE⟩ := hex_n
  set b := bPt (j + 1) n
  set tMid := jumpMid (j + 1) n
  have htMid_Ioo : tMinus < tMid ∧ tMid < tPlus := by
    have hb := hV'_bounds b hnV'
    exact ⟨hb.1.trans (jumpL_lt_jumpMid (j + 1) n), (jumpMid_lt_jumpU (j + 1) n).trans hb.2⟩
  have htMid_I : tMid ∈ I := hball (by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [htMid_Ioo.1, htMid_Ioo.2])
  have htMid_Om : (b, tMid) ∈ OmegaSet := hVI ⟨hnV'.1.1.1.1, htMid_I⟩
  have hMid_Z : (b, tMid) ∈ ZSet := by
    refine Or.inr ⟨htMid_Om, ?_⟩
    rintro (⟨hb0, _⟩ | hH)
    · exact Set.disjoint_left.mp (BSet_disjoint (Nat.succ_ne_zero j)) (mem_range_self n) hb0
    · obtain ⟨_, ⟨i, rfl⟩, ⟨hHi, hnotMi⟩⟩ := hH
      by_cases hij : i = j
      · subst hij; exact hnotMi (mem_range_self n)
      · exact Set.disjoint_left.mp (MSet_disjoint_HSet (Nat.succ_ne_succ_iff.mpr hij))
          (mem_range_self n) hHi
  have hMid_notE : (⟨(b, tMid), hMid_Z⟩ : ZSpace) ∉ E := fun hm ↦ hnE ⟨_, hm, rfl⟩
  have hMid_cP : (b, tMid) ∈ A cP := by
    rw [mem_closure_iff]
    intro U₁ hU₁o hMidU₁
    obtain ⟨V₁, I₁, hV₁o, hI₁o, hbV₁, htMidI₁, hV₁I₁⟩ := isOpen_prod_iff.mp hU₁o b tMid hMidU₁
    obtain ⟨y, hyG', hyV, hylt⟩ := exists_generic_lt_in_open hE (twoSided_bPt (j + 1) n).1
      (hV₁o.inter hV'o) ⟨hbV₁, hnV'⟩
    have hgt_y : jumpU (j + 1) y < tMid :=
      (jumpU_le_jumpL_of_lt (j + 1) hylt).trans_lt (jumpL_lt_jumpMid (j + 1) n)
    have hy_A : (y, tMid) ∈ A cP :=
      (habove y hyV.2 hyG' tMid ⟨hgt_y.le, htMid_Ioo.2.le⟩ hgt_y).1
    exact mem_closure_iff.mp hy_A U₁ hU₁o (hV₁I₁ ⟨hyV.1, htMidI₁⟩)
  have hMid_cM : (b, tMid) ∈ A cM := by
    rw [mem_closure_iff]
    intro U₁ hU₁o hMidU₁
    obtain ⟨V₁, I₁, hV₁o, hI₁o, hbV₁, htMidI₁, hV₁I₁⟩ := isOpen_prod_iff.mp hU₁o b tMid hMidU₁
    obtain ⟨y, hyG', hyV, hygt⟩ := exists_generic_gt_in_open hE (twoSided_bPt (j + 1) n).2
      (hV₁o.inter hV'o) ⟨hbV₁, hnV'⟩
    have hlt_y : tMid < jumpL (j + 1) y :=
      (jumpMid_lt_jumpU (j + 1) n).trans_le (jumpU_le_jumpL_of_lt (j + 1) hygt)
    have hy_A : (y, tMid) ∈ A cM :=
      (hbelow y hyV.2 hyG' tMid ⟨htMid_Ioo.1.le, hlt_y.le⟩ hlt_y).1
    exact mem_closure_iff.mp hy_A U₁ hU₁o (hV₁I₁ ⟨hyV.1, htMidI₁⟩)
  cases hcM : cM <;> cases hcP : cP
  · exact hdiff (hcM.trans hcP.symm)
  · exact hsurv_disj ⟨⟨(b, tMid), hMid_Z⟩, hMid_notE⟩ ⟨hcM ▸ hMid_cM, hcP ▸ hMid_cP⟩
  · exact hsurv_disj ⟨⟨(b, tMid), hMid_Z⟩, hMid_notE⟩ ⟨hcP ▸ hMid_cP, hcM ▸ hMid_cM⟩
  · exact hdiff (hcM.trans hcP.symm)

/-- Core Baire-category claim of Lemma 5: for finite `E ⊆ ZSpace` and continuous
`f : ZSpace \ E → Bool`, `f` is constant on every generic fiber over `x ∈ G \ projZ '' E`. -/
private theorem strip_constant_on_generic_fibers {E : Set ZSpace} (hE : E.Finite)
    (f : ↥(Eᶜ : Set ZSpace) → Bool) (hf : Continuous f) :
    ∀ {x : Cantor}, x ∈ GSet \ projZ '' E →
      ∀ (z₁ z₂ : ↥(Eᶜ : Set ZSpace)), z₁.val.val.1 = x → z₂.val.val.1 = x → f z₁ = f z₂ := by
  let A := stripColorClosure f
  let G' : Set Cantor := GSet \ projZ '' E
  let W : Set (Cantor × ℝ) := OmegaSet ∩ (G' ×ˢ (univ : Set ℝ))
  let H : Set (Cantor × ℝ) := W ∩ A false ∩ A true
  have hW_cov : W ⊆ A false ∪ A true := strip_W_subset_color_closures f
  have hH_empty : H = ∅ := by
    by_contra hne
    obtain ⟨j, V, I, x₀, t₀, hVo, hIo, hx₀V, ht₀I, hVI, hu₀H, hH_VI_sub⟩ :=
      strip_H_baire_rect hE f hf (ne_empty_iff_nonempty.mp hne)
    exact strip_H_rect_false hE f hf hVo hIo hx₀V ht₀I hVI hu₀H hH_VI_sub
  intro x hxG' z₁ z₂ hz₁ hz₂
  have hdisj : Disjoint ((fun t ↦ (x, t)) ⁻¹' A false ∩ Set.Ioi (jumpU 0 x))
      ((fun t ↦ (x, t)) ⁻¹' A true ∩ Set.Ioi (jumpU 0 x)) := by
    rw [Set.disjoint_left]
    rintro t ⟨h0, ht⟩ ⟨h1, _⟩
    have : (x, t) ∈ H := ⟨⟨⟨ht, hxG', mem_univ _⟩, h0⟩, h1⟩
    rw [hH_empty] at this
    exact this
  have hcov : Set.Ioi (jumpU 0 x) ⊆
      (fun t ↦ (x, t)) ⁻¹' A false ∪ (fun t ↦ (x, t)) ⁻¹' A true := fun t ht ↦
    hW_cov ⟨ht, hxG', mem_univ _⟩
  have hsub := isPreconnected_iff_subset_of_disjoint_closed.mp (isPreconnected_Ioi (a := jumpU 0 x))
    ((fun t ↦ (x, t)) ⁻¹' A false) ((fun t ↦ (x, t)) ⁻¹' A true)
    (isClosed_closure.preimage (continuous_const.prodMk continuous_id))
    (isClosed_closure.preimage (continuous_const.prodMk continuous_id)) hcov
    (by
      ext t; simp only [mem_inter_iff, mem_empty_iff_false, iff_false]
      rintro ⟨ht, h1, h2⟩; exact Set.disjoint_left.mp hdisj ⟨h1, ht⟩ ⟨h2, ht⟩)
  have hz_mem_Ioi :
      ∀ z : ↥(Eᶜ : Set ZSpace), z.val.val.1 = x → z.val.val.2 ∈ Set.Ioi (jumpU 0 x) := by
    intro z hzx
    rcases z.val.property with ⟨n, hn⟩ | ⟨hOm, _⟩
    · exfalso; exact hxG'.1 (Set.mem_iUnion.mpr ⟨0, n, (congrArg Prod.fst hn).trans hzx⟩)
    · exact hzx ▸ hOm
  have hz₁_A : z₁.val.val.2 ∈ (fun t ↦ (x, t)) ⁻¹' A (f z₁) :=
    subset_closure ⟨z₁, Prod.ext hz₁ rfl, rfl⟩
  have hz₂_A : z₂.val.val.2 ∈ (fun t ↦ (x, t)) ⁻¹' A (f z₂) :=
    subset_closure ⟨z₂, Prod.ext hz₂ rfl, rfl⟩
  rcases hsub with hsub0 | hsub1
  · have hf1 : f z₁ = false := by
      cases h : f z₁
      · rfl
      · exfalso
        exact Set.disjoint_left.mp hdisj ⟨hsub0 (hz_mem_Ioi z₁ hz₁), hz_mem_Ioi z₁ hz₁⟩
          ⟨h ▸ hz₁_A, hz_mem_Ioi z₁ hz₁⟩
    have hf2 : f z₂ = false := by
      cases h : f z₂
      · rfl
      · exfalso
        exact Set.disjoint_left.mp hdisj ⟨hsub0 (hz_mem_Ioi z₂ hz₂), hz_mem_Ioi z₂ hz₂⟩
          ⟨h ▸ hz₂_A, hz_mem_Ioi z₂ hz₂⟩
    exact hf1.trans hf2.symm
  · have hf1 : f z₁ = true := by
      cases h : f z₁
      · exfalso
        exact Set.disjoint_left.mp hdisj ⟨h ▸ hz₁_A, hz_mem_Ioi z₁ hz₁⟩
          ⟨hsub1 (hz_mem_Ioi z₁ hz₁), hz_mem_Ioi z₁ hz₁⟩
      · rfl
    have hf2 : f z₂ = true := by
      cases h : f z₂
      · exfalso
        exact Set.disjoint_left.mp hdisj ⟨h ▸ hz₂_A, hz_mem_Ioi z₂ hz₂⟩
          ⟨hsub1 (hz_mem_Ioi z₂ hz₂), hz_mem_Ioi z₂ hz₂⟩
      · rfl
    exact hf1.trans hf2.symm

/-- **Lemma 5 (`strip`)** of Rodrigues: for any finite `E ⊆ ZSpace` and continuous
`f : ZSpace \ E → Bool`, the three coloring-detection assertions (1)–(3) hold. -/
theorem strip_coloring_detection {E : Set ZSpace} (hE : E.Finite)
    (f : ↥(Eᶜ : Set ZSpace) → Bool) (hf : Continuous f) :
    (∀ b : Bool, (∃ z : ↥(Eᶜ : Set ZSpace), f z = b) →
      ∃ n : ℕ, ∃ h : ePt n ∉ E, f ⟨ePt n, h⟩ = b) ∧
    (∀ x ∉ BSet 0, ∃ U : Set Cantor, IsOpen U ∧ x ∈ U ∧ ∃ b : Bool,
      ∀ n : ℕ, bPt 0 n ∈ U → ∀ h : ePt n ∉ E, f ⟨ePt n, h⟩ = b) ∧
    (∀ n : ℕ, ∀ hn : ePt n ∉ E, ∃ U : Set Cantor, IsOpen U ∧ bPt 0 n ∈ U ∧
      ∀ m : ℕ, bPt 0 m ∈ U → cantorLt (bPt 0 m) (bPt 0 n) →
        ∀ hm : ePt m ∉ E, f ⟨ePt m, hm⟩ = f ⟨ePt n, hn⟩) := by
  -- Helper: if `f = b` on generic points over `V`, then `f = b` on surviving `ePt n` in `V`.
  have hmark_of_generic : ∀ {V : Set Cantor} (_ : IsOpen V) {b : Bool},
      (∀ y ∈ V, y ∈ GSet \ projZ '' E →
        ∀ z : ↥(Eᶜ : Set ZSpace), z.val.val.1 = y → f z = b) →
      ∀ n : ℕ, bPt 0 n ∈ V → ∀ h : ePt n ∉ E, f ⟨ePt n, h⟩ = b := by
    intro V hVo b hgen n hnV hnE
    -- Pick an open neighborhood `W × I` of `ePt n = (bPt 0 n, jumpMid 0 n)` where `f` is constant
    -- equal to `f ⟨ePt n, hnE⟩`, with `W ⊆ V` and `I ⊆ (jumpL 0 (bPt 0 n), jumpU 0 (bPt 0 n))`.
    have hopen_f : IsOpen (f ⁻¹' {f ⟨ePt n, hnE⟩}) := (isOpen_discrete _).preimage hf
    obtain ⟨U₁, hU₁o, hU₁eq⟩ := isOpen_induced_iff.mp hopen_f
    obtain ⟨U₂, hU₂o, hU₂eq⟩ := isOpen_induced_iff.mp hU₁o
    have heU₂ : (bPt 0 n, jumpMid 0 n) ∈ U₂ := by
      have h1 : ePt n ∈ U₁ := (Set.ext_iff.mp hU₁eq ⟨ePt n, hnE⟩).mpr rfl
      exact (Set.ext_iff.mp hU₂eq (ePt n)).mpr h1
    have hopen_box : IsOpen (U₂ ∩ (V ×ˢ Set.Ioo (jumpL 0 (bPt 0 n)) (jumpU 0 (bPt 0 n)))) :=
      hU₂o.inter (hVo.prod isOpen_Ioo)
    obtain ⟨W, I, hWo, hIo, hbW, hmidI, hWI⟩ :=
      isOpen_prod_iff.mp hopen_box (bPt 0 n) (jumpMid 0 n)
        ⟨heU₂, hnV, jumpL_lt_jumpMid 0 n, jumpMid_lt_jumpU 0 n⟩
    obtain ⟨y, hyG', hyW, hylt⟩ :=
      exists_generic_lt_in_open hE (twoSided_bPt 0 n).1 hWo hbW
    -- Since `y <ₗ bPt 0 n`, `jumpU 0 y ≤ jumpL 0 (bPt 0 n) < jumpMid 0 n`!
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hIo (jumpMid 0 n) hmidI
    have hU_lt : jumpU 0 y < jumpMid 0 n :=
      (jumpU_le_jumpL_of_lt 0 hylt).trans_lt (jumpL_lt_jumpMid 0 n)
    set a := max (jumpU 0 y) (jumpMid 0 n - ε / 2) with ha_def
    set b' := jumpMid 0 n + ε / 2 with hb'_def
    have hab' : a < b' := max_lt (by linarith) (by linarith)
    have hlt_a : jumpU 0 y < (a + b') / 2 := by
      linarith [le_max_left (jumpU 0 y) (jumpMid 0 n - ε / 2)]
    obtain ⟨z, hzE, hzy, hza, hzb⟩ :=
      dense_generic_fiber hyG'.1 hyG'.2 hlt_a (b := b') (by linarith)
    have hzI : z.val.2 ∈ I := hball (by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [le_max_right (jumpU 0 y) (jumpMid 0 n - ε / 2)])
    have hz_in := hWI ⟨hzy.symm ▸ hyW, hzI⟩
    have hfz1 : f ⟨z, hzE⟩ = f ⟨ePt n, hnE⟩ := by
      have h1 : z ∈ U₁ := (Set.ext_iff.mp hU₂eq z).mp hz_in.1
      exact (Set.ext_iff.mp hU₁eq ⟨z, hzE⟩).mp h1
    have hfz2 : f ⟨z, hzE⟩ = b := hgen y (hzy ▸ hz_in.2.1) hyG' ⟨z, hzE⟩ hzy
    exact hfz1.symm.trans hfz2
  -- Helper: given an open rectangle `V × I ⊆ OmegaSet` and `b : Bool` such that `f = b` on
  -- `(V × I) ∩ (Z \ E)`, every generic point over `y ∈ V ∩ (G \ projZ '' E)` has `f = b`.
  have hgen_of_rect : ∀ {V : Set Cantor} {I : Set ℝ} {b : Bool},
      IsOpen V → IsOpen I → I.Nonempty → V ×ˢ I ⊆ OmegaSet →
      (∀ z : ↥(Eᶜ : Set ZSpace), z.val.val ∈ V ×ˢ I → f z = b) →
      ∀ y ∈ V, y ∈ GSet \ projZ '' E →
        ∀ z : ↥(Eᶜ : Set ZSpace), z.val.val.1 = y → f z = b := by
    intro V I b _ hIo ⟨t₀, ht₀I⟩ hsub hrect y hyV hyG' z hzy
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hIo t₀ ht₀I
    have hOm : jumpU 0 y < t₀ := hsub (show (y, t₀) ∈ V ×ˢ I from ⟨hyV, ht₀I⟩)
    set a := max (jumpU 0 y) (t₀ - ε / 2) with ha_def
    set b' := t₀ + ε / 2 with hb'_def
    have hab' : a < b' := max_lt (by linarith) (by linarith)
    have hlt_a : jumpU 0 y < (a + b') / 2 := by
      linarith [le_max_left (jumpU 0 y) (t₀ - ε / 2)]
    obtain ⟨w, hwE, hwy, hwa, hwb⟩ :=
      dense_generic_fiber hyG'.1 hyG'.2 hlt_a (b := b') (by linarith)
    have hwI : w.val.2 ∈ I := hball (by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [le_max_right (jumpU 0 y) (t₀ - ε / 2)])
    have hfw : f ⟨w, hwE⟩ = b := hrect ⟨w, hwE⟩ ⟨hwy.symm ▸ hyV, hwI⟩
    exact (strip_constant_on_generic_fibers hE f hf hyG' z ⟨w, hwE⟩ hzy hwy).trans hfw
  -- Now prove (1), (2), and (3)!
  refine ⟨?_, ?_, ?_⟩
  · -- (1): every nonempty color class contains some surviving `ePt n`.
    intro b ⟨z, hfz⟩
    have hopen_f : IsOpen (f ⁻¹' {b}) := (isOpen_discrete _).preimage hf
    obtain ⟨U₁, hU₁o, hU₁eq⟩ := isOpen_induced_iff.mp hopen_f
    obtain ⟨U₂, hU₂o, hU₂eq⟩ := isOpen_induced_iff.mp hU₁o
    have hzU₂ : z.val.val ∈ U₂ := by
      have h1 : z.val ∈ U₁ := (Set.ext_iff.mp hU₁eq z).mpr hfz
      exact (Set.ext_iff.mp hU₂eq z.val).mpr h1
    by_cases hzB : z.val.val.1 ∈ BSet 0
    · have hzP : z.val ∈ PStar := by rw [← projZ_preimage_B0]; exact hzB
      obtain ⟨n, hn⟩ := hzP
      refine ⟨n, hn ▸ z.property, ?_⟩
      have hEq : (⟨ePt n, hn ▸ z.property⟩ : ↥(Eᶜ : Set ZSpace)) = z := Subtype.ext hn
      rw [hEq]; exact hfz
    · -- `z` lies in `OmegaSet`!
      have hzOm : z.val.val ∈ OmegaSet := by
        rcases z.val.property with ⟨n, hn⟩ | ⟨hOm, _⟩
        · exact False.elim (hzB ⟨n, congrArg Prod.fst hn⟩)
        · exact hOm
      obtain ⟨V, I, hVo, hIo, hzV, hzI, hVI⟩ :=
        isOpen_prod_iff.mp (hU₂o.inter isOpen_omegaSet) z.val.val.1 z.val.val.2 ⟨hzU₂, hzOm⟩
      have hrect : ∀ w : ↥(Eᶜ : Set ZSpace), w.val.val ∈ V ×ˢ I → f w = b := fun w hw ↦ by
        have h1 : w.val ∈ U₁ := (Set.ext_iff.mp hU₂eq w.val).mp (hVI hw).1
        exact (Set.ext_iff.mp hU₁eq w).mp h1
      have hgen := hgen_of_rect hVo hIo ⟨_, hzI⟩ (fun p hp ↦ (hVI hp).2) hrect
      -- Pick `n` with `bPt 0 n ∈ V` and `ePt n ∉ E` (since `V ∩ BSet 0` is infinite).
      have hV_inf : (V ∩ BSet 0).Infinite := by
        intro hfin
        have hV_uncount : ¬V.Countable := by
          obtain ⟨w, -, hwV⟩ := exists_cylinder_subset_of_isOpen hVo hzV
          exact fun hc ↦ uncountable_cylinder w (hc.mono hwV)
        have hne_diff : (V \ (V ∩ BSet 0)).Nonempty := by
          by_contra hemp
          rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
          exact hV_uncount (hfin.countable.mono hemp)
        obtain ⟨y, ⟨hyV, hynot⟩, hyB⟩ := (dense_iff_inter_open.mp (dense_BSet 0)) _
          (hVo.sdiff hfin.isClosed) hne_diff
        exact hynot ⟨hyV, hyB⟩
      obtain ⟨_, ⟨hnV, ⟨n, rfl⟩⟩, hnE'⟩ := (hV_inf.sdiff (hE.image projZ)).nonempty
      have hnE : ePt n ∉ E := fun hmem ↦ hnE' ⟨ePt n, hmem, rfl⟩
      exact ⟨n, hnE, hmark_of_generic hVo hgen n hnV hnE⟩
  · -- (2): at each `x ∉ BSet 0`, `f(e_n)` is constant on a neighborhood of `x`.
    intro x hxB
    -- Pick a surviving point `z` over `x` (there are uncountably many heights in `Z` over `x`,
    -- and `E` is finite!).
    have hex_z : ∃ z : ↥(Eᶜ : Set ZSpace), z.val.val.1 = x := by
      classical
      have hlo_ex : ∃ lo : ℝ, jumpU 0 x ≤ lo ∧
          ∀ j : ℕ, x ∈ BSet (j + 1) → jumpU (j + 1) x < lo := by
        by_cases hex : ∃ j : ℕ, x ∈ BSet (j + 1)
        · obtain ⟨j₀, hj₀⟩ := hex
          refine ⟨max (jumpU 0 x) (jumpU (j₀ + 1) x + 1), le_max_left _ _, fun j hj ↦ ?_⟩
          have hjj : j = j₀ := by
            by_contra hne
            exact Set.disjoint_left.mp (BSet_disjoint (Nat.succ_ne_succ_iff.mpr hne)) hj hj₀
          subst hjj; exact lt_of_lt_of_le (by linarith) (le_max_right _ _)
        · push Not at hex; exact ⟨jumpU 0 x, le_rfl, fun j hj ↦ absurd hj (hex j)⟩
      obtain ⟨lo, hlo0, hlo_j⟩ := hlo_ex
      let bad : Set ℝ := (⋃ j : ℕ, if x ∈ BSet (j + 1) then ∅ else {jumpL (j + 1) x}) ∪
        ((fun z : ZSpace ↦ z.val.2) '' E)
      have hcnt : bad.Countable :=
        (Set.countable_iUnion fun j ↦ by
          split_ifs
          · exact Set.countable_empty
          · exact Set.countable_singleton _).union
          (hE.image _).countable
      have hne : (Set.Ioo lo (lo + 1) \ bad).Nonempty := by
        by_contra hemp
        rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
        exact not_countable_Ioo (by linarith) (hcnt.mono hemp)
      obtain ⟨t, ⟨ht1, _⟩, htnot⟩ := hne
      have hz : (x, t) ∈ ZSet := by
        refine Or.inr ⟨lt_of_le_of_lt hlo0 ht1, ?_⟩
        rintro (⟨hx0, _⟩ | hH)
        · exact hxB hx0
        · obtain ⟨_, ⟨j, rfl⟩, ⟨hHj, _⟩⟩ := hH
          by_cases hxj : x ∈ BSet (j + 1)
          · linarith [hlo_j j hxj, hHj.2]
          · have hlu := jumpL_eq_jumpU_of_not_mem (j + 1) hxj
            exact htnot (Or.inl (Set.mem_iUnion.mpr ⟨j, by simp [hxj]; linarith [hHj.1, hHj.2]⟩))
      refine ⟨⟨⟨(x, t), hz⟩, fun hmem ↦ htnot (Or.inr ⟨⟨(x, t), hz⟩, hmem, rfl⟩)⟩, rfl⟩
    obtain ⟨z, hzx⟩ := hex_z
    set b := f z
    have hopen_f : IsOpen (f ⁻¹' {b}) := (isOpen_discrete _).preimage hf
    obtain ⟨U₁, hU₁o, hU₁eq⟩ := isOpen_induced_iff.mp hopen_f
    obtain ⟨U₂, hU₂o, hU₂eq⟩ := isOpen_induced_iff.mp hU₁o
    have hzU₂ : z.val.val ∈ U₂ := by
      have h1 : z.val ∈ U₁ := (Set.ext_iff.mp hU₁eq z).mpr rfl
      exact (Set.ext_iff.mp hU₂eq z.val).mpr h1
    have hzOm : z.val.val ∈ OmegaSet := by
      rcases z.val.property with ⟨n, hn⟩ | ⟨hOm, _⟩
      · exact False.elim (hxB ⟨n, (congrArg Prod.fst hn).trans hzx⟩)
      · exact hOm
    obtain ⟨V, I, hVo, hIo, hzV, hzI, hVI⟩ :=
      isOpen_prod_iff.mp (hU₂o.inter isOpen_omegaSet) z.val.val.1 z.val.val.2 ⟨hzU₂, hzOm⟩
    have hrect : ∀ w : ↥(Eᶜ : Set ZSpace), w.val.val ∈ V ×ˢ I → f w = b := fun w hw ↦ by
      have h1 : w.val ∈ U₁ := (Set.ext_iff.mp hU₂eq w.val).mp (hVI hw).1
      exact (Set.ext_iff.mp hU₁eq w).mp h1
    have hgen := hgen_of_rect hVo hIo ⟨_, hzI⟩ (fun p hp ↦ (hVI hp).2) hrect
    exact ⟨V, hVo, hzx ▸ hzV, b, hmark_of_generic hVo hgen⟩
  · -- (3): if `ePt n ∉ E`, then `f(ePt m) = f(ePt n)` for surviving `bPt 0 m <ₗ bPt 0 n`
    -- sufficiently close to `bPt 0 n`.
    intro n hnE
    set b := f ⟨ePt n, hnE⟩
    have hopen_f : IsOpen (f ⁻¹' {b}) := (isOpen_discrete _).preimage hf
    obtain ⟨U₁, hU₁o, hU₁eq⟩ := isOpen_induced_iff.mp hopen_f
    obtain ⟨U₂, hU₂o, hU₂eq⟩ := isOpen_induced_iff.mp hU₁o
    have heU₂ : (bPt 0 n, jumpMid 0 n) ∈ U₂ := by
      have h1 : ePt n ∈ U₁ := (Set.ext_iff.mp hU₁eq ⟨ePt n, hnE⟩).mpr rfl
      exact (Set.ext_iff.mp hU₂eq (ePt n)).mpr h1
    have hopen_box : IsOpen (U₂ ∩ ((univ : Set Cantor) ×ˢ
        Set.Ioo (jumpL 0 (bPt 0 n)) (jumpU 0 (bPt 0 n)))) :=
      hU₂o.inter (isOpen_univ.prod isOpen_Ioo)
    obtain ⟨V, I, hVo, hIo, hbV, hmidI, hVI⟩ :=
      isOpen_prod_iff.mp hopen_box (bPt 0 n) (jumpMid 0 n)
        ⟨heU₂, mem_univ _, jumpL_lt_jumpMid 0 n, jumpMid_lt_jumpU 0 n⟩
    let Vleft : Set Cantor := V ∩ {y : Cantor | cantorLt y (bPt 0 n)}
    have hVleft_open : IsOpen Vleft := hVo.inter (isOpen_cantorLt_right (bPt 0 n))
    have hVleft_Om : Vleft ×ˢ I ⊆ OmegaSet := by
      rintro ⟨y, t⟩ ⟨⟨hyV, hylt⟩, htI⟩
      have ht_gt : jumpL 0 (bPt 0 n) < t := (hVI ⟨hyV, htI⟩).2.2.1
      exact (jumpU_le_jumpL_of_lt 0 hylt).trans_lt ht_gt
    have hrect : ∀ w : ↥(Eᶜ : Set ZSpace), w.val.val ∈ Vleft ×ˢ I → f w = b := fun w hw ↦ by
      have h1 : w.val ∈ U₁ := (Set.ext_iff.mp hU₂eq w.val).mp (hVI ⟨hw.1.1, hw.2⟩).1
      exact (Set.ext_iff.mp hU₁eq w).mp h1
    have hgen := hgen_of_rect hVleft_open hIo ⟨_, hmidI⟩ hVleft_Om hrect
    refine ⟨V, hVo, hbV, fun m hmV hmlt hmE ↦ ?_⟩
    exact hmark_of_generic hVleft_open hgen m ⟨hmV, hmlt⟩ hmE

end TopologyByExample.PolishBiconnectedVL

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PolishBiconnectedVL.TestFamily
section _Consolidated_002

/-!
# A separable family of tests (Lemma 6)

This module formalises Section 5 of Vinicius de Oliveira Rodrigues,
*A Polish biconnected space without a dispersion point under `V = L`*.

Given the analytic set `M₀ ⊆ K` of Proposition 4, we construct a zero-dimensional Polish parameter
space `TestIndex := (ℕ → ℕ) × ℕ` together with jointly continuous embeddings
`h_λ : Cantor → K` and continuous discrete label maps `ℓ_λ : ℕ → ℕ` such that:
1. Each `h_λ` is an embedding with `h_λ[Cantor] ⊆ M₀`, `h_λ ⁻¹' D = B_0`, and
   `h_λ (bPt 0 m) = markedPt (ℓ_λ m)` for all `m`.
2. For every finite `F ⊂ ℕ` and every coloring `c : ℕ → Bool` nonconstant on `Fᶜ`, infinitely many
   distinct parameters `λ ∈ TestIndex` satisfy `(∀ m, ℓ_λ m ∉ F)` and admit no continuous
   `f : ZSpace → Bool` with `∀ m, f (ePt m) = c (ℓ_λ m)`.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter MeasureTheory

namespace TopologyByExample.PolishBiconnectedVL

/-! ### Countable dense homogeneity of `Cantor` -/

/-- Local XOR bump homeomorphism on `Cantor` supported on `cylinder w`, swapping `x` and `y`. -/
private def cantorBump (w : List Bool) (x y : Cantor) (z : Cantor) : Cantor :=
  open Classical in
  if z ∈ cylinder w then fun i ↦ xor (z i) (xor (x i) (y i)) else z

private theorem cantorBump_mem_cylinder {w : List Bool} {x y z : Cantor}
    (hx : x ∈ cylinder w) (hy : y ∈ cylinder w) (hz : z ∈ cylinder w) :
    (fun i ↦ xor (z i) (xor (x i) (y i))) ∈ cylinder w := by
  intro ⟨i, hi⟩
  have h1 : x i = w[i]'hi := hx ⟨i, hi⟩
  have h2 : y i = w[i]'hi := hy ⟨i, hi⟩
  have h3 : z i = w[i]'hi := hz ⟨i, hi⟩
  change xor (z i) (xor (x i) (y i)) = w[i]'hi
  rw [h1, h2, h3]
  cases w[i]'hi <;> rfl

private theorem cantorBump_involutive {w : List Bool} {x y : Cantor}
    (hx : x ∈ cylinder w) (hy : y ∈ cylinder w) (z : Cantor) :
    cantorBump w x y (cantorBump w x y z) = z := by
  classical
  simp only [cantorBump]
  by_cases hz : z ∈ cylinder w
  · have hz' := cantorBump_mem_cylinder hx hy hz
    simp only [hz, hz', ↓reduceIte]
    funext i
    cases z i <;> cases x i <;> cases y i <;> rfl
  · simp only [hz, ↓reduceIte]

private theorem continuous_cantorBump (w : List Bool) (x y : Cantor) :
    Continuous (cantorBump w x y) := by
  classical
  have hcl : IsClopen (cylinder w) := ⟨isClosed_cylinder w, isOpen_cylinder w⟩
  rw [continuous_pi_iff]
  intro i
  have hEq : (fun z ↦ cantorBump w x y z i) =
      fun z ↦ if z ∈ cylinder w then xor (z i) (xor (x i) (y i)) else z i := by
    ext z; simp only [cantorBump]; split_ifs <;> rfl
  rw [hEq]
  refine Continuous.if (fun z hz ↦ ?_)
    ((continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (xor (x i) (y i)))).comp
      (continuous_apply i))
    (continuous_apply i)
  change z ∈ frontier (cylinder w) at hz
  rw [hcl.frontier_eq] at hz
  exact False.elim hz

/-- `Cantor` is countable dense homogeneous via `PolishSpaces.cdh_of_local_bump_homeomorphs`. -/
theorem cantor_countableDenseHomogeneous : CountableDenseHomogeneousSpace Cantor := by
  refine PolishSpaces.cdh_of_local_bump_homeomorphs fun x U hUo hxU ↦ ?_
  obtain ⟨w, hxw, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  refine ⟨cylinder w, isOpen_cylinder w, hxw, hwU, fun y hyw ↦ ?_⟩
  let e : Cantor ≃ Cantor :=
    { toFun := cantorBump w x y
      invFun := cantorBump w x y
      left_inv := cantorBump_involutive hxw hyw
      right_inv := cantorBump_involutive hxw hyw }
  refine ⟨⟨e, continuous_cantorBump w x y, continuous_cantorBump w x y⟩, ?_, fun z hzU ↦ ?_⟩
  · classical
    change cantorBump w x y x = y
    simp only [cantorBump, hxw, ↓reduceIte]
    funext i
    cases x i <;> cases y i <;> rfl
  · classical
    have hzw : z ∉ cylinder w := fun h ↦ hzU (hwU h)
    change cantorBump w x y z = z
    simp only [cantorBump, hzw, ↓reduceIte]

/-- Any two countable dense subsets of `Cantor` are carried to each other by a homeomorphism. -/
theorem exists_homeo_matching_countable_dense {A B : Set Cantor}
    (hAc : A.Countable) (hAd : Dense A) (hBc : B.Countable) (hBd : Dense B) :
    ∃ φ : Cantor ≃ₜ Cantor, φ '' A = B :=
  cantor_countableDenseHomogeneous.out A B hAc hAd hBc hBd

/-! ### Finitary coding of continuous maps `Cantor → Cantor` -/

/-- Evaluate a finitary code `α : ℕ → ℕ` on `x : Cantor`: output bit `k` reads the first `m` bits
of `x` via `res m x` and looks up that entry in the truth table `t`, where `(m, t) = unpair (α k)`.
-/
def evalCantor (α : ℕ → ℕ) (x : Cantor) : Cantor :=
  fun k ↦ Nat.testBit (Nat.unpair (α k)).2 (res (Nat.unpair (α k)).1 x)

theorem continuous_evalCantor :
    Continuous (fun p : (ℕ → ℕ) × Cantor ↦ evalCantor p.1 p.2) := by
  rw [continuous_pi_iff]
  intro k
  rw [continuous_iff_continuousAt]
  rintro ⟨α₀, x₀⟩
  rw [ContinuousAt, nhds_discrete (α := Bool), Filter.tendsto_pure]
  let m := (Nat.unpair (α₀ k)).1
  let U : Set ((ℕ → ℕ) × Cantor) :=
    ((fun p : (ℕ → ℕ) × Cantor ↦ p.1 k) ⁻¹' {α₀ k}) ∩
    ((fun p : (ℕ → ℕ) × Cantor ↦ res m p.2) ⁻¹' {res m x₀})
  have hUo : IsOpen U :=
    ((isOpen_discrete ({α₀ k} : Set ℕ)).preimage
      ((continuous_apply k).comp continuous_fst)).inter
      ((isOpen_discrete ({res m x₀} : Set ℕ)).preimage
        ((continuous_res m).comp continuous_snd))
  refine Filter.mem_of_superset (hUo.mem_nhds ⟨rfl, rfl⟩) fun p hp ↦ ?_
  have h1 : p.1 k = α₀ k := hp.1
  have h2 : res m p.2 = res m x₀ := hp.2
  change evalCantor p.1 p.2 k = evalCantor α₀ x₀ k
  simp only [evalCantor, h1]
  exact congrArg _ h2

/-- The `n`-th eventually-false binary sequence `i ↦ Nat.testBit n i`. -/
def padNat (n : ℕ) : Cantor :=
  fun i ↦ Nat.testBit n i

private theorem res_padNat (m : ℕ) : ∀ r < 2 ^ m, res m (padNat r) = r := by
  induction m with
  | zero =>
    intro r hr
    simp only [pow_zero] at hr
    have : r = 0 := by omega
    subst this
    exact res_zero _
  | succ m ih =>
    intro r hr
    rw [res_succ]
    have hmod : r % 2 ^ m < 2 ^ m := Nat.mod_lt r (by positivity)
    have hagree : res m (padNat r) = res m (padNat (r % 2 ^ m)) := by
      simp only [res]
      refine Finset.sum_congr rfl fun k hk ↦ ?_
      have hkm : k < m := Finset.mem_range.mp hk
      have hbit : Nat.testBit r k = Nat.testBit (r % 2 ^ m) k := by
        simp [Nat.testBit_mod_two_pow, hkm]
      simp only [padNat, hbit]
      rfl
    rw [hagree, ih (r % 2 ^ m) hmod]
    have hdiv : r / 2 ^ m < 2 := by
      rw [Nat.div_lt_iff_lt_mul (by positivity)]
      simpa [pow_succ, mul_comm] using hr
    have hcases : r / 2 ^ m = 0 ∨ r / 2 ^ m = 1 := by
      match h : r / 2 ^ m, hdiv with
      | 0, _ => exact Or.inl rfl
      | 1, _ => exact Or.inr rfl
      | k + 2, hlt => exact absurd hlt (by omega)
    have htest : padNat r m = decide (r / 2 ^ m = 1) := by
      simp only [padNat, Nat.testBit, Nat.shiftRight_eq_div_pow]
      rcases hcases with h | h <;> simp [h]
    rw [htest]
    have hdm : 2 ^ m * (r / 2 ^ m) + r % 2 ^ m = r := Nat.div_add_mod r (2 ^ m)
    rcases hcases with h0 | h1
    · simp only [h0, zero_ne_one, decide_false, Bool.false_eq_true, ↓reduceIte, add_zero]
      rw [h0, mul_zero, zero_add] at hdm
      exact hdm
    · simp only [h1, decide_true, ↓reduceIte]
      rw [h1, mul_one] at hdm
      omega

private theorem agree_of_res_eq {m : ℕ} {x y : Cantor} (h : res m x = res m y) :
    ∀ i < m, x i = y i := by
  induction m with
  | zero => intro i hi; omega
  | succ m ih =>
    rw [res_succ, res_succ] at h
    have hx := res_lt m x
    have hy := res_lt m y
    have hxm : x m = y m := by
      set B := 2 ^ m
      cases h1 : x m <;> cases h2 : y m <;> simp [h1, h2] at h <;> first | rfl | omega
    rw [hxm] at h
    have hprev : res m x = res m y := by omega
    intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
    · exact ih hprev i hlt
    · exact hxm

private def encodeBits : ℕ → (ℕ → Bool) → ℕ
  | 0, _ => 0
  | n + 1, f => encodeBits n f + if f n then 2 ^ n else 0

private theorem encodeBits_lt (N : ℕ) (f : ℕ → Bool) : encodeBits N f < 2 ^ N := by
  induction N with
  | zero => simp [encodeBits]
  | succ n ih =>
    simp only [encodeBits, pow_succ]
    cases f n <;> simp <;> omega

private theorem testBit_encodeBits (N : ℕ) (f : ℕ → Bool) :
    ∀ r < N, Nat.testBit (encodeBits N f) r = f r := by
  induction N with
  | zero => intro r hr; omega
  | succ n ih =>
    intro r hr
    simp only [encodeBits]
    have hlt := encodeBits_lt n f
    rcases Nat.lt_succ_iff_lt_or_eq.mp hr with hlt_r | rfl
    · rw [← ih r hlt_r]
      cases f n
      · simp
      · simp only [↓reduceIte, Nat.testBit, Nat.shiftRight_eq_div_pow]
        have hpow : 2 ^ n = 2 ^ r * 2 ^ (n - r) := by
          rw [← pow_add]; congr 1; omega
        have hpos : 0 < 2 ^ r := by positivity
        have hdiv : (encodeBits n f + 2 ^ n) / 2 ^ r = encodeBits n f / 2 ^ r + 2 ^ (n - r) := by
          rw [hpow, Nat.add_mul_div_left _ _ hpos]
        have heven : 2 ∣ 2 ^ (n - r) := dvd_pow_self 2 (by omega)
        obtain ⟨q, hq⟩ := heven
        rw [hdiv, hq]
        simp
    · simp only [Nat.testBit, Nat.shiftRight_eq_div_pow]
      cases f r
      · simp only [Bool.false_eq_true, ↓reduceIte, add_zero]
        rw [Nat.div_eq_of_lt hlt]
        rfl
      · simp only [↓reduceIte]
        have hdiv : (encodeBits r f + 2 ^ r) / 2 ^ r = 1 := by
          rw [Nat.add_div_right _ (by positivity), Nat.div_eq_of_lt hlt]
        rw [hdiv]
        rfl

theorem exists_code_of_continuous {φ : Cantor → Cantor} (hφ : Continuous φ) :
    ∃ α : ℕ → ℕ, ∀ x, evalCantor α x = φ x := by
  have hex_k : ∀ k : ℕ, ∃ a : ℕ,
      ∀ x : Cantor, Nat.testBit (Nat.unpair a).2 (res (Nat.unpair a).1 x) = φ x k := by
    intro k
    have hcont_k : Continuous fun x : Cantor ↦ φ x k := (continuous_apply k).comp hφ
    -- Cover compact `Cantor` by cylinders on which `x ↦ φ x k` is constant.
    have hcov : ∀ x : Cantor, ∃ w : List Bool,
        x ∈ cylinder w ∧ ∀ y ∈ cylinder w, φ y k = φ x k := fun x ↦ by
      have ho : IsOpen ((fun y ↦ φ y k) ⁻¹' {φ x k}) := (isOpen_discrete _).preimage hcont_k
      obtain ⟨w, hxw, hw⟩ := exists_cylinder_subset_of_isOpen ho rfl
      exact ⟨w, hxw, fun y hy ↦ hw hy⟩
    choose W hWx hWconst using hcov
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : Cantor ↦ cylinder (W x))
      (fun x ↦ isOpen_cylinder (W x)) (fun x _ ↦ Set.mem_iUnion.mpr ⟨x, hWx x⟩)
    let m : ℕ := s.sup fun x ↦ (W x).length
    have hdep : ∀ x y : Cantor, res m x = res m y → φ x k = φ y k := fun x y hres ↦ by
      have hxy := agree_of_res_eq hres
      obtain ⟨z, hz, hxz⟩ := Set.mem_iUnion₂.mp (hs (mem_univ x))
      have hyz : y ∈ cylinder (W z) := fun ⟨i, hi⟩ ↦ by
        have him : i < m := lt_of_lt_of_le hi (Finset.le_sup (f := fun x ↦ (W x).length) hz)
        rw [← hxy i him]
        exact hxz ⟨i, hi⟩
      exact (hWconst z x hxz).trans (hWconst z y hyz).symm
    let tbl : ℕ := encodeBits (2 ^ m) fun r ↦ φ (padNat r) k
    refine ⟨Nat.pair m tbl, fun x ↦ ?_⟩
    simp only [Nat.unpair_pair]
    rw [testBit_encodeBits (2 ^ m) (fun r ↦ φ (padNat r) k) (res m x) (res_lt m x)]
    exact hdep (padNat (res m x)) x (res_padNat m (res m x) (res_lt m x))
  choose α hα using hex_k
  exact ⟨α, fun x ↦ funext fun k ↦ hα k x⟩

theorem dense_range_padNat : Dense (range padNat) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨w, -, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  let y := prependWord w (fun _ ↦ false)
  let r := res w.length y
  have hr : r < 2 ^ w.length := res_lt w.length y
  have hmem : padNat r ∈ cylinder w := fun ⟨i, hi⟩ ↦ by
    have hagree := agree_of_res_eq (res_padNat w.length r hr) i hi
    rw [hagree]
    exact prependWord_mem_cylinder w (fun _ ↦ false) ⟨i, hi⟩
  exact ⟨padNat r, hwU hmem, mem_range_self r⟩

/-! ### Metric on `K` and clopen partition `U_n(z)` of `Cantor \ {z}` -/

/-- Distance on `K` induced by a fixed compatible complete metric on `K`. -/
def distK (a b : K) : ℝ :=
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  dist a b

theorem continuous_distK : Continuous (fun p : K × K ↦ distK p.1 p.2) := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact continuous_dist

theorem distK_self (a : K) : distK a a = 0 := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_self a

theorem distK_nonneg (a b : K) : 0 ≤ distK a b := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_nonneg

theorem distK_comm (a b : K) : distK a b = distK b a := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_comm a b

theorem distK_triangle (a b c : K) : distK a c ≤ distK a b + distK b c := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_triangle a b c

theorem distK_eq_zero {a b : K} : distK a b = 0 ↔ a = b := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_eq_zero

theorem distK_pos {a b : K} : 0 < distK a b ↔ a ≠ b := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_pos

/-- The `n`-th clopen cylinder `U_n(z) = {x | x|_n = z|_n ∧ x n ≠ z n}` as a finite word. -/
def uWord (z : Cantor) (n : ℕ) : List Bool :=
  (List.ofFn fun i : Fin n ↦ z i.val) ++ [!(z n)]

theorem length_uWord (z : Cantor) (n : ℕ) : (uWord z n).length = n + 1 := by
  simp [uWord]

theorem mem_cylinder_uWord_iff {z x : Cantor} {n : ℕ} :
    x ∈ cylinder (uWord z n) ↔ (∀ i < n, x i = z i) ∧ x n ≠ z n := by
  constructor
  · intro hx
    refine ⟨fun i hi ↦ ?_, ?_⟩
    · have hi' : i < (uWord z n).length := by rw [length_uWord]; omega
      have h1 : x i = (uWord z n)[i]'hi' := hx ⟨i, hi'⟩
      have h2 : (uWord z n)[i]'hi' = z i := by
        simp only [uWord]
        rw [List.getElem_append_left (by simp only [List.length_ofFn]; exact hi), List.getElem_ofFn]
      exact h1.trans h2
    · have hn' : n < (uWord z n).length := by rw [length_uWord]; omega
      have h1 : x n = (uWord z n)[n]'hn' := hx ⟨n, hn'⟩
      have h2 : (uWord z n)[n]'hn' = !(z n) := by
        simp only [uWord]
        rw [List.getElem_append_right (by simp only [List.length_ofFn, le_refl])]
        simp only [List.length_ofFn, Nat.sub_self, List.getElem_cons_zero]
      rw [h1, h2]
      cases z n <;> decide
  · rintro ⟨hagree, hne⟩ ⟨i, hi⟩
    have hi' : i < n + 1 := by rw [length_uWord] at hi; exact hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi' with hlt | rfl
    · change x i = (uWord z n)[i]'hi
      have h2 : (uWord z n)[i]'hi = z i := by
        simp only [uWord]
        rw [List.getElem_append_left (by simp only [List.length_ofFn]; exact hlt),
          List.getElem_ofFn]
      rw [h2]; exact hagree i hlt
    · change x i = (uWord z i)[i]'hi
      have h2 : (uWord z i)[i]'hi = !(z i) := by
        simp only [uWord]
        rw [List.getElem_append_right (by simp only [List.length_ofFn, le_refl])]
        simp only [List.length_ofFn, Nat.sub_self, List.getElem_cons_zero]
      rw [h2]
      cases hx : x i <;> cases hz : z i <;> simp_all

/-- Tail of `x : Cantor` after index `n`: `i ↦ x (n + 1 + i)`. -/
def tailFrom (n : ℕ) (x : Cantor) : Cantor :=
  fun i ↦ x (n + 1 + i)

theorem prependWord_uWord_tailFrom {z x : Cantor} {n : ℕ} (hx : x ∈ cylinder (uWord z n)) :
    prependWord (uWord z n) (tailFrom n x) = x := by
  funext i
  simp only [prependWord, tailFrom]
  by_cases hi : i < (uWord z n).length
  · simp only [hi, ↓reduceDIte]
    exact (hx ⟨i, hi⟩).symm
  · simp only [hi, ↓reduceDIte]
    rw [length_uWord]
    congr 1
    rw [length_uWord] at hi
    omega

theorem continuous_tailFrom (n : ℕ) : Continuous (tailFrom n) :=
  continuous_pi fun i ↦ continuous_apply (n + 1 + i)

/-! ### The Polish parameter space `TestParam` and the analytic set `GoodTestParam` -/

/-- Parameter space for piecewise Cantor embeddings `h : Cantor → K` with discrete labels `ℓ`.
Components: `(z, k, qIdx, vIdx, α, β, ℓ)`. -/
abbrev TestParam :=
  Cantor × K × (ℕ → ℕ) × (ℕ → ℕ) × (ℕ → ℕ → ℕ) × (ℕ → ℕ → ℕ) × (ℕ → ℕ)

/-- Projection to `z : Cantor`. -/
def pZ (p : TestParam) : Cantor := p.1

/-- Projection to `k : K`. -/
def pK (p : TestParam) : K := p.2.1

/-- Projection to the `n`-th dyadic height `q_n ∈ DyadicPt`. -/
def pQ (p : TestParam) (n : ℕ) : DyadicPt := (enumTask (p.2.2.1 n)).1

/-- Projection to the `n`-th dyadic height as a point in `(0, 1)`. -/
def pQReal (p : TestParam) (n : ℕ) : Set.Ioo (0 : ℝ) 1 :=
  ⟨(pQ p n).val, (pQ p n).property.1, (pQ p n).property.2.1⟩

/-- Projection to the `n`-th target cylinder word `V_n : List Bool`. -/
def pV (p : TestParam) (n : ℕ) : List Bool := enumWord (p.2.2.2.1 n)

/-- Projection to the `n`-th forward homeomorphism code `α_n : ℕ → ℕ`. -/
def pAlpha (p : TestParam) (n : ℕ) : ℕ → ℕ := p.2.2.2.2.1 n

/-- Projection to the `n`-th inverse homeomorphism code `β_n : ℕ → ℕ`. -/
def pBeta (p : TestParam) (n : ℕ) : ℕ → ℕ := p.2.2.2.2.2.1 n

/-- Projection to the discrete label sequence `ℓ : ℕ → ℕ`. -/
def pEll (p : TestParam) : ℕ → ℕ := p.2.2.2.2.2.2

/-- `TestParam` is a Polish space. -/
local instance instPolishSpaceTestParam : PolishSpace TestParam := ⟨⟩

/-- Borel measurable space on `TestParam`. -/
local instance instMeasurableSpaceTestParam : MeasurableSpace TestParam := borel TestParam

/-- `TestParam` carries its Borel measurable structure. -/
local instance instBorelSpaceTestParam : BorelSpace TestParam := ⟨rfl⟩

/-- The `n`-th horizontal piece map `Cantor → K` for parameter `p`. -/
def pieceChart (p : TestParam) (n : ℕ) (x : Cantor) : K :=
  openChart (prependWord (pV p n) (evalCantor (pAlpha p n) x), pQReal p n)

private theorem continuous_pZ : Continuous pZ := continuous_fst
private theorem continuous_pK : Continuous pK := continuous_fst.comp continuous_snd
private theorem continuous_pQidx (n : ℕ) : Continuous (fun p : TestParam ↦ p.2.2.1 n) :=
  (continuous_apply n).comp (continuous_fst.comp (continuous_snd.comp continuous_snd))
private theorem continuous_pVidx (n : ℕ) : Continuous (fun p : TestParam ↦ p.2.2.2.1 n) :=
  (continuous_apply n).comp (continuous_fst.comp (continuous_snd.comp
    (continuous_snd.comp continuous_snd)))
private theorem continuous_pAlpha (n : ℕ) : Continuous (fun p : TestParam ↦ pAlpha p n) :=
  (continuous_apply n).comp (continuous_fst.comp (continuous_snd.comp
    (continuous_snd.comp (continuous_snd.comp continuous_snd))))
private theorem continuous_pBeta (n : ℕ) : Continuous (fun p : TestParam ↦ pBeta p n) :=
  (continuous_apply n).comp (continuous_fst.comp (continuous_snd.comp
    (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_snd)))))
private theorem continuous_pEll_m (m : ℕ) : Continuous (fun p : TestParam ↦ pEll p m) :=
  (continuous_apply m).comp (continuous_snd.comp (continuous_snd.comp
    (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_snd)))))

private theorem continuous_pieceChart (n : ℕ) :
    Continuous (fun q : TestParam × Cantor ↦ pieceChart q.1 n q.2) := by
  have hV : Continuous (fun q : TestParam × Cantor ↦ q.1.2.2.2.1 n) :=
    (continuous_pVidx n).comp continuous_fst
  have hQ : Continuous (fun q : TestParam × Cantor ↦ q.1.2.2.1 n) :=
    (continuous_pQidx n).comp continuous_fst
  have hA : Continuous (fun q : TestParam × Cantor ↦ evalCantor (pAlpha q.1 n) q.2) :=
    continuous_evalCantor.comp (((continuous_pAlpha n).comp continuous_fst).prodMk continuous_snd)
  have hprep : Continuous (fun q : TestParam × Cantor ↦
      prependWord (pV q.1 n) (evalCantor (pAlpha q.1 n) q.2)) := by
    rw [continuous_pi_iff]
    intro i
    rw [continuous_iff_continuousAt]
    intro q₀
    rw [ContinuousAt, nhds_discrete (α := Bool), Filter.tendsto_pure]
    let w := pV q₀.1 n
    have hVopen : IsOpen ((fun q : TestParam × Cantor ↦ q.1.2.2.2.1 n) ⁻¹' {q₀.1.2.2.2.1 n}) :=
      (isOpen_discrete _).preimage hV
    by_cases hi : i < w.length
    · refine Filter.mem_of_superset (hVopen.mem_nhds rfl) fun q hq ↦ ?_
      have hq' : q.1.2.2.2.1 n = q₀.1.2.2.2.1 n := hq
      have hw : pV q.1 n = w := by simp only [pV, w, hq']
      change prependWord (pV q.1 n) (evalCantor (pAlpha q.1 n) q.2) i =
        prependWord (pV q₀.1 n) (evalCantor (pAlpha q₀.1 n) q₀.2) i
      simp only [prependWord, hw, show pV q₀.1 n = w from rfl, hi, ↓reduceDIte]
    · have hAopen : IsOpen ((fun q : TestParam × Cantor ↦
          evalCantor (pAlpha q.1 n) q.2 (i - w.length)) ⁻¹'
          {evalCantor (pAlpha q₀.1 n) q₀.2 (i - w.length)}) :=
        (isOpen_discrete _).preimage ((continuous_apply (i - w.length)).comp hA)
      refine Filter.mem_of_superset ((hVopen.inter hAopen).mem_nhds ⟨rfl, rfl⟩) fun q hq ↦ ?_
      have hq1 : q.1.2.2.2.1 n = q₀.1.2.2.2.1 n := hq.1
      have hq2 : evalCantor (pAlpha q.1 n) q.2 (i - w.length) =
          evalCantor (pAlpha q₀.1 n) q₀.2 (i - w.length) := hq.2
      have hw : pV q.1 n = w := by simp only [pV, w, hq1]
      change prependWord (pV q.1 n) (evalCantor (pAlpha q.1 n) q.2) i =
        prependWord (pV q₀.1 n) (evalCantor (pAlpha q₀.1 n) q₀.2) i
      simp only [prependWord, hw, show pV q₀.1 n = w from rfl, hi, ↓reduceDIte, hq2]
  have hQreal : Continuous (fun q : TestParam × Cantor ↦ pQReal q.1 n) :=
    (continuous_of_discreteTopology (f := fun a : ℕ ↦
      (⟨(enumTask a).1.val, (enumTask a).1.property.1, (enumTask a).1.property.2.1⟩ :
        Set.Ioo (0 : ℝ) 1))).comp hQ
  exact isOpenEmbedding_openChart.continuous.comp (hprep.prodMk hQreal)

/-- Evaluate the piecewise map `h_p : Cantor → K` associated to `p : TestParam`. -/
def evalTestMap (p : TestParam) (x : Cantor) : K :=
  open Classical in
  if h : x = pZ p then pK p
  else
    let hex : ∃ n : ℕ, x n ≠ pZ p n := by
      by_contra hall; push Not at hall; exact h (funext hall)
    let n := Nat.find hex
    pieceChart p n (tailFrom n x)

theorem evalTestMap_self (p : TestParam) : evalTestMap p (pZ p) = pK p := by
  classical
  simp [evalTestMap]

theorem evalTestMap_of_mem_uWord (p : TestParam) {x : Cantor} {n : ℕ}
    (hx : x ∈ cylinder (uWord (pZ p) n)) :
    evalTestMap p x = pieceChart p n (tailFrom n x) := by
  classical
  have ⟨hagree, hne⟩ := mem_cylinder_uWord_iff.mp hx
  have hxne : x ≠ pZ p := fun hEq ↦ hne (congrArg (fun f : Cantor ↦ f n) hEq)
  simp only [evalTestMap, hxne, ↓reduceDIte]
  have hex : ∃ m : ℕ, x m ≠ pZ p m := ⟨n, hne⟩
  have hfind : Nat.find hex = n := by
    apply le_antisymm
    · exact Nat.find_min' hex hne
    · by_contra hlt
      exact Nat.find_spec hex (hagree (Nat.find hex) (not_le.mp hlt))
  simp only [hfind]

/-- The parameter condition defining valid tests in `TestParam` for an analytic set `M₀ ⊆ K`. -/
def GoodTestParam (M₀ : Set K) : Set TestParam :=
  {p |
    -- (1) `k ∈ M₀`
    pK p ∈ M₀ ∧
    -- (2) `z ∈ B_0 ↔ k ∈ D`
    (pZ p ∈ BSet 0 ↔ pK p ∈ D) ∧
    -- (3) `α_n` and `β_n` are mutual inverses on `Cantor` (tested on `range padNat`)
    (∀ n m : ℕ,
      evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
      evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m) ∧
    -- (4) Uniform convergence of the `n`-th horizontal piece to `k` at rate `1 / (n + 1)`
    (∀ n m : ℕ,
      distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
        1 / ((n : ℝ) + 1)) ∧
    -- (5) Each horizontal piece is bounded away from `k`
    (∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
      1 / ((r : ℝ) + 1) ≤
        distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)) ∧
    -- (6) Distinct horizontal pieces are pairwise disjoint
    (∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
      pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))) ∧
    -- (7) `h_p (bPt 0 m) = markedPt (ℓ m)` for all `m`
    (∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)) ∧
    -- (8) Every marked point in the `n`-th piece is hit by some `bPt 0 m ∈ U_n(z)`
    (∀ n r : ℕ, markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
      ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r)}

private theorem analyticSet_inter_test {s t : Set TestParam}
    (hs : AnalyticSet s) (ht : AnalyticSet t) : AnalyticSet (s ∩ t) := by
  have hEq : s ∩ t = ⋂ b : Bool, if b then s else t := by
    ext x; simp [Bool.forall_bool, and_comm]
  rw [hEq]
  exact AnalyticSet.iInter fun b ↦ by cases b <;> assumption

private theorem isOpen_bPt_mem_uWord (m n : ℕ) :
    IsOpen {p : TestParam | bPt 0 m ∈ cylinder (uWord (pZ p) n)} := by
  have hEq : {p : TestParam | bPt 0 m ∈ cylinder (uWord (pZ p) n)} =
      (⋂ i : Fin n, {p : TestParam | pZ p i.val = bPt 0 m i.val}) ∩
        {p : TestParam | pZ p n ≠ bPt 0 m n} := by
    ext p
    simp only [mem_ofPred_eq, mem_cylinder_uWord_iff, mem_inter_iff, mem_iInter]
    exact ⟨fun ⟨h1, h2⟩ ↦ ⟨fun ⟨i, hi⟩ ↦ (h1 i hi).symm, h2.symm⟩,
      fun ⟨h1, h2⟩ ↦ ⟨fun i hi ↦ (h1 ⟨i, hi⟩).symm, h2.symm⟩⟩
  rw [hEq]
  refine (isOpen_iInter_of_finite fun i : Fin n ↦
    (isOpen_discrete ({bPt 0 m i.val} : Set Bool)).preimage
      ((continuous_apply i.val).comp continuous_pZ)).inter ?_
  exact (isOpen_discrete ({bPt 0 m n}ᶜ : Set Bool)).preimage
    ((continuous_apply n).comp continuous_pZ)

private theorem measurableSet_goodTest_cond2_6 :
    MeasurableSet {p : TestParam |
      (pZ p ∈ BSet 0 ↔ pK p ∈ D) ∧
      (∀ n m : ℕ,
        evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
        evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m) ∧
      (∀ n m : ℕ,
        distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
          1 / ((n : ℝ) + 1)) ∧
      (∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
        1 / ((r : ℝ) + 1) ≤
          distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)) ∧
      (∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
        pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂)))} := by
  have hraw : ∀ n m : ℕ, Continuous (fun p : TestParam ↦
      openChart (prependWord (pV p n) (padNat m), pQReal p n)) := fun n m ↦
    (continuous_of_discreteTopology (f := fun ab : ℕ × ℕ ↦
      let q : DyadicPt := (enumTask ab.2).1
      openChart (prependWord (enumWord ab.1) (padNat m),
        (⟨q.val, q.property.1, q.property.2.1⟩ : Set.Ioo (0 : ℝ) 1)))).comp
      ((continuous_pVidx n).prodMk (continuous_pQidx n))
  have h2 : MeasurableSet {p : TestParam | pZ p ∈ BSet 0 ↔ pK p ∈ D} := by
    have hB : MeasurableSet {p : TestParam | pZ p ∈ BSet 0} := by
      have hEq : {p : TestParam | pZ p ∈ BSet 0} = ⋃ m : ℕ, pZ ⁻¹' {bPt 0 m} := by
        ext p; simp [BSet, mem_range, eq_comm]
      rw [hEq]
      exact MeasurableSet.iUnion fun m ↦ (isClosed_singleton.preimage continuous_pZ).measurableSet
    have hD : MeasurableSet {p : TestParam | pK p ∈ D} := by
      have hEq : {p : TestParam | pK p ∈ D} = ⋃ r : ℕ, pK ⁻¹' {markedPt r} := by
        ext p; simp [D, mem_range, eq_comm]
      rw [hEq]
      exact MeasurableSet.iUnion fun r ↦ (isClosed_singleton.preimage continuous_pK).measurableSet
    have hEq : {p : TestParam | pZ p ∈ BSet 0 ↔ pK p ∈ D} =
        ({p | pZ p ∈ BSet 0} ∩ {p | pK p ∈ D}) ∪ ({p | pZ p ∈ BSet 0}ᶜ ∩ {p | pK p ∈ D}ᶜ) := by
      ext p; simp [iff_iff_and_or_not_and_not]
    rw [hEq]
    exact (hB.inter hD).union (hB.compl.inter hD.compl)
  have h3 : MeasurableSet {p : TestParam | ∀ n m : ℕ,
      evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
      evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m} := by
    have hEq : {p : TestParam | ∀ n m : ℕ,
        evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
        evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m} =
        ⋂ n : ℕ, ⋂ m : ℕ,
          {p | evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m} ∩
          {p | evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m} := by
      ext p; simp
    rw [hEq]
    refine MeasurableSet.iInter fun n ↦ MeasurableSet.iInter fun m ↦ ?_
    have hc1 : Continuous (fun p : TestParam ↦
        evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m))) :=
      continuous_evalCantor.comp ((continuous_pBeta n).prodMk
        (continuous_evalCantor.comp ((continuous_pAlpha n).prodMk continuous_const)))
    have hc2 : Continuous (fun p : TestParam ↦
        evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m))) :=
      continuous_evalCantor.comp ((continuous_pAlpha n).prodMk
        (continuous_evalCantor.comp ((continuous_pBeta n).prodMk continuous_const)))
    exact (isClosed_eq hc1 continuous_const).measurableSet.inter
      (isClosed_eq hc2 continuous_const).measurableSet
  have h4 : MeasurableSet {p : TestParam | ∀ n m : ℕ,
      distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
        1 / ((n : ℝ) + 1)} := by
    have hEq : {p : TestParam | ∀ n m : ℕ,
        distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
          1 / ((n : ℝ) + 1)} =
        ⋂ n : ℕ, ⋂ m : ℕ,
          {p | distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
            1 / ((n : ℝ) + 1)} := by ext p; simp
    rw [hEq]
    exact MeasurableSet.iInter fun n ↦ MeasurableSet.iInter fun m ↦
      (isClosed_le (continuous_distK.comp ((hraw n m).prodMk continuous_pK))
        continuous_const).measurableSet
  have h5 : MeasurableSet {p : TestParam | ∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
      1 / ((r : ℝ) + 1) ≤
        distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)} := by
    have hEq : {p : TestParam | ∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
        1 / ((r : ℝ) + 1) ≤
          distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)} =
        ⋂ n : ℕ, ⋃ r : ℕ, ⋂ m : ℕ,
          {p | 1 / ((r : ℝ) + 1) ≤
            distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)} := by
      ext p; simp
    rw [hEq]
    exact MeasurableSet.iInter fun n ↦ MeasurableSet.iUnion fun r ↦ MeasurableSet.iInter fun m ↦
      (isClosed_le continuous_const
        (continuous_distK.comp ((hraw n m).prodMk continuous_pK))).measurableSet
  have h6 : MeasurableSet {p : TestParam | ∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
      pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))} := by
    have hEq : {p : TestParam | ∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
        pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))} =
        ⋂ n₁ : ℕ, ⋂ n₂ : ℕ, {p | n₁ ≠ n₂ →
          pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))} := by
      ext p; simp
    rw [hEq]
    refine MeasurableSet.iInter fun n₁ ↦ MeasurableSet.iInter fun n₂ ↦ ?_
    by_cases hne : n₁ = n₂
    · simp [hne]
    · have hS : {p : TestParam | n₁ ≠ n₂ →
          pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))} =
          (fun p : TestParam ↦ ((p.2.2.1 n₁, p.2.2.1 n₂), (p.2.2.2.1 n₁, p.2.2.2.1 n₂))) ⁻¹'
            {q | (enumTask q.1.1).1 ≠ (enumTask q.1.2).1 ∨
              Disjoint (cylinder (enumWord q.2.1)) (cylinder (enumWord q.2.2))} := by
        ext p; simp [hne, pQ, pV]
      rw [hS]
      have hc : Continuous (fun p : TestParam ↦
          ((p.2.2.1 n₁, p.2.2.1 n₂), (p.2.2.2.1 n₁, p.2.2.2.1 n₂))) :=
        ((continuous_pQidx n₁).prodMk (continuous_pQidx n₂)).prodMk
          ((continuous_pVidx n₁).prodMk (continuous_pVidx n₂))
      exact ((isOpen_discrete _).preimage hc).measurableSet
  have hEqAll : {p : TestParam |
      (pZ p ∈ BSet 0 ↔ pK p ∈ D) ∧
      (∀ n m : ℕ,
        evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
        evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m) ∧
      (∀ n m : ℕ,
        distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
          1 / ((n : ℝ) + 1)) ∧
      (∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
        1 / ((r : ℝ) + 1) ≤
          distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)) ∧
      (∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
        pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂)))} =
      ({p | pZ p ∈ BSet 0 ↔ pK p ∈ D} ∩
       {p | ∀ n m : ℕ,
         evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
         evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m} ∩
       {p | ∀ n m : ℕ,
         distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
           1 / ((n : ℝ) + 1)} ∩
       {p | ∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
         1 / ((r : ℝ) + 1) ≤
           distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)} ∩
       {p | ∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
         pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))}) := by
    ext p; simp only [mem_ofPred_eq, mem_inter_iff]; tauto
  rw [hEqAll]
  exact (((h2.inter h3).inter h4).inter h5).inter h6

private theorem measurableSet_goodTest_cond7_8 :
    MeasurableSet {p : TestParam |
      (∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)) ∧
      (∀ n r : ℕ, markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
        ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r)} := by
  have h7 : MeasurableSet {p : TestParam |
      ∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)} := by
    have hEq0 : {p : TestParam | ∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)} =
        ⋂ m : ℕ, {p | evalTestMap p (bPt 0 m) = markedPt (pEll p m)} := by ext p; simp
    rw [hEq0]
    refine MeasurableSet.iInter fun m ↦ ?_
    have hEq : {p : TestParam | evalTestMap p (bPt 0 m) = markedPt (pEll p m)} =
        ({p : TestParam | pZ p = bPt 0 m} ∩ {p : TestParam | pK p = markedPt (pEll p m)}) ∪
        ⋃ n : ℕ, ({p : TestParam | bPt 0 m ∈ cylinder (uWord (pZ p) n)} ∩
          {p : TestParam | pieceChart p n (tailFrom n (bPt 0 m)) = markedPt (pEll p m)}) := by
      ext p
      simp only [mem_ofPred_eq, mem_union, mem_inter_iff, mem_iUnion]
      constructor
      · intro h
        by_cases hEqz : bPt 0 m = pZ p
        · left
          rw [hEqz, evalTestMap_self] at h
          exact ⟨hEqz.symm, h⟩
        · right
          have hex : ∃ n, bPt 0 m n ≠ pZ p n := by
            by_contra hall; push Not at hall; exact hEqz (funext hall)
          classical
          let n := Nat.find hex
          have hmem : bPt 0 m ∈ cylinder (uWord (pZ p) n) :=
            mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
              by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
          rw [evalTestMap_of_mem_uWord p hmem] at h
          exact ⟨n, hmem, h⟩
      · rintro (⟨hEqz, hk⟩ | ⟨n, hmem, hp⟩)
        · rw [← hEqz, evalTestMap_self]; exact hk
        · rw [evalTestMap_of_mem_uWord p hmem]; exact hp
    rw [hEq]
    have hmark : Continuous (fun p : TestParam ↦ markedPt (pEll p m)) :=
      (continuous_of_discreteTopology (f := markedPt)).comp (continuous_pEll_m m)
    refine ((isClosed_eq continuous_pZ continuous_const).measurableSet.inter
      (isClosed_eq continuous_pK hmark).measurableSet).union ?_
    refine MeasurableSet.iUnion fun n ↦ (isOpen_bPt_mem_uWord m n).measurableSet.inter ?_
    have hpc : Continuous (fun p : TestParam ↦ pieceChart p n (tailFrom n (bPt 0 m))) :=
      (continuous_pieceChart n).comp (continuous_id.prodMk continuous_const)
    exact (isClosed_eq hpc hmark).measurableSet
  have h8 : MeasurableSet {p : TestParam | ∀ n r : ℕ,
      markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
      ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} := by
    have hEq0 : {p : TestParam | ∀ n r : ℕ,
        markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
        ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} =
        ⋂ n : ℕ, ⋂ r : ℕ, {p | markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
          ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} := by ext p; simp
    rw [hEq0]
    refine MeasurableSet.iInter fun n ↦ MeasurableSet.iInter fun r ↦ ?_
    have hhyp : MeasurableSet {p : TestParam |
        markedHeight r = pQReal p n ∧ pickPt r ∈ cylinder (pV p n)} := by
      have hS : {p : TestParam | markedHeight r = pQReal p n ∧ pickPt r ∈ cylinder (pV p n)} =
          (fun p : TestParam ↦ (p.2.2.1 n, p.2.2.2.1 n)) ⁻¹'
            {q | markedHeight r =
              ⟨(enumTask q.1).1.val, (enumTask q.1).1.property.1,
                (enumTask q.1).1.property.2.1⟩ ∧
              pickPt r ∈ cylinder (enumWord q.2)} := by
        ext p; simp [pQReal, pQ, pV]
      rw [hS]
      exact ((isOpen_discrete _).preimage
        ((continuous_pQidx n).prodMk (continuous_pVidx n))).measurableSet
    have hconcl : MeasurableSet {p : TestParam |
        ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} := by
      have hEq : {p : TestParam | ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} =
          ⋃ m : ℕ, {p | bPt 0 m ∈ cylinder (uWord (pZ p) n)} ∩ {p | pEll p m = r} := by
        ext p; simp
      rw [hEq]
      exact MeasurableSet.iUnion fun m ↦
        (isOpen_bPt_mem_uWord m n).measurableSet.inter
          ((isOpen_discrete ({r} : Set ℕ)).preimage (continuous_pEll_m m)).measurableSet
    have hEq : {p : TestParam | markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
        ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} =
        {p : TestParam | markedHeight r = pQReal p n ∧ pickPt r ∈ cylinder (pV p n)}ᶜ ∪
        {p : TestParam | ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} := by
      ext p; simp only [mem_ofPred_eq, mem_union, mem_compl_iff]; tauto
    rw [hEq]
    exact hhyp.compl.union hconcl
  exact h7.inter h8

/-- `GoodTestParam M₀` is an analytic subset of `TestParam` whenever `M₀` is analytic in `K`. -/
theorem analyticSet_goodTestParam {M₀ : Set K} (hM₀ : AnalyticSet M₀) :
    AnalyticSet (GoodTestParam M₀) := by
  have h1 : AnalyticSet {p : TestParam | pK p ∈ M₀} := hM₀.preimage continuous_pK
  have hBorel : MeasurableSet (
      {p : TestParam |
        (pZ p ∈ BSet 0 ↔ pK p ∈ D) ∧
        (∀ n m : ℕ,
          evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
          evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m) ∧
        (∀ n m : ℕ,
          distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
            1 / ((n : ℝ) + 1)) ∧
        (∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
          1 / ((r : ℝ) + 1) ≤
            distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)) ∧
        (∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
          pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂)))} ∩
      {p : TestParam |
        (∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)) ∧
        (∀ n r : ℕ, markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
          ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r)}) :=
    measurableSet_goodTest_cond2_6.inter measurableSet_goodTest_cond7_8
  have hEq : GoodTestParam M₀ = {p : TestParam | pK p ∈ M₀} ∩ (
      {p : TestParam |
        (pZ p ∈ BSet 0 ↔ pK p ∈ D) ∧
        (∀ n m : ℕ,
          evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
          evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m) ∧
        (∀ n m : ℕ,
          distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
            1 / ((n : ℝ) + 1)) ∧
        (∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
          1 / ((r : ℝ) + 1) ≤
            distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)) ∧
        (∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
          pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂)))} ∩
      {p : TestParam |
        (∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)) ∧
        (∀ n r : ℕ, markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
          ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r)}) := by
    ext p
    simp only [GoodTestParam, mem_ofPred_eq, mem_inter_iff]
    tauto
  rw [hEq]
  exact analyticSet_inter_test h1 hBorel.analyticSet

/-! ### Properties of `evalTestMap` on `GoodTestParam M₀` -/

private theorem piece_dist_le_of_good {M₀ : Set K} {p : TestParam} (hp : p ∈ GoodTestParam M₀)
    (n : ℕ) (x : Cantor) :
    distK (openChart (prependWord (pV p n) x, pQReal p n)) (pK p) ≤ 1 / ((n : ℝ) + 1) := by
  have hcont : Continuous fun y : Cantor ↦
      distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p) := by
    have hprep : Continuous (fun y : Cantor ↦ prependWord (pV p n) y) := by
      rw [continuous_pi_iff]
      intro i
      by_cases hi : i < (pV p n).length
      · have hEq : (fun y : Cantor ↦ prependWord (pV p n) y i) = fun _ ↦ (pV p n)[i]'hi := by
          ext y; simp [prependWord, hi]
        rw [hEq]; exact continuous_const
      · have hEq : (fun y : Cantor ↦ prependWord (pV p n) y i) =
            fun y ↦ y (i - (pV p n).length) := by
          ext y; simp [prependWord, hi]
        rw [hEq]; exact continuous_apply _
    exact continuous_distK.comp
      ((isOpenEmbedding_openChart.continuous.comp (hprep.prodMk continuous_const)).prodMk
        continuous_const)
  have hcl : IsClosed {y : Cantor |
      distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p) ≤ 1 / ((n : ℝ) + 1)} :=
    isClosed_le hcont continuous_const
  have hsub : range padNat ⊆ {y : Cantor |
      distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p) ≤ 1 / ((n : ℝ) + 1)} := by
    rintro _ ⟨m, rfl⟩
    exact hp.2.2.2.1 n m
  have hclo := closure_minimal hsub hcl
  rw [dense_range_padNat.closure_eq] at hclo
  exact hclo (mem_univ x)

private theorem piece_omits_k_of_good {M₀ : Set K} {p : TestParam} (hp : p ∈ GoodTestParam M₀)
    (n : ℕ) (x : Cantor) :
    openChart (prependWord (pV p n) x, pQReal p n) ≠ pK p := by
  obtain ⟨r, hr⟩ := hp.2.2.2.2.1 n
  have hcont : Continuous fun y : Cantor ↦
      distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p) := by
    have hprep : Continuous (fun y : Cantor ↦ prependWord (pV p n) y) := by
      rw [continuous_pi_iff]
      intro i
      by_cases hi : i < (pV p n).length
      · have hEq : (fun y : Cantor ↦ prependWord (pV p n) y i) = fun _ ↦ (pV p n)[i]'hi := by
          ext y; simp [prependWord, hi]
        rw [hEq]; exact continuous_const
      · have hEq : (fun y : Cantor ↦ prependWord (pV p n) y i) =
            fun y ↦ y (i - (pV p n).length) := by
          ext y; simp [prependWord, hi]
        rw [hEq]; exact continuous_apply _
    exact continuous_distK.comp
      ((isOpenEmbedding_openChart.continuous.comp (hprep.prodMk continuous_const)).prodMk
        continuous_const)
  have hcl : IsClosed {y : Cantor |
      1 / ((r : ℝ) + 1) ≤ distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p)} :=
    isClosed_le continuous_const hcont
  have hsub : range padNat ⊆ {y : Cantor |
      1 / ((r : ℝ) + 1) ≤ distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p)} := by
    rintro _ ⟨m, rfl⟩
    exact hr m
  have hclo := closure_minimal hsub hcl
  rw [dense_range_padNat.closure_eq] at hclo
  have hge : 1 / ((r : ℝ) + 1) ≤ distK (openChart (prependWord (pV p n) x, pQReal p n)) (pK p) :=
    hclo (mem_univ x)
  intro hEq
  rw [hEq, distK_self] at hge
  have hpos : (0 : ℝ) < 1 / ((r : ℝ) + 1) := by positivity
  linarith

private theorem alpha_beta_inv_of_good {M₀ : Set K} {p : TestParam} (hp : p ∈ GoodTestParam M₀)
    (n : ℕ) (x : Cantor) :
    evalCantor (pBeta p n) (evalCantor (pAlpha p n) x) = x ∧
    evalCantor (pAlpha p n) (evalCantor (pBeta p n) x) = x := by
  have hcA : Continuous (evalCantor (pAlpha p n)) :=
    continuous_evalCantor.comp (continuous_const.prodMk continuous_id)
  have hcB : Continuous (evalCantor (pBeta p n)) :=
    continuous_evalCantor.comp (continuous_const.prodMk continuous_id)
  have h1 : evalCantor (pBeta p n) ∘ evalCantor (pAlpha p n) = id :=
    Continuous.ext_on dense_range_padNat (hcB.comp hcA) continuous_id
      (by rintro _ ⟨m, rfl⟩; exact (hp.2.2.1 n m).1)
  have h2 : evalCantor (pAlpha p n) ∘ evalCantor (pBeta p n) = id :=
    Continuous.ext_on dense_range_padNat (hcA.comp hcB) continuous_id
      (by rintro _ ⟨m, rfl⟩; exact (hp.2.2.1 n m).2)
  exact ⟨congrFun h1 x, congrFun h2 x⟩

/-- Joint continuity of `(g a, x) ↦ evalTestMap (g a) x` whenever `g` maps continuously into
`GoodTestParam M₀`. -/
theorem continuous_evalTestMap_comp {α : Type*} [TopologicalSpace α] {M₀ : Set K}
    {g : α → TestParam} (hg : Continuous g) (hgood : ∀ a, g a ∈ GoodTestParam M₀) :
    Continuous (fun q : α × Cantor ↦ evalTestMap (g q.1) q.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨a₀, x₀⟩
  by_cases hEq : x₀ = pZ (g a₀)
  · -- Continuity at `(a₀, pZ (g a₀))` via uniform bound `distK ≤ 1 / (n + 1)`!
    let := TopologicalSpace.upgradeIsCompletelyMetrizable K
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_gt (2 / ε)
    have hNlt : 1 / ((N : ℝ) + 1) < ε / 2 := by
      rw [div_lt_iff₀ (by positivity)]
      have h1 := (div_lt_iff₀ hε).mp hN
      linarith
    let U₁ : Set α := ((fun a ↦ distK (pK (g a)) (pK (g a₀))) ⁻¹' Iio (ε / 2)) ∩
      ⋂ i : Fin N, (fun a ↦ pZ (g a) i.val) ⁻¹' {pZ (g a₀) i.val}
    let U₂ : Set Cantor := ⋂ i : Fin N, (fun x : Cantor ↦ x i.val) ⁻¹' {pZ (g a₀) i.val}
    have hU₁o : IsOpen U₁ :=
      (isOpen_Iio.preimage (continuous_distK.comp
        ((continuous_pK.comp hg).prodMk continuous_const))).inter
        (isOpen_iInter_of_finite fun i ↦
          (isOpen_discrete ({pZ (g a₀) i.val} : Set Bool)).preimage
            ((continuous_apply i.val).comp (continuous_pZ.comp hg)))
    have hU₂o : IsOpen U₂ :=
      isOpen_iInter_of_finite fun i ↦
        (isOpen_discrete ({pZ (g a₀) i.val} : Set Bool)).preimage (continuous_apply i.val)
    have hmem : (a₀, x₀) ∈ U₁ ×ˢ U₂ :=
      ⟨⟨by change distK (pK (g a₀)) (pK (g a₀)) < ε / 2; rw [distK_self]; linarith,
        mem_iInter.mpr fun _ ↦ rfl⟩,
       mem_iInter.mpr fun i ↦ by change x₀ i.val = pZ (g a₀) i.val; rw [hEq]⟩
    refine Filter.mem_of_superset ((hU₁o.prod hU₂o).mem_nhds hmem) ?_
    rintro ⟨a, x⟩ ⟨⟨hdk, hza⟩, hzx⟩
    change distK (pK (g a)) (pK (g a₀)) < ε / 2 at hdk
    change distK (evalTestMap (g a) x) (evalTestMap (g a₀) x₀) < ε
    rw [hEq, evalTestMap_self]
    by_cases hxa : x = pZ (g a)
    · rw [hxa, evalTestMap_self]; linarith
    · have hex : ∃ n, x n ≠ pZ (g a) n := by
        by_contra hall; push Not at hall; exact hxa (funext hall)
      classical
      let n := Nat.find hex
      have hmem_u : x ∈ cylinder (uWord (pZ (g a)) n) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
      have hn_ge : N ≤ n := by
        by_contra hlt
        have h1 : x n = pZ (g a₀) n := mem_iInter.mp hzx ⟨n, not_le.mp hlt⟩
        have h2 : pZ (g a) n = pZ (g a₀) n := mem_iInter.mp hza ⟨n, not_le.mp hlt⟩
        exact Nat.find_spec hex (h1.trans h2.symm)
      rw [evalTestMap_of_mem_uWord (g a) hmem_u]
      have hd1 : distK (pieceChart (g a) n (tailFrom n x)) (pK (g a)) ≤ 1 / ((n : ℝ) + 1) :=
        piece_dist_le_of_good (hgood a) n _
      have hd_le : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
        gcongr
      have htri := distK_triangle (pieceChart (g a) n (tailFrom n x)) (pK (g a)) (pK (g a₀))
      linarith
  · -- Continuity away from `pZ (g a₀)`: `x₀ ∈ U_n(pZ (g a₀))` is open in `(a, x)`!
    have hex : ∃ n, x₀ n ≠ pZ (g a₀) n := by
      by_contra hall; push Not at hall; exact hEq (funext hall)
    classical
    let n := Nat.find hex
    have hx₀_u : x₀ ∈ cylinder (uWord (pZ (g a₀)) n) :=
      mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
        by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
    let U : Set (α × Cantor) :=
      {q | (∀ i : Fin n, q.2 i.val = pZ (g q.1) i.val) ∧ q.2 n ≠ pZ (g q.1) n}
    have hUo : IsOpen U := by
      have hEqU : U = (⋂ i : Fin n, {q : α × Cantor | q.2 i.val = pZ (g q.1) i.val}) ∩
          {q : α × Cantor | q.2 n ≠ pZ (g q.1) n} := by ext q; simp [U]
      rw [hEqU]
      refine (isOpen_iInter_of_finite fun i ↦ ?_).inter ?_
      · have h1 : Continuous (fun q : α × Cantor ↦ (q.2 i.val, pZ (g q.1) i.val)) :=
          ((continuous_apply i.val).comp continuous_snd).prodMk
            ((continuous_apply i.val).comp (continuous_pZ.comp (hg.comp continuous_fst)))
        exact (isOpen_discrete ({p : Bool × Bool | p.1 = p.2})).preimage h1
      · exact (isClosed_eq ((continuous_apply n).comp continuous_snd)
          ((continuous_apply n).comp (continuous_pZ.comp (hg.comp continuous_fst)))).isOpen_compl
    have hmem : (a₀, x₀) ∈ U := by
      have ⟨h1, h2⟩ := mem_cylinder_uWord_iff.mp hx₀_u
      exact ⟨fun ⟨i, hi⟩ ↦ h1 i hi, h2⟩
    have hcont_pc : ContinuousAt (fun q : α × Cantor ↦ pieceChart (g q.1) n (tailFrom n q.2))
        (a₀, x₀) :=
      ((continuous_pieceChart n).comp
        ((hg.comp continuous_fst).prodMk
          ((continuous_tailFrom n).comp continuous_snd))).continuousAt
    refine hcont_pc.congr (Filter.mem_of_superset (hUo.mem_nhds hmem) fun q hq ↦ ?_)
    have hqu : q.2 ∈ cylinder (uWord (pZ (g q.1)) n) :=
      mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ hq.1 ⟨i, hi⟩, hq.2⟩
    exact (evalTestMap_of_mem_uWord (g q.1) hqu).symm

theorem evalTestMap_injective {M₀ : Set K} {p : TestParam} (hp : p ∈ GoodTestParam M₀) :
    Function.Injective (evalTestMap p) := by
  intro x₁ x₂ hEq
  by_cases h1 : x₁ = pZ p
  · subst h1
    by_contra h2
    have hex : ∃ n, x₂ n ≠ pZ p n := by
      by_contra hall; push Not at hall; exact h2 (funext hall).symm
    classical
    let n := Nat.find hex
    have hm : x₂ ∈ cylinder (uWord (pZ p) n) :=
      mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
        by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
    rw [evalTestMap_self, evalTestMap_of_mem_uWord p hm] at hEq
    exact piece_omits_k_of_good hp n _ hEq.symm
  · by_cases h2 : x₂ = pZ p
    · subst h2
      have hex : ∃ n, x₁ n ≠ pZ p n := by
        by_contra hall; push Not at hall; exact h1 (funext hall)
      classical
      let n := Nat.find hex
      have hm : x₁ ∈ cylinder (uWord (pZ p) n) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
      rw [evalTestMap_self, evalTestMap_of_mem_uWord p hm] at hEq
      exact False.elim (piece_omits_k_of_good hp n _ hEq)
    · have hex1 : ∃ n, x₁ n ≠ pZ p n := by
        by_contra hall; push Not at hall; exact h1 (funext hall)
      have hex2 : ∃ n, x₂ n ≠ pZ p n := by
        by_contra hall; push Not at hall; exact h2 (funext hall)
      classical
      let n₁ := Nat.find hex1
      let n₂ := Nat.find hex2
      have hm1 : x₁ ∈ cylinder (uWord (pZ p) n₁) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex1 hi hne, Nat.find_spec hex1⟩
      have hm2 : x₂ ∈ cylinder (uWord (pZ p) n₂) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex2 hi hne, Nat.find_spec hex2⟩
      rw [evalTestMap_of_mem_uWord p hm1, evalTestMap_of_mem_uWord p hm2] at hEq
      have hpair := isOpenEmbedding_openChart.injective hEq
      have hq : pQ p n₁ = pQ p n₂ := Subtype.ext (congrArg (fun u : Set.Ioo (0 : ℝ) 1 ↦ u.val)
        (congrArg Prod.snd hpair))
      have hcyl : prependWord (pV p n₁) (evalCantor (pAlpha p n₁) (tailFrom n₁ x₁)) =
          prependWord (pV p n₂) (evalCantor (pAlpha p n₂) (tailFrom n₂ x₂)) :=
        congrArg Prod.fst hpair
      have hnEq : n₁ = n₂ := by
        by_contra hne
        rcases hp.2.2.2.2.2.1 n₁ n₂ hne with hqne | hdisj
        · exact hqne hq
        · exact Set.disjoint_left.mp hdisj
            (prependWord_mem_cylinder (pV p n₁) _)
            (hcyl ▸ prependWord_mem_cylinder (pV p n₂) _)
      have htail_alpha : evalCantor (pAlpha p n₁) (tailFrom n₁ x₁) =
          evalCantor (pAlpha p n₁) (tailFrom n₁ x₂) := by
        rw [← hnEq] at hcyl
        funext i
        have hbit := congrFun hcyl ((pV p n₁).length + i)
        simp only [prependWord] at hbit
        have hnot : ¬(pV p n₁).length + i < (pV p n₁).length := by omega
        rw [dite_eq_right (fun h ↦ absurd h hnot), dite_eq_right (fun h ↦ absurd h hnot),
          Nat.add_sub_cancel_left] at hbit
        exact hbit
      have htail : tailFrom n₁ x₁ = tailFrom n₁ x₂ := by
        have hinv1 := (alpha_beta_inv_of_good hp n₁ (tailFrom n₁ x₁)).1
        have hinv2 := (alpha_beta_inv_of_good hp n₁ (tailFrom n₁ x₂)).1
        rw [← hinv1, htail_alpha, hinv2]
      rw [← hnEq] at hm2
      rw [← prependWord_uWord_tailFrom hm1, ← prependWord_uWord_tailFrom hm2, htail]

theorem evalTestMap_preimage_D {M₀ : Set K} {p : TestParam} (hp : p ∈ GoodTestParam M₀) :
    evalTestMap p ⁻¹' D = BSet 0 := by
  ext x
  simp only [mem_preimage]
  constructor
  · rintro ⟨r, hr⟩
    by_cases hx : x = pZ p
    · subst hx
      rw [evalTestMap_self] at hr
      exact hp.2.1.mpr ⟨r, hr⟩
    · have hex : ∃ n, x n ≠ pZ p n := by
        by_contra hall; push Not at hall; exact hx (funext hall)
      classical
      let n := Nat.find hex
      have hmem : x ∈ cylinder (uWord (pZ p) n) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
      rw [evalTestMap_of_mem_uWord p hmem] at hr
      have hpair := isOpenEmbedding_openChart.injective hr.symm
      have hq : markedHeight r = pQReal p n := (congrArg Prod.snd hpair).symm
      have hpick : pickPt r ∈ cylinder (pV p n) := by
        have hx1 : pickPt r = prependWord (pV p n) (evalCantor (pAlpha p n) (tailFrom n x)) :=
          (congrArg Prod.fst hpair).symm
        rw [hx1]
        exact prependWord_mem_cylinder _ _
      obtain ⟨m, _, hmell⟩ := hp.2.2.2.2.2.2.2 n r hq hpick
      have hEq : evalTestMap p (bPt 0 m) = evalTestMap p x := by
        rw [hp.2.2.2.2.2.2.1 m, hmell, evalTestMap_of_mem_uWord p hmem, hr]
      have hxEq : bPt 0 m = x := evalTestMap_injective hp hEq
      exact ⟨m, hxEq⟩
  · rintro ⟨m, rfl⟩
    rw [hp.2.2.2.2.2.2.1 m]
    exact mem_range_self _

theorem evalTestMap_range_subset {M₀ : Set K}
    (hDyad : ∀ (x : Cantor) (q : DyadicPt),
      openChart (x, ⟨q.val, q.property.1, q.property.2.1⟩) ∈ M₀)
    {p : TestParam} (hp : p ∈ GoodTestParam M₀) (x : Cantor) :
    evalTestMap p x ∈ M₀ := by
  by_cases hx : x = pZ p
  · rw [hx, evalTestMap_self]; exact hp.1
  · have hex : ∃ n, x n ≠ pZ p n := by
      by_contra hall; push Not at hall; exact hx (funext hall)
    classical
    let n := Nat.find hex
    have hmem : x ∈ cylinder (uWord (pZ p) n) :=
      mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
        by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
    rw [evalTestMap_of_mem_uWord p hmem]
    exact hDyad _ (pQ p n)

/-! ### Constructing a witness `p ∈ GoodTestParam M₀` for any finite `F` and coloring `c` -/

/-- Helper: given a sequence of distinct marked points `markedPt (idx n) ≠ k` converging rapidly to
`k`, construct the sequence of pairwise disjoint cylinder words `V n` around `pickPt (idx n)`. -/
private theorem exists_disjoint_cylinders_for_seq {F : Finset ℕ} {k : K}
    {idx : ℕ → ℕ}
    (hnotF : ∀ n, idx n ∉ F)
    (hpos : ∀ n, 0 < distK (markedPt (idx n)) k) :
    ∃ V : ℕ → List Bool,
      (∀ n, pickPt (idx n) ∈ cylinder (V n)) ∧
      (∀ n (x : Cantor), x ∈ cylinder (V n) →
        distK (openChart (x, markedHeight (idx n))) (markedPt (idx n)) <
          distK (markedPt (idx n)) k / 4) ∧
      (∀ n (x : Cantor), x ∈ cylinder (V n) →
        ∀ i ∈ F, openChart (x, markedHeight (idx n)) ≠ markedPt i) := by
  have hex_V : ∀ n : ℕ, ∃ w : List Bool,
      pickPt (idx n) ∈ cylinder w ∧
      (∀ x ∈ cylinder w,
        distK (openChart (x, markedHeight (idx n))) (markedPt (idx n)) <
          distK (markedPt (idx n)) k / 4) ∧
      (∀ x ∈ cylinder w, ∀ i ∈ F, openChart (x, markedHeight (idx n)) ≠ markedPt i) := by
    intro n
    let U₁ : Set K := {y | distK y (markedPt (idx n)) < distK (markedPt (idx n)) k / 4}
    let U₂ : Set K := (markedPt '' (F : Set ℕ))ᶜ
    have hU₁o : IsOpen U₁ :=
      isOpen_Iio.preimage (continuous_distK.comp (continuous_id.prodMk continuous_const))
    have hU₂o : IsOpen U₂ := (F.finite_toSet.image markedPt).isClosed.isOpen_compl
    have hmem1 : markedPt (idx n) ∈ U₁ := by
      change distK (markedPt (idx n)) (markedPt (idx n)) < _
      rw [distK_self]; linarith [hpos n]
    have hmem2 : markedPt (idx n) ∈ U₂ := by
      rintro ⟨i, hi, hEq⟩
      exact hnotF n ((markedPt_injective hEq) ▸ hi)
    have hpre_o : IsOpen ((fun x : Cantor ↦ openChart (x, markedHeight (idx n))) ⁻¹' (U₁ ∩ U₂)) :=
      (hU₁o.inter hU₂o).preimage
        (isOpenEmbedding_openChart.continuous.comp (continuous_id.prodMk continuous_const))
    obtain ⟨w, hxw, hw⟩ := exists_cylinder_subset_of_isOpen hpre_o ⟨hmem1, hmem2⟩
    refine ⟨w, hxw, fun x hx ↦ (hw hx).1, fun x hx i hi hEq ↦ (hw hx).2 ⟨i, hi, hEq.symm⟩⟩
  choose V hV1 hV2 hV3 using hex_V
  exact ⟨V, hV1, hV2, hV3⟩

/-- Helper: construct a homeomorphism `Cantor ≃ₜ Cantor` matching the pullback of `B_0 ∩ U_n(z)`
with the pullback of `D_{q} ∩ cylinder V`. -/
private theorem exists_piece_homeo_matching (z : Cantor) (n r₀ : ℕ) (V : List Bool) :
    ∃ φ : Cantor ≃ₜ Cantor,
      φ '' {t : Cantor | prependWord (uWord z n) t ∈ BSet 0} =
        {t : Cantor | ∃ r : ℕ, markedHeight r = markedHeight r₀ ∧
          pickPt r = prependWord V t} := by
  let A : Set Cantor := {t | prependWord (uWord z n) t ∈ BSet 0}
  let B : Set Cantor := {t | ∃ r : ℕ, markedHeight r = markedHeight r₀ ∧
    pickPt r = prependWord V t}
  have hAc : A.Countable := by
    have hinj : Function.Injective (prependWord (uWord z n)) := fun t₁ t₂ hEq ↦ by
      funext i
      have hbit := congrFun hEq ((uWord z n).length + i)
      simp only [prependWord] at hbit
      have hnot : ¬(uWord z n).length + i < (uWord z n).length := by omega
      rw [dite_eq_right (fun h ↦ absurd h hnot), dite_eq_right (fun h ↦ absurd h hnot),
        Nat.add_sub_cancel_left] at hbit
      exact hbit
    exact (Set.countable_range (bPt 0)).preimage hinj
  have hAd : Dense A := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨t, htU⟩
    obtain ⟨w, -, hwU⟩ := exists_cylinder_subset_of_isOpen hUo htU
    obtain ⟨m, hm⟩ := enumWord_surjective (uWord z n ++ w)
    have hb_mem : bPt 0 m ∈ cylinder (uWord z n ++ w) := hm ▸ bPt_mem_cylinder 0 m
    have hb_u : bPt 0 m ∈ cylinder (uWord z n) := fun ⟨i, hi⟩ ↦ by
      have hi' : i < (uWord z n ++ w).length := by simp; omega
      have h1 : bPt 0 m i = (uWord z n ++ w)[i]'hi' := hb_mem ⟨i, hi'⟩
      rw [List.getElem_append_left hi] at h1
      exact h1
    let t' := tailFrom n (bPt 0 m)
    have ht'_w : t' ∈ cylinder w := fun ⟨i, hi⟩ ↦ by
      have hi' : (uWord z n).length + i < (uWord z n ++ w).length := by simp; omega
      have h1 : bPt 0 m ((uWord z n).length + i) = (uWord z n ++ w)[(uWord z n).length + i]'hi' :=
        hb_mem ⟨(uWord z n).length + i, hi'⟩
      have h2 : (uWord z n ++ w)[(uWord z n).length + i]'hi' = w[i]'hi := by
        rw [List.getElem_append_right (by omega)]; simp
      rw [h2] at h1
      simpa only [t', tailFrom, length_uWord, Fin.getElem_fin] using h1
    have ht'_A : t' ∈ A := by
      change prependWord (uWord z n) (tailFrom n (bPt 0 m)) ∈ BSet 0
      rw [prependWord_uWord_tailFrom hb_u]
      exact mem_range_self m
    exact ⟨t', hwU ht'_w, ht'_A⟩
  have hBc : B.Countable := by
    have hinj : Function.Injective (prependWord V) := fun t₁ t₂ hEq ↦ by
      funext i
      have hbit := congrFun hEq (V.length + i)
      simp only [prependWord] at hbit
      have hnot : ¬V.length + i < V.length := by omega
      rw [dite_eq_right (fun h ↦ absurd h hnot), dite_eq_right (fun h ↦ absurd h hnot),
        Nat.add_sub_cancel_left] at hbit
      exact hbit
    have hsub : B ⊆ (prependWord V) ⁻¹' range pickPt := by
      rintro t ⟨r, _, hr⟩; exact ⟨r, hr⟩
    exact ((Set.countable_range pickPt).preimage hinj).mono hsub
  have hBd : Dense B := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨t, htU⟩
    obtain ⟨w, -, hwU⟩ := exists_cylinder_subset_of_isOpen hUo htU
    let q : DyadicPt := (enumTask r₀).1
    obtain ⟨r, hr⟩ := enumTask_surjective (q, V ++ w)
    have hpick_mem : pickPt r ∈ cylinder (V ++ w) := by
      have h1 := pickPt_mem_cylinder r
      rw [hr] at h1
      exact h1
    have hmh : markedHeight r = markedHeight r₀ := by
      simp only [markedHeight, hr, q]
    let t' : Cantor := fun i ↦ pickPt r (V.length + i)
    have ht'_w : t' ∈ cylinder w := fun ⟨i, hi⟩ ↦ by
      have hi' : V.length + i < (V ++ w).length := by simp; omega
      have h1 : pickPt r (V.length + i) = (V ++ w)[V.length + i]'hi' :=
        hpick_mem ⟨V.length + i, hi'⟩
      have h2 : (V ++ w)[V.length + i]'hi' = w[i]'hi := by
        rw [List.getElem_append_right (by omega)]; simp
      rw [h2] at h1
      exact h1
    have hprep_eq : prependWord V t' = pickPt r := by
      funext i
      simp only [prependWord, t']
      by_cases hi : i < V.length
      · simp only [hi, ↓reduceDIte]
        have hi' : i < (V ++ w).length := by simp; omega
        have h1 : pickPt r i = (V ++ w)[i]'hi' := hpick_mem ⟨i, hi'⟩
        rw [List.getElem_append_left hi] at h1
        exact h1.symm
      · simp only [hi, ↓reduceDIte]
        congr 1; omega
    exact ⟨t', hwU ht'_w, r, hmh, hprep_eq.symm⟩
  exact exists_homeo_matching_countable_dense hAc hAd hBc hBd

/-- Helper: given a convergent sequence of marked points `idx : ℕ → ℕ` and cylinder words `V`,
build a valid `p ∈ GoodTestParam M₀` with `∀ m, pEll p m ∉ F` and each `idx n` occurring in
`U_n(z)`. -/
private theorem build_goodTestParam {M₀ : Set K} {F : Finset ℕ} {k : K} {z : Cantor}
    (hkM : k ∈ M₀) (hkF : ∀ i ∈ F, k ≠ markedPt i) (hzD : z ∈ BSet 0 ↔ k ∈ D)
    {idx : ℕ → ℕ}
    (hnotF : ∀ n, idx n ∉ F)
    (hpos : ∀ n, 0 < distK (markedPt (idx n)) k)
    (hbound : ∀ n, distK (markedPt (idx n)) k < 1 / (2 * ((n : ℝ) + 1)))
    (hdec : ∀ n, distK (markedPt (idx (n + 1))) k < distK (markedPt (idx n)) k / 2) :
    ∃ p ∈ GoodTestParam M₀,
      pZ p = z ∧ pK p = k ∧ (∀ m, pEll p m ∉ F) ∧
      (∀ n, ∃ m, bPt 0 m ∈ cylinder (uWord z n) ∧ pEll p m = idx n) := by
  obtain ⟨V, hVpick, hVball, hVnotF⟩ := exists_disjoint_cylinders_for_seq hnotF hpos
  -- Strictly decreasing distances imply the balls of radius `distK / 4` are pairwise disjoint!
  have hdec_lt : ∀ {n₁ n₂ : ℕ}, n₁ < n₂ →
      distK (markedPt (idx n₂)) k < distK (markedPt (idx n₁)) k / 2 := by
    intro n₁ n₂ hlt
    induction hlt with
    | refl => exact hdec n₁
    | @step m _ ih =>
      have h1 := hdec m
      have h2 := hpos m
      linarith
  have hpiece_disj : ∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
      ∀ x₁ ∈ cylinder (V n₁), ∀ x₂ ∈ cylinder (V n₂),
        openChart (x₁, markedHeight (idx n₁)) ≠ openChart (x₂, markedHeight (idx n₂)) := by
    intro n₁ n₂ hne x₁ hx₁ x₂ hx₂ hEq
    wlog hlt : n₁ < n₂ generalizing n₁ n₂ x₁ x₂
    · exact this n₂ n₁ hne.symm x₂ hx₂ x₁ hx₁ hEq.symm (lt_of_le_of_ne (not_lt.mp hlt) hne.symm)
    have hd1 := hVball n₁ x₁ hx₁
    have hd2 := hVball n₂ x₂ hx₂
    have hlt2 := hdec_lt hlt
    have htri1 := distK_triangle (markedPt (idx n₁)) (openChart (x₁, markedHeight (idx n₁))) k
    have htri2 := distK_triangle (openChart (x₂, markedHeight (idx n₂))) (markedPt (idx n₂)) k
    have hcomm := distK_comm (openChart (x₁, markedHeight (idx n₁))) (markedPt (idx n₁))
    have hpos1 := hpos n₁
    rw [hEq] at hd1 htri1 hcomm
    linarith
  -- Choose dyadic index `qIdx n` and word index `vIdx n`.
  have hq_ex : ∀ n, ∃ a : ℕ, (enumTask a).1 =
      ⟨(markedHeight (idx n)).val,
        (enumTask (idx n)).1.property⟩ := fun n ↦
    ⟨idx n, rfl⟩
  let qIdx : ℕ → ℕ := fun n ↦ idx n
  have hv_ex : ∀ n, ∃ a : ℕ, enumWord a = V n := fun n ↦ enumWord_surjective (V n)
  choose vIdx hvIdx using hv_ex
  -- For each `n`, match the pullback of `B_0 ∩ U_n(z)` with `Dq (q_n) ∩ cylinder (V n)`.
  have hmatch : ∀ n : ℕ, ∃ φ : Cantor ≃ₜ Cantor,
      φ '' {t : Cantor | prependWord (uWord z n) t ∈ BSet 0} =
        {t : Cantor | ∃ r : ℕ, markedHeight r = markedHeight (idx n) ∧
          pickPt r = prependWord (V n) t} :=
    fun n ↦ exists_piece_homeo_matching z n (idx n) (V n)
  choose φ hφ using hmatch
  have hcodeA : ∀ n, ∃ α : ℕ → ℕ, ∀ x, evalCantor α x = φ n x := fun n ↦
    exists_code_of_continuous (φ n).continuous
  have hcodeB : ∀ n, ∃ β : ℕ → ℕ, ∀ x, evalCantor β x = (φ n).symm x := fun n ↦
    exists_code_of_continuous (φ n).symm.continuous
  choose α hα using hcodeA
  choose β hβ using hcodeB
  -- Define `ℓ m`: for each `m`, determine the unique `r` with `h(bPt 0 m) = markedPt r`.
  have hlabel_ex : ∀ m : ℕ, ∃ r : ℕ,
      (bPt 0 m = z ∧ k = markedPt r) ∨
      (∃ n : ℕ, bPt 0 m ∈ cylinder (uWord z n) ∧
        openChart (prependWord (V n) (φ n (tailFrom n (bPt 0 m))), markedHeight (idx n)) =
          markedPt r) := by
    intro m
    by_cases hEq : bPt 0 m = z
    · obtain ⟨r, hr⟩ := hzD.mp (hEq ▸ mem_range_self m)
      exact ⟨r, Or.inl ⟨hEq, hr.symm⟩⟩
    · have hex : ∃ n, bPt 0 m n ≠ z n := by
        by_contra hall; push Not at hall; exact hEq (funext hall)
      classical
      let n := Nat.find hex
      have hmem : bPt 0 m ∈ cylinder (uWord z n) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
      have ht_in : tailFrom n (bPt 0 m) ∈ {t | prependWord (uWord z n) t ∈ BSet 0} := by
        change prependWord (uWord z n) (tailFrom n (bPt 0 m)) ∈ BSet 0
        rw [prependWord_uWord_tailFrom hmem]
        exact mem_range_self m
      have hφ_in := hφ n ▸ mem_image_of_mem (φ n) ht_in
      obtain ⟨r, hmh, hpick⟩ := hφ_in
      refine ⟨r, Or.inr ⟨n, hmem, ?_⟩⟩
      simp only [markedPt, hmh, hpick]
  choose ℓ hℓ using hlabel_ex
  let p : TestParam := (z, k, qIdx, vIdx, α, β, ℓ)
  have hpQ : ∀ n, pQReal p n = markedHeight (idx n) := fun n ↦ rfl
  have hpV : ∀ n, pV p n = V n := fun n ↦ hvIdx n
  have hpc_eq : ∀ n x, pieceChart p n x =
      openChart (prependWord (V n) (φ n x), markedHeight (idx n)) := fun n x ↦ by
    simp only [pieceChart, hpV, hpQ, pAlpha, p, hα]
  have hpGood : p ∈ GoodTestParam M₀ := by
    refine ⟨hkM, hzD, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro n m
      simp only [pBeta, pAlpha, p, hα, hβ, Homeomorph.symm_apply_apply, Homeomorph.apply_symm_apply,
        and_self]
    · intro n m
      simp only [hpV, hpQ, pK, p]
      have hd1 := hVball n (prependWord (V n) (padNat m)) (prependWord_mem_cylinder _ _)
      have hd2 := hbound n
      have htri := distK_triangle
        (openChart (prependWord (V n) (padNat m), markedHeight (idx n))) (markedPt (idx n)) k
      have hhalf : 1 / (2 * ((n : ℝ) + 1)) = (1 / ((n : ℝ) + 1)) / 2 := by field_simp
      have hpos_n : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith
    · intro n
      obtain ⟨r, hr⟩ := exists_nat_gt (4 / distK (markedPt (idx n)) k)
      refine ⟨r, fun m ↦ ?_⟩
      simp only [hpV, hpQ, pK, p]
      have hd1 := hVball n (prependWord (V n) (padNat m)) (prependWord_mem_cylinder _ _)
      have htri := distK_triangle (markedPt (idx n))
        (openChart (prependWord (V n) (padNat m), markedHeight (idx n))) k
      have hcomm := distK_comm (openChart (prependWord (V n) (padNat m), markedHeight (idx n)))
        (markedPt (idx n))
      have hpos_d := hpos n
      have h1 : 1 / ((r : ℝ) + 1) < distK (markedPt (idx n)) k / 4 := by
        rw [div_lt_iff₀ (by positivity)]
        have h2 := (div_lt_iff₀ hpos_d).mp hr
        linarith
      linarith
    · intro n₁ n₂ hne
      by_cases hq : pQ p n₁ = pQ p n₂
      · right
        rw [Set.disjoint_left]
        intro x hx1 hx2
        rw [hpV] at hx1 hx2
        have hmh : markedHeight (idx n₁) = markedHeight (idx n₂) := by
          have : pQReal p n₁ = pQReal p n₂ := by simp only [pQReal, hq]
          exact this
        exact hpiece_disj n₁ n₂ hne x hx1 x hx2 (by rw [hmh])
      · exact Or.inl hq
    · intro m
      rcases hℓ m with ⟨hEq, hk⟩ | ⟨n, hmem, hpc⟩
      · rw [show bPt 0 m = pZ p from hEq, evalTestMap_self]; exact hk
      · rw [evalTestMap_of_mem_uWord p hmem, hpc_eq]
        exact hpc
    · intro n r hmh hpick
      rw [hpV] at hpick
      rw [hpQ] at hmh
      let t' : Cantor := fun i ↦ pickPt r ((V n).length + i)
      have hprep : prependWord (V n) t' = pickPt r := by
        funext i
        simp only [prependWord, t']
        by_cases hi : i < (V n).length
        · simp only [hi, ↓reduceDIte]; exact (hpick ⟨i, hi⟩).symm
        · simp only [hi, ↓reduceDIte]; congr 1; omega
      have ht'_B : t' ∈ {t | ∃ r' : ℕ, markedHeight r' = markedHeight (idx n) ∧
          pickPt r' = prependWord (V n) t} := ⟨r, hmh, hprep.symm⟩
      rw [← hφ n] at ht'_B
      obtain ⟨s, hsA, hφs⟩ := ht'_B
      obtain ⟨m, hm⟩ := hsA
      have hm_u : bPt 0 m ∈ cylinder (uWord z n) := hm ▸ prependWord_mem_cylinder _ _
      have htail : tailFrom n (bPt 0 m) = s := by
        funext i
        have hbit := congrFun hm ((uWord z n).length + i)
        simp only [prependWord, tailFrom, length_uWord] at hbit ⊢
        have hnot : ¬n + 1 + i < n + 1 := by omega
        rw [dite_eq_right (fun h ↦ absurd h hnot), Nat.add_sub_cancel_left] at hbit
        exact hbit
      refine ⟨m, hm_u, ?_⟩
      have hev : evalTestMap p (bPt 0 m) = markedPt r := by
        rw [evalTestMap_of_mem_uWord p hm_u, hpc_eq, htail, hφs, hprep, ← hmh]
        rfl
      rcases hℓ m with ⟨hEq, _⟩ | ⟨n', hmem', hpc'⟩
      · exfalso
        have ⟨_, hne⟩ := mem_cylinder_uWord_iff.mp hm_u
        exact hne (congrFun hEq n)
      · have hev2 : evalTestMap p (bPt 0 m) = markedPt (ℓ m) := by
          rw [evalTestMap_of_mem_uWord p hmem', hpc_eq]; exact hpc'
        exact markedPt_injective (hev2.symm.trans hev)
  -- Verify `∀ m, pEll p m ∉ F` and each `idx n` appears in `U_n(z)`.
  refine ⟨p, hpGood, rfl, rfl, fun m hmF ↦ ?_, fun n ↦ ?_⟩
  · rcases hℓ m with ⟨_, hk⟩ | ⟨n, _, hpc⟩
    · exact hkF (ℓ m) hmF hk
    · exact hVnotF n (prependWord (V n) (φ n (tailFrom n (bPt 0 m))))
        (prependWord_mem_cylinder _ _) (ℓ m) hmF hpc
  · exact hpGood.2.2.2.2.2.2.2 n (idx n) rfl (by rw [hpV]; exact hVpick n)

/-- Helper: given a target color sequence `target : ℕ → Bool` and a step oracle producing points of
`D \ F` arbitrarily close to `k` of color `target n`, build a rapidly converging sequence `idx`. -/
private theorem exists_rapid_seq_in_closure {F : Finset ℕ} {c : ℕ → Bool} {k : K}
    (target : ℕ → Bool)
    (hstep : ∀ (n : ℕ) (δ : ℝ), 0 < δ →
      ∃ r : ℕ, r ∉ F ∧ c r = target n ∧
        0 < distK (markedPt r) k ∧ distK (markedPt r) k < δ) :
    ∃ idx : ℕ → ℕ,
      (∀ n, idx n ∉ F) ∧
      (∀ n, 0 < distK (markedPt (idx n)) k) ∧
      (∀ n, distK (markedPt (idx n)) k < 1 / (2 * ((n : ℝ) + 1))) ∧
      (∀ n, distK (markedPt (idx (n + 1))) k < distK (markedPt (idx n)) k / 2) ∧
      (∀ n, c (idx n) = target n) := by
  have hrec : ∀ (n : ℕ) (prev : ℕ), 0 < distK (markedPt prev) k →
      ∃ r : ℕ, r ∉ F ∧ c r = target (n + 1) ∧
        0 < distK (markedPt r) k ∧
        distK (markedPt r) k <
          min (1 / (2 * (((n + 1 : ℕ) : ℝ) + 1))) (distK (markedPt prev) k / 2) := by
    intro n prev hprev
    have hδ : 0 < min (1 / (2 * (((n + 1 : ℕ) : ℝ) + 1))) (distK (markedPt prev) k / 2) :=
      lt_min (by positivity) (by linarith)
    exact hstep (n + 1) _ hδ
  let base : {r : ℕ // r ∉ F ∧ c r = target 0 ∧ 0 < distK (markedPt r) k ∧
      distK (markedPt r) k < 1 / (2 * (((0 : ℕ) : ℝ) + 1))} :=
    let h0 := hstep 0 (1 / (2 * (((0 : ℕ) : ℝ) + 1))) (by positivity)
    ⟨h0.choose, h0.choose_spec⟩
  let step : ∀ n, {r : ℕ // r ∉ F ∧ c r = target n ∧ 0 < distK (markedPt r) k ∧
      distK (markedPt r) k < 1 / (2 * ((n : ℝ) + 1))} →
      {r : ℕ // r ∉ F ∧ c r = target (n + 1) ∧ 0 < distK (markedPt r) k ∧
      distK (markedPt r) k < 1 / (2 * (((n + 1 : ℕ) : ℝ) + 1))} := fun n prev ↦
    let h := hrec n prev.val prev.property.2.2.1
    ⟨h.choose, h.choose_spec.1, h.choose_spec.2.1, h.choose_spec.2.2.1,
      lt_of_lt_of_le h.choose_spec.2.2.2 (min_le_left _ _)⟩
  let recIdx : ∀ n, {r : ℕ // r ∉ F ∧ c r = target n ∧ 0 < distK (markedPt r) k ∧
      distK (markedPt r) k < 1 / (2 * ((n : ℝ) + 1))} :=
    Nat.rec base step
  refine ⟨fun n ↦ (recIdx n).val,
    fun n ↦ (recIdx n).property.1,
    fun n ↦ (recIdx n).property.2.2.1,
    fun n ↦ (recIdx n).property.2.2.2,
    fun n ↦ ?_,
    fun n ↦ (recIdx n).property.2.1⟩
  exact lt_of_lt_of_le (hrec n (recIdx n).val (recIdx n).property.2.2.1).choose_spec.2.2.2
    (min_le_right _ _)

/-- For every finite `F` and nonconstant `c` on `Fᶜ`, there is `p ∈ GoodTestParam M₀` avoiding `F`
that admits no continuous `f : ZSpace → Bool` matching `c ∘ pEll p` on `PStar`. -/
theorem exists_goodTestParam_for_coloring {M₀ : Set K}
    (hMix : ∀ (F : Finset ℕ) (c : ℕ → Bool),
      (∃ m ∉ F, c m = false) → (∃ n ∉ F, c n = true) →
      ∃ k ∈ M₀, (∀ i ∈ F, k ≠ markedPt i) ∧
        k ∈ closure {x : K | ∃ m ∉ F, c m = false ∧ markedPt m = x} ∧
        k ∈ closure {x : K | ∃ n ∉ F, c n = true ∧ markedPt n = x})
    (F : Finset ℕ) (c : ℕ → Bool)
    (h0 : ∃ m ∉ F, c m = false) (h1 : ∃ n ∉ F, c n = true) :
    ∃ p ∈ GoodTestParam M₀, (∀ m, pEll p m ∉ F) ∧
      ∀ (f : ZSpace → Bool), Continuous f → ¬(∀ m, f (ePt m) = c (pEll p m)) := by
  classical
  obtain ⟨k, hkM, hkF, hkCl0, hkCl1⟩ := hMix F c h0 h1
  let target : ℕ → Bool := fun n ↦
    if h : k ∈ D then !(c h.choose) else decide (n % 2 = 0)
  have hstep : ∀ (n : ℕ) (δ : ℝ), 0 < δ →
      ∃ r : ℕ, r ∉ F ∧ c r = target n ∧
        0 < distK (markedPt r) k ∧ distK (markedPt r) k < δ := by
    intro n δ hδ
    have hkCl : k ∈ closure {x : K | ∃ r ∉ F, c r = target n ∧ markedPt r = x} := by
      cases hb : target n
      · exact hkCl0
      · exact hkCl1
    have hball_o : IsOpen {x : K | distK x k < δ} :=
      isOpen_Iio.preimage (continuous_distK.comp (continuous_id.prodMk continuous_const))
    have hk_in : k ∈ {x : K | distK x k < δ} := by
      change distK k k < δ; rw [distK_self]; exact hδ
    obtain ⟨x, hxBall, r, hrF, hcr, rfl⟩ := mem_closure_iff.mp hkCl _ hball_o hk_in
    have hne : markedPt r ≠ k := by
      intro hEq
      by_cases hkD : k ∈ D
      · have hr_eq : r = hkD.choose := markedPt_injective (hEq.trans hkD.choose_spec.symm)
        have hb_eq : target n = !(c hkD.choose) := by simp only [target, hkD, ↓reduceDIte]
        rw [hr_eq, hb_eq] at hcr
        cases h : c hkD.choose <;> simp [h] at hcr
      · exact hkD ⟨r, hEq⟩
    exact ⟨r, hrF, hcr, distK_pos.mpr hne, hxBall⟩
  obtain ⟨idx, hnotF, hpos, hbound, hdec, hcol⟩ := exists_rapid_seq_in_closure target hstep
  -- Choose `z = bPt 0 0` if `k ∈ D`, or `z = fun _ ↦ false` if `k ∉ D`.
  by_cases hkD : k ∈ D
  · have hzD : bPt 0 0 ∈ BSet 0 ↔ k ∈ D := ⟨fun _ ↦ hkD, fun _ ↦ mem_range_self 0⟩
    obtain ⟨p, hpGood, hpZ_eq, hpK_eq, hpNotF, hpHit⟩ :=
      build_goodTestParam hkM hkF hzD hnotF hpos hbound hdec
    refine ⟨p, hpGood, hpNotF, fun f hf hmatch ↦ ?_⟩
    -- Apply Lemma 5(3) to `f` restricted to `∅ᶜ` at `0 : ℕ`!
    let f' : ↥((∅ : Set ZSpace)ᶜ) → Bool := fun z ↦ f z.val
    have hf' : Continuous f' := hf.comp continuous_subtypeVal
    obtain ⟨_, _, hstrip3⟩ := strip_coloring_detection finite_empty f' hf'
    obtain ⟨U, hUo, hb0U, hleft⟩ := hstrip3 0 (notMem_empty _)
    obtain ⟨w, hbw, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hb0U
    obtain ⟨n, hn_ge, hbn_true⟩ := (twoSided_bPt 0 0).1 w.length
    obtain ⟨m, hm_u, hm_ell⟩ := hpHit n
    have hm_in_U : bPt 0 m ∈ U := hwU fun ⟨i, hi⟩ ↦ by
      have ⟨hagree, _⟩ := mem_cylinder_uWord_iff.mp hm_u
      rw [hagree i (lt_of_lt_of_le hi hn_ge)]
      exact hbw ⟨i, hi⟩
    have hm_lt : cantorLt (bPt 0 m) (bPt 0 0) := by
      have ⟨hagree, hne⟩ := mem_cylinder_uWord_iff.mp hm_u
      refine ⟨n, hagree, ?_, hbn_true⟩
      cases h : bPt 0 m n
      · rfl
      · exact absurd (h.trans hbn_true.symm) hne
    have hfeq : f (ePt m) = f (ePt 0) := hleft m hm_in_U hm_lt (notMem_empty _)
    rw [hmatch m, hmatch 0, hm_ell] at hfeq
    have hp0_eq : pEll p 0 = hkD.choose := by
      have h1 : evalTestMap p (bPt 0 0) = markedPt (pEll p 0) := hpGood.2.2.2.2.2.2.1 0
      rw [← hpZ_eq, evalTestMap_self, hpK_eq] at h1
      exact markedPt_injective (h1.symm.trans hkD.choose_spec.symm)
    have hcol_n : c (idx n) = !(c hkD.choose) := by
      have h1 := hcol n; simp only [target, hkD, ↓reduceDIte] at h1; exact h1
    rw [hp0_eq, hcol_n] at hfeq
    cases h : c hkD.choose <;> simp [h] at hfeq
  · let z₀ : Cantor := fun _ ↦ false
    have hz₀_notB : z₀ ∉ BSet 0 := by
      rintro ⟨m, hm⟩
      obtain ⟨k, _, hk⟩ := (twoSided_bPt 0 m).1 0
      have hbit := congrFun hm k
      rw [hk] at hbit
      exact absurd hbit (by decide)
    have hzD : z₀ ∈ BSet 0 ↔ k ∈ D := ⟨fun h ↦ absurd h hz₀_notB, fun h ↦ absurd h hkD⟩
    obtain ⟨p, hpGood, hpZ_eq, _, hpNotF, hpHit⟩ :=
      build_goodTestParam hkM hkF hzD hnotF hpos hbound hdec
    refine ⟨p, hpGood, hpNotF, fun f hf hmatch ↦ ?_⟩
    -- Apply Lemma 5(2) to `f` restricted to `∅ᶜ` at `z₀ ∉ BSet 0`!
    let f' : ↥((∅ : Set ZSpace)ᶜ) → Bool := fun z ↦ f z.val
    have hf' : Continuous f' := hf.comp continuous_subtypeVal
    obtain ⟨_, hstrip2, _⟩ := strip_coloring_detection finite_empty f' hf'
    obtain ⟨U, hUo, hz₀U, bconst, hconst⟩ := hstrip2 z₀ hz₀_notB
    obtain ⟨w, hzw, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hz₀U
    let N := w.length
    obtain ⟨m₀, hm₀_u, hm₀_ell⟩ := hpHit (2 * N)
    obtain ⟨m₁, hm₁_u, hm₁_ell⟩ := hpHit (2 * N + 1)
    have hm₀_U : bPt 0 m₀ ∈ U := hwU fun ⟨i, hi⟩ ↦ by
      have ⟨hagree, _⟩ := mem_cylinder_uWord_iff.mp hm₀_u
      rw [hagree i (by omega)]; exact hzw ⟨i, hi⟩
    have hm₁_U : bPt 0 m₁ ∈ U := hwU fun ⟨i, hi⟩ ↦ by
      have ⟨hagree, _⟩ := mem_cylinder_uWord_iff.mp hm₁_u
      rw [hagree i (by omega)]; exact hzw ⟨i, hi⟩
    have h0' : f (ePt m₀) = bconst := hconst m₀ hm₀_U (notMem_empty _)
    have h1' : f (ePt m₁) = bconst := hconst m₁ hm₁_U (notMem_empty _)
    have hfeq : c (idx (2 * N)) = c (idx (2 * N + 1)) := by
      rw [← hm₀_ell, ← hm₁_ell, ← hmatch m₀, ← hmatch m₁, h0', h1']
    have hc0 : c (idx (2 * N)) = true := by
      have h1 := hcol (2 * N); simp only [target, hkD, ↓reduceDIte] at h1; simpa using h1
    have hc1 : c (idx (2 * N + 1)) = false := by
      have h1 := hcol (2 * N + 1); simp only [target, hkD, ↓reduceDIte] at h1; simpa using h1
    rw [hc0, hc1] at hfeq
    exact absurd hfeq (by decide)

/-! ### Lemma 6 (`family`): the zero-dimensional Polish test family -/

/-- The zero-dimensional Polish parameter space `Λ := (ℕ → ℕ) × ℕ`. -/
abbrev TestIndex := (ℕ → ℕ) × ℕ

/-- `TestIndex` is a Polish space. -/
instance instPolishSpaceTestIndex : PolishSpace TestIndex := ⟨⟩

/-- `TestIndex` is totally disconnected. -/
instance instTotallyDisconnectedSpaceTestIndex : TotallyDisconnectedSpace TestIndex :=
  inferInstance

/-- **Lemma 6 (`family`)** of Rodrigues: given `M₀ ⊆ K` from Proposition 4, there exist jointly
continuous embeddings `h_λ : Cantor → K` and continuous discrete label maps `ℓ_λ : ℕ → ℕ`
parametrized by the zero-dimensional Polish space `TestIndex := (ℕ → ℕ) × ℕ` satisfying (1)–(2). -/
theorem exists_test_family {M₀ : Set K} (hM₀ : AnalyticSet M₀)
    (hDyad : ∀ (x : Cantor) (q : DyadicPt),
      openChart (x, ⟨q.val, q.property.1, q.property.2.1⟩) ∈ M₀)
    (hMix : ∀ (F : Finset ℕ) (c : ℕ → Bool),
      (∃ m ∉ F, c m = false) → (∃ n ∉ F, c n = true) →
      ∃ k ∈ M₀, (∀ i ∈ F, k ≠ markedPt i) ∧
        k ∈ closure {x : K | ∃ m ∉ F, c m = false ∧ markedPt m = x} ∧
        k ∈ closure {x : K | ∃ n ∉ F, c n = true ∧ markedPt n = x}) :
    ∃ (h : TestIndex → Cantor → K) (ℓ : TestIndex → ℕ → ℕ),
      Continuous (fun q : TestIndex × Cantor ↦ h q.1 q.2) ∧
      (∀ m : ℕ, Continuous (fun lam : TestIndex ↦ ℓ lam m)) ∧
      (∀ lam : TestIndex, IsEmbedding (h lam) ∧
        range (h lam) ⊆ M₀ ∧
        (h lam) ⁻¹' D = BSet 0 ∧
        ∀ m : ℕ, h lam (bPt 0 m) = markedPt (ℓ lam m)) ∧
      (∀ (F : Finset ℕ) (c : ℕ → Bool),
        (∃ m ∉ F, c m = false) → (∃ n ∉ F, c n = true) →
        {lam : TestIndex | (∀ m, ℓ lam m ∉ F) ∧
          ∀ (f : ZSpace → Bool), Continuous f → ¬(∀ m, f (ePt m) = c (ℓ lam m))}.Infinite) := by
  have hne : (GoodTestParam M₀).Nonempty := by
    obtain ⟨p, hp, _⟩ := exists_goodTestParam_for_coloring hMix ∅ (fun n ↦ decide (n ≠ 0))
      ⟨0, Finset.notMem_empty 0, rfl⟩ ⟨1, Finset.notMem_empty 1, rfl⟩
    exact ⟨p, hp⟩
  have hAna : AnalyticSet (GoodTestParam M₀) := analyticSet_goodTestParam hM₀
  obtain ⟨β, _, _, fβ, hfβ_cont, hfβ_range⟩ :=
    analyticSet_iff_exists_polishSpace_range.mp hAna
  have hβ_ne : Nonempty β := by
    obtain ⟨p, hp⟩ := hne
    obtain ⟨b, _⟩ := hfβ_range.symm ▸ hp
    exact ⟨b⟩
  obtain ⟨sβ, hsβ_cont, hsβ_surj⟩ := PolishSpace.exists_nat_nat_continuous_surjective β
  let g : (ℕ → ℕ) → TestParam := fβ ∘ sβ
  have hg_cont : Continuous g := hfβ_cont.comp hsβ_cont
  have hg_range : range g = GoodTestParam M₀ := by
    rw [range_comp, hsβ_surj.range_eq, image_univ, hfβ_range]
  have hgood : ∀ lam : TestIndex, g lam.1 ∈ GoodTestParam M₀ := fun lam ↦
    hg_range ▸ mem_range_self lam.1
  refine ⟨fun lam x ↦ evalTestMap (g lam.1) x, fun lam m ↦ pEll (g lam.1) m, ?_, ?_, ?_, ?_⟩
  · exact continuous_evalTestMap_comp (hg_cont.comp continuous_fst) hgood
  · intro m
    have hpEll_m : Continuous (fun p : TestParam ↦ pEll p m) :=
      (continuous_apply m).comp (continuous_snd.comp (continuous_snd.comp
        (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_snd)))))
    exact hpEll_m.comp (hg_cont.comp continuous_fst)
  · intro lam
    have hcont_lam : Continuous (evalTestMap (g lam.1)) :=
      (continuous_evalTestMap_comp (hg_cont.comp continuous_fst) hgood).comp
        (continuous_const.prodMk continuous_id)
    have hinj_lam : Function.Injective (evalTestMap (g lam.1)) :=
      evalTestMap_injective (hgood lam)
    refine ⟨(hcont_lam.isClosedEmbedding hinj_lam).isEmbedding,
      fun _ ⟨x, hx⟩ ↦ hx ▸ evalTestMap_range_subset hDyad (hgood lam) x,
      evalTestMap_preimage_D (hgood lam),
      (hgood lam).2.2.2.2.2.2.1⟩
  · intro F c h0 h1
    obtain ⟨p, hpGood, hpNotF, hpNoF⟩ := exists_goodTestParam_for_coloring hMix F c h0 h1
    obtain ⟨a, ha⟩ := hg_range.symm ▸ hpGood
    have hinj : Function.Injective (fun k : ℕ ↦ ((a, k) : TestIndex)) :=
      fun _ _ hEq ↦ congrArg Prod.snd hEq
    refine Set.infinite_of_injective_forall_mem hinj fun k ↦ ?_
    simp only [mem_ofPred_eq, ha]
    exact ⟨hpNotF, hpNoF⟩

end TopologyByExample.PolishBiconnectedVL

end

end _Consolidated_002
