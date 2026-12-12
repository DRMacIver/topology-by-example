/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0607.Matching
public import Mathlib.Analysis.Real.OfDigits
public import Mathlib.Order.Interval.Set.IsoIoo

/-!
# Binary expansion and the split interval

The two representations of a dyadic give adjacent points of the lexicographic Cantor set.
All other double fibres of the evaluation map arise from splitting the bases in `Y`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

variable {Y : Set Cantor}

/-- A strictly increasing parametrization of the open unit interval by the real line. -/
def scale (x : ℝ) : ℝ := ((orderIsoIooNegOneOne ℝ x : ℝ) + 1) / 2

theorem scale_mem (x : ℝ) : scale x ∈ Ioo (0 : ℝ) 1 := by
  obtain ⟨hx, hx'⟩ := (orderIsoIooNegOneOne ℝ x).property
  unfold scale
  constructor <;> linarith

theorem scale_mono : StrictMono scale := by
  intro x y h
  have : (orderIsoIooNegOneOne ℝ x : ℝ) < (orderIsoIooNegOneOne ℝ y : ℝ) :=
    (orderIsoIooNegOneOne ℝ).strictMono h
  unfold scale
  linarith

theorem scale_onto {v : ℝ} (hv : v ∈ Ioo (0 : ℝ) 1) : ∃ x, scale x = v := by
  let t : Ioo (-1 : ℝ) 1 := ⟨2 * v - 1, by
    obtain ⟨h, h'⟩ := hv
    constructor <;> linarith⟩
  refine ⟨(orderIsoIooNegOneOne ℝ).symm t, ?_⟩
  rw [scale, OrderIso.apply_symm_apply]
  change (2 * v - 1 + 1) / 2 = v
  ring

/-- Binary evaluation, allowing both expansions of dyadics. -/
def value (x : Cantor) : ℝ := Real.ofDigits (fun i ↦ finTwoEquiv.symm (x i))

theorem value_mem (x : Cantor) : value x ∈ Icc (0 : ℝ) 1 :=
  ⟨Real.ofDigits_nonneg _, Real.ofDigits_le_one _⟩

theorem value_zero : value (fun _ ↦ false) = 0 := by
  unfold value Real.ofDigits Real.ofDigitsTerm
  simp [show finTwoEquiv.symm false = 0 from rfl]

theorem value_one : value (fun _ ↦ true) = 1 := Real.ofDigits_const_last_eq_one 1

theorem value_eq_zero {x : Cantor} (h : value x = 0) : x = fun _ ↦ false := by
  funext i
  cases hx : x i
  · rfl
  · have hp : 0 < value x := by
      apply Real.summable_ofDigitsTerm.tsum_pos (fun _ ↦ Real.ofDigitsTerm_nonneg) i
      simp only [Real.ofDigitsTerm, hx, show finTwoEquiv.symm true = 1 from rfl]
      norm_num
    exact absurd h hp.ne'

theorem value_eq_one {x : Cantor} (h : value x = 1) : x = fun _ ↦ true := by
  funext i
  cases hx : x i
  · have hp : value x < value (fun _ ↦ true) := by
      refine Summable.tsum_lt_tsum (i := i) ?_ ?_ Real.summable_ofDigitsTerm
        Real.summable_ofDigitsTerm
      · intro k
        simp only [Real.ofDigitsTerm]
        exact mul_le_mul_of_nonneg_right (by cases x k <;> norm_num [finTwoEquiv])
          (by positivity)
      · simp only [Real.ofDigitsTerm, hx, show finTwoEquiv.symm true = 1 from rfl,
          show finTwoEquiv.symm false = 0 from rfl]
        norm_num
    exact absurd (h.trans value_one.symm) hp.ne
  · rfl

theorem value_onto {v : ℝ} (hv : v ∈ Icc (0 : ℝ) 1) : ∃ x, value x = v := by
  obtain ⟨f, -, hf⟩ := Real.ofDigits_SurjOn (b := 2) (by decide) hv
  exact ⟨fun n ↦ finTwoEquiv (f n), by simpa [value] using hf⟩

private theorem value_compare {x y : Cantor} {n : ℕ}
    (h : ∀ i < n, x i = y i) (hx : x n = false) (hy : y n = true) :
    value y - value x = (2 ^ (n + 1) : ℝ)⁻¹ *
      (1 + value (fun i ↦ y (i + (n + 1))) - value (fun i ↦ x (i + (n + 1)))) := by
  unfold value
  rw [Real.ofDigits_eq_sum_add_ofDigits (fun i ↦ finTwoEquiv.symm (y i)) (n + 1),
    Real.ofDigits_eq_sum_add_ofDigits (fun i ↦ finTwoEquiv.symm (x i)) (n + 1),
    Finset.sum_range_succ, Finset.sum_range_succ]
  have he : ∑ i ∈ Finset.range n, Real.ofDigitsTerm (fun i ↦ finTwoEquiv.symm (y i)) i =
      ∑ i ∈ Finset.range n, Real.ofDigitsTerm (fun i ↦ finTwoEquiv.symm (x i)) i := by
    refine Finset.sum_congr rfl fun i hi ↦ ?_
    rw [Real.ofDigitsTerm, Real.ofDigitsTerm, h i (Finset.mem_range.mp hi)]
  rw [he]
  norm_num [Real.ofDigitsTerm, hx, hy, show finTwoEquiv.symm true = 1 from rfl,
    show finTwoEquiv.symm false = 0 from rfl]
  ring

theorem value_le {x y : Cantor} (h : LexLt x y) : value x ≤ value y := by
  obtain ⟨n, hn, hx, hy⟩ := h
  rw [← sub_nonneg, value_compare hn hx hy]
  refine mul_nonneg (by positivity) (sub_nonneg.mpr ?_)
  exact (value_mem _).2.trans (le_add_of_nonneg_right (value_mem _).1)

theorem tail_eq_iff {x : Cantor} {b : Bool} :
    TailEq x (fun _ ↦ b) ↔ ∃ n, ∀ i, n ≤ i → x i = b := by
  constructor
  · rintro ⟨n, _, hn⟩
    exact ⟨n, fun i hi ↦ by simpa [Nat.add_sub_of_le hi] using hn (i - n)⟩
  · rintro ⟨n, hn⟩
    exact ⟨n, 0, fun i ↦ hn _ (Nat.le_add_right _ _)⟩

theorem not_both {x : Cantor} (h : x ∈ evZero) : x ∉ evOne := by
  intro h'
  obtain ⟨i, hi⟩ := tail_eq_iff.mp (show TailEq x (fun _ ↦ false) from h)
  obtain ⟨j, hj⟩ := tail_eq_iff.mp (show TailEq x (fun _ ↦ true) from h')
  exact Bool.false_ne_true ((hi (max i j) (le_max_left _ _)).symm.trans
    (hj _ (le_max_right _ _)))

/-- Equality between different expansions forces the adjacent nonterminating and terminating
representations. -/
theorem tails_of_equal {x y : Cantor} (h : LexLt x y) (he : value x = value y) :
    x ∈ evOne ∧ y ∈ evZero := by
  obtain ⟨n, hn, hx, hy⟩ := h
  let a := fun i ↦ x (i + (n + 1))
  let b := fun i ↦ y (i + (n + 1))
  have hc : 1 + value b - value a = 0 :=
    (mul_eq_zero.mp ((value_compare hn hx hy).symm.trans (sub_eq_zero.mpr he.symm))).resolve_left
      (by positivity)
  have ha := value_eq_one (x := a) (by linarith [(value_mem a).2, (value_mem b).1])
  have hb := value_eq_zero (x := b) (by linarith [(value_mem a).2, (value_mem b).1])
  exact ⟨⟨n + 1, 0, fun k ↦ by simpa [a, add_comm] using congrFun ha k⟩,
    ⟨n + 1, 0, fun k ↦ by simpa [b, add_comm] using congrFun hb k⟩⟩

private theorem next_expansion {x : Cantor} (hx : x ∈ evOne) (hv : value x < 1) :
    ∃ y, LexLt x y ∧ value x = value y := by
  obtain ⟨m, hm⟩ := tail_eq_iff.mp (show TailEq x (fun _ ↦ true) from hx)
  have hex : ∃ i, x i = false := by
    by_contra! h
    have he : x = fun _ ↦ true := funext fun i ↦ by simpa using h i
    exact hv.ne (he ▸ value_one)
  obtain ⟨i, hi⟩ := hex
  have him : i ≤ m := by
    by_contra! h
    exact Bool.false_ne_true (hi.symm.trans (hm _ h.le))
  let n := Nat.findGreatest (fun k ↦ x k = false) m
  have hx' : x n = false := Nat.findGreatest_spec (P := fun k ↦ x k = false) him hi
  let y : Cantor := fun k ↦ if k < n then x k else decide (k = n)
  have h : ∀ k < n, x k = y k := fun k hk ↦ by simp [y, hk]
  have hy : y n = true := by simp [y]
  have ha : (fun k ↦ x (k + (n + 1))) = (fun _ ↦ true) := by
    funext k
    by_cases hk : k + (n + 1) ≤ m
    · have hne := Nat.findGreatest_is_greatest (P := fun k ↦ x k = false)
        (show n < k + (n + 1) by omega) hk
      simpa using hne
    · exact hm _ (by omega)
  have hb : (fun k ↦ y (k + (n + 1))) = (fun _ ↦ false) := by
    funext k
    simp [y, show ¬k + (n + 1) < n by omega, show k + (n + 1) ≠ n by omega]
  refine ⟨y, ⟨n, h, hx', hy⟩, Eq.symm (sub_eq_zero.mp ?_)⟩
  rw [value_compare h hx' hy, ha, hb, value_zero, value_one]
  ring

theorem no_tail (hY : NoEventuallyConst Y) {x : Cantor} (hx : x ∈ Y) (b : Bool) :
    ¬ TailEq x (fun _ ↦ b) := by
  intro h
  obtain ⟨m, hm⟩ := tail_eq_iff.mp h
  obtain ⟨n, hn, hv⟩ := hY x hx (!b) m
  have := (hm n hn).symm.trans hv
  cases b <;> contradiction

/-- The order of the split Cantor set. -/
def Before (p q : Space Y) : Prop :=
  LexLt (base p) (base q) ∨ base p = base q ∧ side p = false ∧ side q = true

/-- The projection onto the unit interval. -/
def proj (p : Space Y) : ℝ := value (base p)

theorem proj_mem (p : Space Y) : proj p ∈ Icc (0 : ℝ) 1 := value_mem _

theorem before_cases (p q : Space Y) : p = q ∨ Before p q ∨ Before q p := by
  rcases lexLt_trichotomy (base p) (base q) with h | h | h
  · by_cases hs : side p = side q
    · left
      exact (mk_base_side p).symm.trans (by rw [h, hs, mk_base_side])
    · right
      unfold Before
      cases hp : side p <;> cases hq : side q <;> simp_all
  · exact Or.inr (Or.inl (Or.inl h))
  · exact Or.inr (Or.inr (Or.inl h))

theorem Before.compare {p q : Space Y} (h : Before p q) (hY : NoEventuallyConst Y) :
    proj p < proj q ∨ (proj p = proj q ∧ p ∉ right Y ∧ q ∈ right Y) := by
  rcases h with h | ⟨h, hp, hq⟩
  · rcases (value_le h).eq_or_lt with he | ht
    · obtain ⟨ha, hb⟩ := tails_of_equal h he
      have hn : base q ∉ Y := fun hy ↦ no_tail hY hy false hb
      exact Or.inr ⟨he, fun hr ↦ hr.2 ha, by simp [side, hn], not_both hb⟩
    · exact Or.inl ht
  · have hy : base p ∈ Y := by
      by_contra hn
      simp [side, hn] at hp
    exact Or.inr ⟨congrArg value h, fun hr ↦ Bool.false_ne_true (hp.symm.trans hr.1),
      hq, no_tail hY (h ▸ hy) true⟩

theorem before_iff (hY : NoEventuallyConst Y) {p q : Space Y} :
    Before p q ↔ proj p < proj q ∨ (proj p = proj q ∧ p ∉ right Y ∧ q ∈ right Y) := by
  refine ⟨fun h ↦ h.compare hY, fun h ↦ ?_⟩
  rcases before_cases p q with rfl | h' | h'
  · simp at h
  · exact h'
  · rcases h'.compare hY with hl | ⟨he, hn, _⟩
    · exact (hl.not_ge (h.elim le_of_lt fun he ↦ he.1.le)).elim
    · exact (hn ((h.resolve_left he.symm.not_lt).2.2)).elim

theorem proj_zero_iff (hY : NoEventuallyConst Y) {p : Space Y} :
    proj p = 0 ↔ p = first Y := by
  constructor
  · intro h
    have he := value_eq_zero h
    have hn : base p ∉ Y := fun hy ↦ no_tail hY hy false (he ▸ TailEq.refl _)
    exact (mk_base_side p).symm.trans
      ((mk_eq_mk_of_not_mem hn _ true).trans (by rw [he]; rfl))
  · rintro rfl
    exact value_zero

theorem right_exists (v : ℝ) (hv : v ∈ Ioo (0 : ℝ) 1) :
    ∃ p : Space Y, proj p = v ∧ p ∈ right Y := by
  obtain ⟨x, hx⟩ := value_onto (Ioo_subset_Icc_self hv)
  by_cases h : x ∈ evOne
  · obtain ⟨y, hxy, he⟩ := next_expansion h (hx.trans_lt hv.2)
    exact ⟨mk y true, he.symm.trans hx, side_true _, not_both (tails_of_equal hxy he).2⟩
  · exact ⟨mk x true, hx, side_true _, h⟩

theorem below_open (q : Space Y) : IsOpen {p | Before p q} := by
  by_cases h : base q ∈ Y ∧ side q = true
  · let v : Y := ⟨base q, h.1⟩
    have he : {p | Before p q} = (fun p ↦ coord p v) ⁻¹' {false} := by
      ext p
      change Before p q ↔ coord p v = false
      rcases lexLt_trichotomy (base p) (base q) with he | hl | hl
      · rw [coord_self_eq_side (show v.val = base p from he.symm)]
        simp [Before, he, lexLt_irrefl, h.2]
      · rw [coord_eq (show v.val ≠ base p from (lexLt_iff_firstDiff.mp hl).1.symm)]
        exact iff_of_true (Or.inl hl) (lexB_eq_false.mpr (lexLt_asymm hl))
      · have hn : base q ≠ base p := (lexLt_iff_firstDiff.mp hl).1
        rw [coord_eq (show v.val ≠ base p from hn), lexB_eq_true.mpr hl]
        simp [Before, lexLt_asymm hl, hn.symm]
    rw [he]
    exact (isOpen_discrete _).preimage (continuous_coord _)
  · have he : {p | Before p q} = base ⁻¹' {x | LexLt x (base q)} := by
      ext p
      refine ⟨?_, Or.inl⟩
      rintro (hp | ⟨he, hp, hq⟩)
      · exact hp
      · have hn : base p ∉ Y := fun hy ↦ h ⟨he ▸ hy, hq⟩
        simp [side, hn] at hp
    rw [he]
    exact (isOpen_lexLt_left _).preimage continuous_base

theorem above_open (p : Space Y) : IsOpen {q | Before p q} := by
  by_cases h : side p = false
  · have hy : base p ∈ Y := by
      by_contra hn
      simp [side, hn] at h
    let v : Y := ⟨base p, hy⟩
    have he : {q | Before p q} = (fun q ↦ coord q v) ⁻¹' {true} := by
      ext q
      change Before p q ↔ coord q v = true
      by_cases he : base p = base q
      · rw [coord_self_eq_side (show v.val = base q from he)]
        simp [Before, he, lexLt_irrefl, h]
      · rw [coord_eq (show v.val ≠ base q from he), lexB_eq_true]
        simp [Before, he, v]
    rw [he]
    exact (isOpen_discrete _).preimage (continuous_coord _)
  · have he : {q | Before p q} = base ⁻¹' {x | LexLt (base p) x} := by
      ext q
      simp [Before, h]
    rw [he]
    exact (isOpen_lexLt_right _).preimage continuous_base

end TopologyByExample.OpenProblems.Solutions.TbeOp0607
