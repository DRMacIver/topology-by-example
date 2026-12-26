/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Narrow
public import TopologyByExample.Forcing.PartitionTight.Arithmetic
public import TopologyByExample.Forcing.RandomGuess.Points
public import TopologyByExample.Forcing.RandomGuess.Bits
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import TopologyByExample.Forcing.RandomGuess.Weight
import Mathlib.Data.Set.Finite.List

/-!
# Large sets of numbers given by a random point

Let `y` be a point of the Cantor space. Its bits are divided into blocks, one for each place `j` and
each number `a`, and we consider the numbers `a < Num.P j` whose block at the place `j` is zero. The
length of the blocks is chosen such that this set is a small part of `Num.P j`, but large in
comparison with narrow widths. If `y` is random over a countable family of sets of natural numbers,
then almost all of these sets are disjoint from the values of a narrow slalom in the family, and
they contain about the expected part of each large set in the family.

* `Zero`: the block is zero.
* `Random.eventually_not_zero`: slaloms.
* `Many`, `Random.many_step`: large sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.TrivialMiller

open MeasureTheory PartitionTight Filter Encodable FairBits RandomGuess CreatureQSet MeasuredQSet
open scoped ENNReal

/-! ### Blocks -/

/-- The length of the blocks at the place `j`. -/
@[expose] def len (j : ℕ) : ℕ := Num.k j / (j + 1)

/-- The place of the bit `i` of the block of `a` at the place `j`. -/
@[expose] def pos (j a i : ℕ) : ℕ := Nat.pair (Nat.pair j a) i

/-- The block of `a` at the place `j` is zero. -/
@[expose] def Zero (y : ℕ → Bool) (j a : ℕ) : Prop := ∀ i < len j, y (pos j a i) = false

/-- A bound for the places of the bits of all blocks at the place `j`. -/
@[expose] def bound (j : ℕ) : ℕ := pos j (Num.P j) (len j) + 1

/-- The point with a given initial segment and value `false` elsewhere. -/
@[expose] def ext (s : Str) (i : ℕ) : Bool := s.getD i false

variable {y : ℕ → Bool} {j a b c : ℕ}

theorem pos_lt_bound {i : ℕ} (ha : a < Num.P j) (hi : i < len j) : pos j a i < bound j :=
  Nat.lt_succ_of_lt ((Nat.pair_lt_pair_left _ (Nat.pair_lt_pair_right _ ha)).trans
    (Nat.pair_lt_pair_right _ hi))

theorem le_bound (j : ℕ) : j ≤ bound j :=
  ((Nat.left_le_pair _ _).trans (Nat.left_le_pair _ _)).trans (Nat.le_succ _)

theorem zero_ext_seg (ha : a < Num.P j) : Zero (ext (seg y (bound j))) j a ↔ Zero y j a := by
  refine forall₂_congr fun i hi ↦ ?_
  have := pos_lt_bound ha hi
  simp [ext, seg, this]

theorem measurableSet_zero (j a : ℕ) : MeasurableSet {y | Zero y j a} := by
  have : {y | Zero y j a} = ⋂ i, ⋂ _ : i < len j, {y : ℕ → Bool | y (pos j a i) = false} := by
    ext; simp [Zero]
  rw [this]
  exact .iInter fun i ↦ .iInter fun _ ↦
    (measurable_pi_apply (X := fun _ : ℕ ↦ Bool) _) (measurableSet_singleton false)

private theorem pos_inj {a b i i' : ℕ} : pos j a i = pos j b i' ↔ a = b ∧ i = i' := by
  simp [pos, Nat.pair_eq_pair]

/-- The probability that a block is zero. -/
theorem bits_zero (j a : ℕ) : bits.real {y | Zero y j a} = 2⁻¹ ^ len j := by
  have h := bits_values ((Finset.range (len j)).image (pos j a)) fun _ ↦ false
  rw [Finset.card_image_of_injective _ fun i i' h ↦ (pos_inj.mp h).2, Finset.card_range] at h
  rw [← h]
  congr 1
  ext
  simp [Zero]

/-- Different blocks are independent. -/
theorem bits_zero_inter (hab : a ≠ b) :
    bits.real ({y | Zero y j a} ∩ {y | Zero y j b}) = 2⁻¹ ^ len j * 2⁻¹ ^ len j := by
  have h := bits_values ((Finset.range (len j)).image (pos j a) ∪
    (Finset.range (len j)).image (pos j b)) fun _ ↦ false
  rw [Finset.card_union_of_disjoint, Finset.card_image_of_injective _ fun i i' h ↦ (pos_inj.mp h).2,
    Finset.card_image_of_injective _ fun i i' h ↦ (pos_inj.mp h).2, Finset.card_range,
    pow_add] at h
  · rw [← h]
    congr 1
    ext y
    simp only [Set.mem_inter_iff, Set.mem_ofPred_eq, Zero, Finset.mem_union, Finset.mem_image,
      Finset.mem_range]
    constructor
    · rintro ⟨h1, h2⟩ _ (⟨i, hi, rfl⟩ | ⟨i, hi, rfl⟩)
      exacts [h1 i hi, h2 i hi]
    · exact fun h ↦ ⟨fun i hi ↦ h _ (.inl ⟨i, hi, rfl⟩), fun i hi ↦ h _ (.inr ⟨i, hi, rfl⟩)⟩
  · refine Finset.disjoint_left.mpr fun x h1 h2 ↦ ?_
    simp only [Finset.mem_image, Finset.mem_range] at h1 h2
    obtain ⟨i, -, rfl⟩ := h1
    obtain ⟨i', -, h⟩ := h2
    exact hab (pos_inj.mp h).1.symm

open Classical in
/-- **Chebyshev's inequality for the number of zero blocks.** -/
theorem bits_few (A : Finset ℕ) (hA : 0 < A.card) :
    bits.real {y | 2 * ((A.filter (Zero y j)).card : ℝ) < A.card * 2⁻¹ ^ len j} ≤
      4 * 2 ^ len j / A.card := by
  set p : ℝ := 2⁻¹ ^ len j with hp
  have hp0 : 0 < p := by positivity
  have hn : (0 : ℝ) < A.card := by exact_mod_cast hA
  let I (a : ℕ) (y : ℕ → Bool) : ℝ := {y | Zero y j a}.indicator (fun _ ↦ (1 : ℝ)) y
  have hIm (a : ℕ) : Measurable (I a) := measurable_const.indicator (measurableSet_zero j a)
  have hI1 (a : ℕ) (y) : |I a y - p| ≤ 1 + p := by
    have : |I a y| ≤ 1 := by
      simp only [I, Set.indicator]
      split <;> simp
    exact (abs_sub _ _).trans (add_le_add this (abs_of_pos hp0).le)
  have hint {f : (ℕ → Bool) → ℝ} (hf : Measurable f) (C : ℝ) (h : ∀ y, |f y| ≤ C) :
      Integrable f bits := .of_bound hf.aestronglyMeasurable C (.of_forall h)
  have hII (a : ℕ) : Integrable (I a) bits :=
    (integrable_const (1 : ℝ)).indicator (measurableSet_zero j a)
  have hIe (a : ℕ) : ∫ y, I a y ∂bits = p :=
    (integral_indicator_one (measurableSet_zero j a)).trans (bits_zero j a)
  have hcov (a b : ℕ) : ∫ y, (I a y - p) * (I b y - p) ∂bits ≤ if a = b then p else 0 := by
    have h1 (y) : (I a y - p) * (I b y - p) =
        ({y | Zero y j a} ∩ {y | Zero y j b}).indicator (fun _ ↦ (1 : ℝ)) y - p * I a y -
          p * I b y + p * p := by
      by_cases h1 : Zero y j a <;> by_cases h2 : Zero y j b <;> simp [I, h1, h2] <;> ring
    have hi := (integrable_const (μ := bits) (1 : ℝ)).indicator
      ((measurableSet_zero j a).inter (measurableSet_zero j b))
    have e1 : Integrable (fun y ↦ ({y | Zero y j a} ∩ {y | Zero y j b}).indicator
        (fun _ ↦ (1 : ℝ)) y - p * I a y) bits := hi.sub ((hII a).const_mul p)
    have e2 : Integrable (fun y ↦ ({y | Zero y j a} ∩ {y | Zero y j b}).indicator
        (fun _ ↦ (1 : ℝ)) y - p * I a y - p * I b y) bits := e1.sub ((hII b).const_mul p)
    simp only [h1]
    rw [integral_add e2 (integrable_const _), integral_sub e1 ((hII b).const_mul p),
      integral_sub hi ((hII a).const_mul p), integral_const_mul, integral_const_mul, hIe, hIe,
      show ∫ y, ({y | Zero y j a} ∩ {y | Zero y j b}).indicator (fun _ ↦ (1 : ℝ)) y ∂bits =
        bits.real ({y | Zero y j a} ∩ {y | Zero y j b}) from
        integral_indicator_one ((measurableSet_zero j a).inter (measurableSet_zero j b))]
    split_ifs with hab
    · subst hab
      rw [Set.inter_self, bits_zero]
      simp only [integral_const, probReal_univ, one_smul]
      nlinarith [mul_pos hp0 hp0]
    · rw [bits_zero_inter hab]
      simp only [integral_const, probReal_univ, one_smul]
      apply le_of_eq
      ring
  let T (y : ℕ → Bool) : ℝ := ∑ a ∈ A, (I a y - p)
  have hTm : Measurable T := Finset.measurable_sum _ fun a _ ↦ (hIm a).sub_const _
  have hT (y) : T y = (A.filter (Zero y j)).card - A.card * p := by
    simp only [T, I, Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, Set.indicator,
      Set.mem_ofPred_eq, Finset.sum_ite, mul_zero, add_zero, mul_one]
  have hTT : ∫ y, T y ^ 2 ∂bits ≤ A.card * p := by
    have h1 (y) : T y ^ 2 = ∑ a ∈ A, ∑ b ∈ A, (I a y - p) * (I b y - p) := by
      rw [sq, Finset.sum_mul_sum]
    have hi (a b : ℕ) : Integrable (fun y ↦ (I a y - p) * (I b y - p)) bits :=
      hint (((hIm a).sub_const _).mul ((hIm b).sub_const _)) ((1 + p) * (1 + p)) fun y ↦ by
        rw [abs_mul]
        exact mul_le_mul (hI1 a y) (hI1 b y) (abs_nonneg _) (by positivity)
    simp only [h1]
    rw [integral_finsetSum _ fun a _ ↦ integrable_finsetSum _ fun b _ ↦ hi a b]
    simp only [integral_finsetSum _ fun b _ ↦ hi _ b]
    calc _ ≤ ∑ a ∈ A, ∑ b ∈ A, if a = b then p else 0 :=
          Finset.sum_le_sum fun a _ ↦ Finset.sum_le_sum fun b _ ↦ hcov a b
      _ = _ := by simp
  have hTi : Integrable (fun y ↦ T y ^ 2) bits := by
    refine hint (hTm.pow_const 2) ((A.card * (1 + p)) ^ 2) fun y ↦ ?_
    rw [abs_pow]
    refine pow_le_pow_left₀ (abs_nonneg _) ((Finset.abs_sum_le_sum_abs _ _).trans ?_) 2
    exact (Finset.sum_le_sum fun a _ ↦ hI1 a y).trans (by simp [mul_add])
  have hmk := mul_meas_ge_le_integral_of_nonneg (.of_forall fun y ↦ sq_nonneg (T y)) hTi
    ((A.card * p / 2) ^ 2)
  have hsub : bits.real {y | 2 * ((A.filter (Zero y j)).card : ℝ) < A.card * p} ≤
      bits.real {y | (A.card * p / 2) ^ 2 ≤ T y ^ 2} := by
    refine measureReal_mono fun y (hy : _ < _) ↦ ?_
    have hc : (0 : ℝ) ≤ (A.filter (Zero y j)).card := Nat.cast_nonneg _
    change _ ≤ T y ^ 2
    rw [hT]
    nlinarith [mul_pos hn hp0]
  have hq : (0 : ℝ) < A.card * p := mul_pos hn hp0
  have h2 : (A.card * p / 2) ^ 2 * bits.real {y | (A.card * p / 2) ^ 2 ≤ T y ^ 2} ≤ A.card * p :=
    hmk.trans hTT
  have h3 : bits.real {y | (A.card * p / 2) ^ 2 ≤ T y ^ 2} ≤ 4 / (A.card * p) := by
    rw [le_div_iff₀ hq]
    nlinarith
  refine (hsub.trans h3).trans (le_of_eq ?_)
  rw [hp, inv_pow]
  field_simp

/-! ### Tests at one level -/

/-- The weight of a set of strings of the same length. -/
theorem weight_level_le (D : Str → Prop) (L : ℕ) :
    weight {s | s.length = L ∧ D s} ≤ ENNReal.ofReal (bits.real {y | D (seg y L)}) := by
  classical
  let F := (List.finite_length_eq Bool L).toFinset.filter D
  have hF (s : Str) : s ∈ F.toList ↔ s.length = L ∧ D s := by simp [F]
  have hb := bits_list F.nodup_toList fun s hs ↦ ((hF s).mp hs).1
  have he : {y : ℕ → Bool | seg y L ∈ F.toList} = {y | D (seg y L)} := by ext; simp [F]
  rw [he] at hb
  rw [hb, weight, tsum_eq_sum (s := F) (fun s hs ↦ Set.indicator_of_notMem
    (fun h ↦ hs (by simpa [F] using h)) _), Finset.sum_congr rfl fun s hs ↦ by
      have h : s.length = L ∧ D s := by simpa [F] using hs
      rw [Set.indicator_of_mem h, h.1], Finset.sum_const, Finset.length_toList, nsmul_eq_mul,
    ENNReal.ofReal_div_of_pos (by positivity), ENNReal.ofReal_natCast, ENNReal.div_eq_inv_mul,
    ENNReal.ofReal_pow (by norm_num), ENNReal.inv_pow, mul_comm]
  simp

variable {𝒩 : Set (Set ℕ)}

/-- The point passes all sets of strings of finite weight in the family. -/
@[expose] def Random (𝒩 : Set (Set ℕ)) (y : ℕ → Bool) : Prop :=
  ∀ E : Set Str, (Ar 𝒩 fun s ↦ s ∈ E) → weight E ≠ ∞ → Passes y E

theorem primrec_len : Primrec len := by
  have hk : Primrec Num.k := Num.primrec_k'
  exact Primrec.nat_div.comp hk .succ

theorem primrec_P : Primrec Num.P := Primrec.nat_iff.mpr Num.primrec_P

theorem primrec_pos : Primrec fun p : (ℕ × ℕ) × ℕ ↦ pos p.1.1 p.1.2 p.2 :=
  Primrec₂.natPair.comp (Primrec₂.natPair.comp (Primrec.fst.comp .fst) (Primrec.snd.comp .fst)) .snd

theorem primrec_bound : Primrec bound :=
  Primrec.succ.comp (primrec_pos.comp (.pair (.pair .id primrec_P) primrec_len))

theorem primrec_ext : Primrec₂ ext := Primrec.list_getD false

/-- **A random point passes almost all tests of a sequence.** -/
theorem Random.eventually (hy : Random 𝒩 y) (h𝒩 : ArithClosed 𝒩) {D : ℕ → Str → Prop}
    (hD : Ar 𝒩 fun p : ℕ × Str ↦ D p.1 p.2)
    (hs : ∀ᶠ j in atTop, bits.real {y | D j (seg y (bound j))} ≤ 2⁻¹ ^ j) :
    ∀ᶠ j in atTop, ¬ D j (seg y (bound j)) := by
  obtain ⟨m, hm⟩ := eventually_atTop.mp hs
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ j s, D j s ↔ Q (j, s) :=
    ⟨_, hD, fun _ _ ↦ Iff.rfl⟩
  let E : Set Str := {s | ∃ j : ℕ, m ≤ j ∧ s.length = bound j ∧ Q (j, s)}
  have hE : Ar 𝒩 fun s ↦ s ∈ E := by
    simp only [E, Set.mem_ofPred_eq]
    arith h𝒩 [hQ, primrec_bound]
  have hw : weight E ≠ ∞ := by
    have h1 : E ⊆ ⋃ i, {s | s.length = bound (i + m) ∧ D (i + m) s} := by
      rintro s ⟨j, hj, h⟩
      refine Set.mem_iUnion.mpr ⟨j - m, ?_⟩
      rw [Nat.sub_add_cancel hj]
      exact ⟨h.1, (hQ' _ _).mpr h.2⟩
    have h2 (i : ℕ) : weight {s | s.length = bound (i + m) ∧ D (i + m) s} ≤ 2⁻¹ ^ i := by
      refine (weight_level_le _ _).trans ((ENNReal.ofReal_le_ofReal (hm _ (by omega))).trans ?_)
      rw [ENNReal.ofReal_pow (by norm_num), ENNReal.ofReal_inv_of_pos two_pos,
        ENNReal.ofReal_ofNat]
      exact pow_le_pow_right_of_le_one' (by simp) (Nat.le_add_right _ _)
    refine ne_top_of_le_ne_top ?_ ((weight_mono h1).trans
      ((weight_iUnion_le _).trans (tsum_le_tsum h2)))
    rw [ENNReal.tsum_geometric]
    simp
  obtain ⟨n, hn⟩ := hy E hE hw
  filter_upwards [eventually_ge_atTop n, eventually_ge_atTop m] with j hj hj' h
  exact hn _ (hj.trans (le_bound j)) ⟨j, hj', by simp, (hQ' _ _).mp h⟩

/-! ### Numbers -/

/-- The length of the blocks is small. -/
theorem eventually_len (c : ℕ) :
    ∀ᶠ j in atTop, c * (len j + 1) + Num.k j / 2 + 2 * j + 4 ≤ Num.k j := by
  filter_upwards [eventually_ge_atTop (8 * c + 8), eventually_pow_le_k 4] with j hj hk
  have h1 : (j + 1) * len j ≤ Num.k j := Nat.mul_div_le _ _
  have h2 : 8 * (c * len j) ≤ Num.k j := by
    refine le_trans ?_ h1
    rw [← mul_assoc]
    exact Nat.mul_le_mul_right _ (by omega)
  have h3 : 100 * (j + 2) ≤ Num.k j := by
    refine le_trans ?_ hk
    rw [pow_succ]
    refine Nat.mul_le_mul_right _ ?_
    calc 100 ≤ 10 ^ 3 := by norm_num
      _ ≤ _ := Nat.pow_le_pow_left (by omega) 3
  rw [mul_add, mul_one]
  omega

/-- The width is small in comparison with the length of the blocks. -/
@[expose] def Thin (f : ℕ → ℕ) : Prop := ∀ᶠ j in atTop, f j * 2 ^ j ≤ 2 ^ len j

/-- Narrow widths are thin. -/
theorem thin_of_narrow {f : ℕ → ℕ} (hf : Narrow f) : Thin f := by
  obtain ⟨e, he⟩ := hf
  filter_upwards [he, eventually_pow_le_k (2 * (e + 1)), eventually_pow_le_k 3] with j
    ⟨L, h1, h2⟩ h3 h4
  have h5 : L * (j + 2) ^ 2 ≤ Num.k j := by
    refine (Nat.pow_le_pow_iff_left (n := e + 1) (by omega)).mp ?_
    calc _ = L ^ (e + 1) * (j + 2) ^ (2 * (e + 1)) := by rw [mul_pow, ← pow_mul]
      _ ≤ Num.k j ^ e * Num.k j := Nat.mul_le_mul h2 h3
      _ = _ := (pow_succ ..).symm
  have h6 : L + j ≤ len j := by
    rw [len, Nat.le_div_iff_mul_le (by omega)]
    have h7 : L * (j + 2) ^ 2 = L * (j * j) + 4 * (L * j) + 4 * L := by ring
    have h8 : (j + 2) ^ 3 = j ^ 3 + 6 * (j * j) + 12 * j + 8 := by ring
    have h9 : (L + j) * (j + 1) = L * j + L + j * j + j := by ring
    omega
  calc _ ≤ 2 ^ L * 2 ^ j := Nat.mul_le_mul_right _ h1
    _ = 2 ^ (L + j) := (pow_add ..).symm
    _ ≤ _ := Nat.pow_le_pow_right two_pos h6

/-- The widths of the coding posets are thin. -/
theorem thin_mul_W : Thin fun j ↦ (j + 1) * Num.W j := by
  filter_upwards [eventually_pow_le_k 3] with j hk
  have h1 : Num.k j < (len j + 1) * (j + 1) := by
    rw [len, mul_comm]
    exact Nat.lt_mul_div_succ _ (Nat.succ_pos _)
  have h2 : (j + 2) ^ 3 = j ^ 3 + 6 * (j * j) + 12 * j + 8 := by ring
  refine (Nat.pow_le_pow_iff_left (n := j + 1) (by omega)).mp ?_
  calc ((j + 1) * Num.W j * 2 ^ j) ^ (j + 1)
      = ((j + 1) * Num.W j) ^ (j + 1) * 2 ^ (j * (j + 1)) := by rw [mul_pow, ← pow_mul]
    _ ≤ 2 ^ (Num.k j / 4) * 2 ^ (j * (j + 1)) := by
        refine Nat.mul_le_mul_right _ (le_trans ?_ (Num.pow_W_le j))
        exact Nat.pow_le_pow_right (Nat.mul_pos (Nat.succ_pos _) (Num.one_le_W j)) (by omega)
    _ = 2 ^ (Num.k j / 4 + j * (j + 1)) := (pow_add ..).symm
    _ ≤ 2 ^ (len j * (j + 1)) := by
        refine Nat.pow_le_pow_right two_pos ?_
        rw [add_mul, one_mul] at h1
        rw [mul_add, mul_one]
        omega
    _ = _ := pow_mul ..

/-! ### Slaloms and large sets -/

/-- **A random point has no zero blocks in thin slaloms.** -/
theorem Random.eventually_not_zero (hy : Random 𝒩 y) (h𝒩 : ArithClosed 𝒩) {R : ℕ → ℕ → Prop}
    (hR : Ar 𝒩 fun p : ℕ × ℕ ↦ R p.1 p.2) {f : ℕ → ℕ} (hf : Thin f)
    (hc : ∀ᶠ j in atTop, {a | R j a}.encard ≤ f j) :
    ∀ᶠ j in atTop, ∀ a < Num.P j, R j a → ¬ Zero y j a := by
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ j s, R j s ↔ Q (j, s) :=
    ⟨_, hR, fun _ _ ↦ Iff.rfl⟩
  have h := hy.eventually h𝒩 (D := fun j s ↦ ∃ a : ℕ, a < Num.P j ∧ Q (j, a) ∧
    ∀ i : ℕ, i < len j → ext s (pos j a i) = false) (by
      arith h𝒩 [hQ, primrec_P, primrec_len, primrec_ext,
        primrec_pos.comp (Primrec.pair (Primrec.pair (Primrec.fst.comp (Primrec.fst.comp .fst))
          (Primrec.snd.comp .fst)) .snd)]) ?_
  · filter_upwards [h] with j h a ha hRa hz
    exact h ⟨a, ha, (hQ' _ _).mp hRa, (zero_ext_seg ha).mpr hz⟩
  · filter_upwards [hc, hf] with j hc hn
    have hfin : {a | R j a}.Finite := Set.finite_of_encard_le_coe hc
    have hcard : hfin.toFinset.card ≤ f j := by
      rw [hfin.encard_eq_coe_toFinset_card] at hc
      exact_mod_cast hc
    have hsub : {y | ∃ a : ℕ, a < Num.P j ∧ Q (j, a) ∧ ∀ i : ℕ, i < len j →
        ext (seg y (bound j)) (pos j a i) = false} ⊆ ⋃ a ∈ hfin.toFinset, {y | Zero y j a} := by
      rintro y ⟨a, ha, hq, hz⟩
      exact Set.mem_biUnion (by simpa using (hQ' _ _).mpr hq) ((zero_ext_seg ha).mp hz)
    refine (measureReal_mono hsub (measure_ne_top _ _)).trans
      ((measureReal_biUnion_finset_le _ _).trans ?_)
    simp only [bits_zero, Finset.sum_const, nsmul_eq_mul]
    have h1 : (hfin.toFinset.card : ℝ) * 2 ^ j ≤ 2 ^ len j := by
      exact_mod_cast (Nat.mul_le_mul_right _ hcard).trans hn
    rw [inv_pow, inv_pow, ← div_eq_mul_inv, div_le_iff₀ (by positivity), ← div_eq_inv_mul,
      le_div_iff₀ (by positivity)]
    exact h1

/-- The set of numbers below `Num.P j` with the property `C j` is large: at most `c` times, it
was replaced by a part of the size given by the blocks. -/
@[expose] def Many (C : ℕ → ℕ → Prop) (c j : ℕ) : Prop := ∃ L : List ℕ, L.Nodup ∧
  (∀ a ∈ L, a < Num.P j ∧ C j a) ∧ Num.P j ≤ L.length * 2 ^ (c * (len j + 1))

theorem ar_many (h𝒩 : ArithClosed 𝒩) {α : Type*} [Primcodable α] {C : α → ℕ → ℕ → Prop}
    (hC : Ar 𝒩 fun p : (α × ℕ) × ℕ ↦ C p.1.1 p.1.2 p.2) {c : α → ℕ} (hc : Primrec c) :
    Ar 𝒩 fun p : α × ℕ ↦ Many (C p.1) (c p.1) p.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : (α × ℕ) × ℕ → Prop, Ar 𝒩 Q ∧ ∀ x j a, C x j a ↔ Q ((x, j), a) :=
    ⟨_, hC, fun _ _ _ ↦ Iff.rfl⟩
  have hn : Ar 𝒩 fun L : List ℕ ↦ L.Nodup := by
    refine Ar.of_iff (R := fun L : List ℕ ↦ ∀ i j : ℕ, i < j → j < L.length → ¬ L[i]? = L[j]?) ?_
      fun L ↦ List.nodup_iff_getElem?_ne_getElem?.symm
    arith h𝒩 [Primrec.list_getElem?]
  obtain ⟨P, hP, h'⟩ : ∃ P : List ℕ → Prop, Ar 𝒩 P ∧ ∀ l, l.Nodup ↔ P l :=
    ⟨_, hn, fun _ ↦ Iff.rfl⟩
  simp only [Many, h, h']
  arith h𝒩 [hQ, hP, primrec_P, primrec_len, primrec_two_pow, hc, Primrec.nat_mul]

/-- **A random point keeps the expected part of a sequence of large sets.** -/
theorem Random.many_step (hy : Random 𝒩 y) (h𝒩 : ArithClosed 𝒩) {C : ℕ → ℕ → Prop}
    (hC : Ar 𝒩 fun p : ℕ × ℕ ↦ C p.1 p.2) (h : ∀ᶠ j in atTop, Many C c j) :
    ∀ᶠ j in atTop, Many (fun j a ↦ C j a ∧ Zero y j a) (c + 1) j := by
  classical
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ j s, C j s ↔ Q (j, s) :=
    ⟨_, hC, fun _ _ ↦ Iff.rfl⟩
  have hZ : Ar 𝒩 fun p : (Str × ℕ) × ℕ ↦ Q (p.1.2, p.2) ∧
      ∀ i : ℕ, i < len p.1.2 → ext p.1.1 (pos p.1.2 p.2 i) = false := by
    arith h𝒩 [hQ, primrec_len, primrec_ext, primrec_pos.comp (Primrec.pair (Primrec.pair
      (Primrec.snd.comp (Primrec.fst.comp .fst)) (Primrec.snd.comp .fst)) .snd)]
  have h1 := ar_many h𝒩 (C := fun (_ : Unit) j a ↦ C j a) (c := fun _ ↦ c)
    (hC.comp h𝒩 (f := fun p : (Unit × ℕ) × ℕ ↦ (p.1.2, p.2)) (by arith h𝒩)) (.const c)
  have h2 := ar_many h𝒩 (C := fun s j a ↦ Q (j, a) ∧
    ∀ i : ℕ, i < len j → ext s (pos j a i) = false) (c := fun _ ↦ c + 1) hZ (.const _)
  have h3 : Ar 𝒩 fun p : ℕ × Str ↦ Many C c p.1 ∧ ¬ Many (fun j a ↦ Q (j, a) ∧
      ∀ i : ℕ, i < len j → ext p.2 (pos j a i) = false) (c + 1) p.1 :=
    .and h𝒩 (h1.comp h𝒩 (f := fun p : ℕ × Str ↦ ((), p.1)) (.pair (.const _) .fst))
      (.not h𝒩 (h2.comp h𝒩 (f := fun p : ℕ × Str ↦ (p.2, p.1)) (.pair .snd .fst)))
  have h4 := hy.eventually h𝒩 (D := fun j s ↦ Many C c j ∧ ¬ Many (fun j a ↦ Q (j, a) ∧
    ∀ i : ℕ, i < len j → ext s (pos j a i) = false) (c + 1) j) h3 ?_
  · filter_upwards [h, h4] with j h h4
    obtain ⟨L, hL, hLC, hl⟩ := not_not.mp fun h' ↦ h4 ⟨h, h'⟩
    exact ⟨L, hL, fun a ha ↦ ⟨(hLC a ha).1, (hQ' _ _).mpr (hLC a ha).2.1,
      (zero_ext_seg (hLC a ha).1).mp (hLC a ha).2.2⟩, hl⟩
  · filter_upwards [h, eventually_len (c + 1)] with j ⟨L, hL, hLC, hl⟩ hk
    have hP : Num.P j = 2 ^ Num.k j := rfl
    have hA : 0 < L.length := by
      by_contra h0
      rw [show L.length = 0 by omega, zero_mul, hP] at hl
      exact absurd hl (Nat.not_le.mpr (Nat.two_pow_pos _))
    have hcard : L.toFinset.card = L.length := List.toFinset_card_of_nodup hL
    have hb := bits_few (j := j) L.toFinset (hcard ▸ hA)
    refine (measureReal_mono fun y hy' ↦ ?_).trans (hb.trans ?_)
    · by_contra hge
      refine hy'.2 ⟨(L.toFinset.filter (Zero y j)).toList, Finset.nodup_toList _, fun a ha ↦ ?_, ?_⟩
      · simp only [Finset.mem_toList, Finset.mem_filter, List.mem_toFinset] at ha
        have := hLC a ha.1
        exact ⟨this.1, (hQ' _ _).mp this.2, (zero_ext_seg this.1).mpr ha.2⟩
      · simp only [Set.mem_ofPred_eq, not_lt, hcard] at hge
        rw [inv_pow, ← div_eq_mul_inv, div_le_iff₀ (by positivity)] at hge
        have h5 : L.length ≤ 2 * (L.toFinset.filter (Zero y j)).card * 2 ^ len j := by
          exact_mod_cast hge
        rw [Finset.length_toList]
        calc _ ≤ _ := hl
          _ ≤ (2 * (L.toFinset.filter (Zero y j)).card * 2 ^ len j) * 2 ^ (c * (len j + 1)) :=
            Nat.mul_le_mul_right _ h5
          _ = _ := by ring
    · rw [hcard, div_le_iff₀ (by exact_mod_cast hA), inv_pow, ← div_eq_inv_mul,
        le_div_iff₀ (by positivity)]
      have h6 : 4 * 2 ^ len j * 2 ^ j ≤ L.length := by
        refine Nat.le_of_mul_le_mul_right (c := 2 ^ (c * (len j + 1))) ?_ (by positivity)
        refine le_trans ?_ hl
        rw [hP, show 4 = 2 ^ 2 from rfl, ← pow_add, ← pow_add, ← pow_add]
        refine Nat.pow_le_pow_right two_pos ?_
        rw [add_mul, one_mul] at hk
        omega
      exact_mod_cast h6

end TopologyByExample.Forcing.TrivialMiller
