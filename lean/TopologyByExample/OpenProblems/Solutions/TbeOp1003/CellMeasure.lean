/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.Gadget
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Measure of periodic unions of cells

For a cell width `w > 0` and a predicate `P` on the integers of period `Q`, the set
`cellSet w P` is a union of half-open cells `[c w, (c + 1) w)` whose pattern repeats every `Q`
cells, so its density is `A / Q`, where `A` counts the integers `c ∈ [0, Q)` with `P c`. The main
result, `volume_Ioo_inter_cellSet_le`, bounds the measure of its part inside an interval
`(a, b)` by `A / Q * (b - a + 3 Q w)`: the interval meets at most `(b - a) / w + 2` cells, which
are covered by `⌊L / Q⌋ + 1` windows of `Q` consecutive cells, each containing exactly `A` cells
of the union.

The counting is done by `card_filter_Ico_le`, which bounds the number of integers satisfying a
periodic predicate in an integer interval.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003


/-- A predicate on the integers of period `Q` takes the same value at `c` and at `c % Q`. -/
theorem periodic_iff_emod {Q : ℕ} (P : ℤ → Prop) (hP : ∀ c : ℤ, P (c + Q) ↔ P c) (c : ℤ) :
    P c ↔ P (c % Q) := by
  have key : ∀ (d : ℤ) (k : ℤ), P (d + Q * k) ↔ P d := by
    intro d k
    induction k using Int.induction_on with
    | zero => simp
    | succ k ih => rw [mul_add, mul_one, ← add_assoc, hP, ih]
    | pred k ih =>
      rw [← ih, ← hP (d + Q * (-(k : ℤ) - 1))]
      have : d + Q * (-(k : ℤ) - 1) + Q = d + Q * -(k : ℤ) := by ring
      rw [this]
  rw [← key (c % Q) (c / Q), Int.emod_add_mul_ediv]

/-- A window of `Q` consecutive integers contains as many integers satisfying a `Q`-periodic
predicate as `[0, Q)` does. -/
theorem card_filter_Ico_window {Q : ℕ} (hQ : 0 < Q) (P : ℤ → Prop) [DecidablePred P]
    (hP : ∀ c : ℤ, P (c + Q) ↔ P c) (n : ℤ) :
    ((Finset.Ico n (n + Q)).filter P).card =
      ((Finset.range Q).filter (fun c : ℕ => P (c : ℤ))).card := by
  have hQ' : (0 : ℤ) < Q := by exact_mod_cast hQ
  refine Finset.card_nbij' (fun c => (c % Q).toNat) (fun m => n + ((m - n) % Q)) ?_ ?_ ?_ ?_
  · intro c hc
    simp only [Finset.coe_filter, Finset.mem_Ico, Set.mem_ofPred_eq, Finset.mem_range] at hc ⊢
    have h0 := Int.emod_nonneg c hQ'.ne'
    have h1 := Int.emod_lt_of_pos c hQ'
    refine ⟨by omega, ?_⟩
    rw [Int.toNat_of_nonneg h0, ← periodic_iff_emod P hP]; exact hc.2
  · intro m hm
    simp only [Finset.coe_filter, Finset.mem_Ico, Set.mem_ofPred_eq, Finset.mem_range] at hm ⊢
    have h0 := Int.emod_nonneg ((m : ℤ) - n) hQ'.ne'
    have h1 := Int.emod_lt_of_pos ((m : ℤ) - n) hQ'
    refine ⟨⟨by omega, by omega⟩, ?_⟩
    rw [periodic_iff_emod P hP, Int.add_emod, Int.emod_emod_of_dvd _ (dvd_refl _),
      ← Int.add_emod, add_sub_cancel, Int.emod_eq_of_lt (by omega) (by omega)]
    exact hm.2
  · intro c hc
    simp only [Finset.coe_filter, Finset.mem_Ico, Set.mem_ofPred_eq] at hc
    have h0 := Int.emod_nonneg c hQ'.ne'
    simp only [Int.toNat_of_nonneg h0]
    rw [Int.sub_emod, Int.emod_emod_of_dvd _ (dvd_refl _), ← Int.sub_emod,
      Int.emod_eq_of_lt (by omega) (by omega)]
    ring
  · intro m hm
    simp only [Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq] at hm
    have h0 := Int.emod_nonneg ((m : ℤ) - n) hQ'.ne'
    have h1 := Int.emod_lt_of_pos ((m : ℤ) - n) hQ'
    simp only
    rw [Int.add_emod, Int.emod_emod_of_dvd _ (dvd_refl _), ← Int.add_emod, add_sub_cancel,
      Int.emod_eq_of_lt (by omega) (by omega)]
    simp

/-- An integer interval of length `m * Q` contains `m` times as many integers satisfying a
`Q`-periodic predicate as `[0, Q)` does. -/
theorem card_filter_Ico_mul {Q : ℕ} (hQ : 0 < Q) (P : ℤ → Prop) [DecidablePred P]
    (hP : ∀ c : ℤ, P (c + Q) ↔ P c) (n : ℤ) (m : ℕ) :
    ((Finset.Ico n (n + m * Q)).filter P).card =
      m * ((Finset.range Q).filter (fun c : ℕ => P (c : ℤ))).card := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hQ' : (0 : ℤ) ≤ Q := by positivity
    have hm : (0 : ℤ) ≤ m * Q := by positivity
    have hsplit : Finset.Ico n (n + ((m + 1 : ℕ) : ℤ) * Q) =
        Finset.Ico n (n + m * Q) ∪ Finset.Ico (n + m * Q) (n + m * Q + Q) := by
      rw [Finset.Ico_union_Ico_eq_Ico (by omega) (by omega)]; push_cast; ring_nf
    rw [hsplit, Finset.filter_union, Finset.card_union_of_disjoint
      (Finset.disjoint_filter_filter (Finset.Ico_disjoint_Ico_consecutive _ _ _)), ih,
      card_filter_Ico_window hQ P hP]
    ring

/-- An integer interval of length `L` contains at most `(L / Q + 1)` times as many integers
satisfying a `Q`-periodic predicate as `[0, Q)` does. -/
theorem card_filter_Ico_le {Q : ℕ} (hQ : 0 < Q) (P : ℤ → Prop) [DecidablePred P]
    (hP : ∀ c : ℤ, P (c + Q) ↔ P c) (n : ℤ) (L : ℕ) :
    ((Finset.Ico n (n + L)).filter P).card ≤
      (L / Q + 1) * ((Finset.range Q).filter (fun c : ℕ => P (c : ℤ))).card := by
  rw [← card_filter_Ico_mul hQ P hP n]
  refine Finset.card_le_card (Finset.filter_subset_filter _ (Finset.Ico_subset_Ico le_rfl ?_))
  have : L < (L / Q + 1) * Q := by
    rw [add_mul, one_mul]; exact Nat.lt_div_mul_add hQ
  have : (L : ℤ) < ((L / Q + 1 : ℕ) : ℤ) * Q := by exact_mod_cast this
  omega

/-- The part of a periodic union of cells inside an interval `(a, b)` has measure at most the
density of the cells times `b - a + 3 Q w`. -/
theorem volume_Ioo_inter_cellSet_le {w : ℝ} (hw : 0 < w) {Q : ℕ} (hQ : 0 < Q) (P : ℤ → Prop)
    [DecidablePred P] (hP : ∀ c : ℤ, P (c + Q) ↔ P c) {a b : ℝ} (hab : a ≤ b) :
    volume (Ioo a b ∩ cellSet w P) ≤
      ENNReal.ofReal ((((Finset.range Q).filter (fun c : ℕ => P (c : ℤ))).card : ℝ) / Q *
        (b - a + 3 * Q * w)) := by
  set A := ((Finset.range Q).filter (fun c : ℕ => P (c : ℤ))).card
  set n : ℤ := ⌊a / w⌋
  set L : ℕ := (⌊b / w⌋ - ⌊a / w⌋ + 1).toNat
  set S := (Finset.Ico n (n + L)).filter P
  have hfl : ⌊a / w⌋ ≤ ⌊b / w⌋ := Int.floor_mono (div_le_div_of_nonneg_right hab hw.le)
  have hL : (L : ℤ) = ⌊b / w⌋ - ⌊a / w⌋ + 1 := Int.toNat_of_nonneg (by omega)
  have hsub : Ioo a b ∩ cellSet w P ⊆ ⋃ c ∈ S, Ico (c * w) ((c + 1) * w) := by
    rintro x ⟨⟨hax, hxb⟩, hx⟩
    simp only [cellSet, mem_iUnion] at hx
    obtain ⟨c, hc, hcx, hxc⟩ := hx
    simp only [mem_iUnion]
    refine ⟨c, ?_, hcx, hxc⟩
    simp only [S, Finset.mem_filter, Finset.mem_Ico]
    refine ⟨⟨?_, ?_⟩, hc⟩
    · have h1 : a / w < c + 1 := by rw [div_lt_iff₀ hw]; linarith
      have h2 : (⌊a / w⌋ : ℝ) < c + 1 := lt_of_le_of_lt (Int.floor_le _) h1
      have h3 : ⌊a / w⌋ < c + 1 := by exact_mod_cast h2
      omega
    · have h1 : (c : ℝ) ≤ b / w := by rw [le_div_iff₀ hw]; linarith
      have h3 : c ≤ ⌊b / w⌋ := Int.le_floor.mpr h1
      omega
  have hcard : S.card ≤ (L / Q + 1) * A := card_filter_Ico_le hQ P hP n L
  have hvol : volume (Ioo a b ∩ cellSet w P) ≤ ENNReal.ofReal ((S.card : ℝ) * w) := by
    calc volume (Ioo a b ∩ cellSet w P)
        ≤ volume (⋃ c ∈ S, Ico ((c : ℝ) * w) ((c + 1) * w)) := measure_mono hsub
      _ ≤ ∑ c ∈ S, volume (Ico ((c : ℝ) * w) ((c + 1) * w)) := measure_biUnion_finset_le _ _
      _ = ∑ _c ∈ S, ENNReal.ofReal w := by
          refine Finset.sum_congr rfl fun c _ => ?_
          rw [Real.volume_Ico]; congr 1; ring
      _ = ENNReal.ofReal ((S.card : ℝ) * w) := by
          rw [Finset.sum_const, nsmul_eq_mul, ENNReal.ofReal_mul (by positivity),
            ENNReal.ofReal_natCast]
  refine hvol.trans (ENNReal.ofReal_le_ofReal ?_)
  set K := L / Q
  have hQr : (0 : ℝ) < Q := by exact_mod_cast hQ
  have hQ1 : (1 : ℝ) ≤ Q := by exact_mod_cast hQ
  have hKQ : (K : ℝ) * Q ≤ L := by exact_mod_cast Nat.div_mul_le_self L Q
  have hcardr : (S.card : ℝ) ≤ (K + 1) * A := by exact_mod_cast hcard
  have hLr : (L : ℝ) = ⌊b / w⌋ - ⌊a / w⌋ + 1 := by exact_mod_cast hL
  have hfb : (⌊b / w⌋ : ℝ) ≤ b / w := Int.floor_le _
  have hfa : a / w < ⌊a / w⌋ + 1 := Int.lt_floor_add_one _
  have hLw : (L : ℝ) * w ≤ b - a + 2 * w := by
    have : (L : ℝ) ≤ b / w - a / w + 2 := by linarith
    have h := mul_le_mul_of_nonneg_right this hw.le
    have e : (b / w - a / w + 2) * w = b - a + 2 * w := by field_simp
    linarith
  have hA : (0 : ℝ) ≤ A := Nat.cast_nonneg _
  rw [div_mul_eq_mul_div, le_div_iff₀ hQr]
  have h1 : (S.card : ℝ) * w * Q ≤ (K + 1) * A * w * Q := by
    have := mul_le_mul_of_nonneg_right hcardr (by positivity : (0 : ℝ) ≤ w * Q)
    linarith
  have h2 : ((K : ℝ) * Q + Q) * w ≤ b - a + 3 * Q * w := by nlinarith
  have h3 : (K + 1 : ℝ) * A * w * Q = A * (((K : ℝ) * Q + Q) * w) := by ring
  have h4 := mul_le_mul_of_nonneg_left h2 hA
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
