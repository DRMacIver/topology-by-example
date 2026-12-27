/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteSupportAlpha.SparseCodes
public import TopologyByExample.Forcing.PartitionForcing.Cardinals
public import TopologyByExample.Operators.DyadicStepFunctions
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Null sets and the slalom property

Let `W` be an extension of `V` with the slalom property. Every null subset of the Cantor space in
`W` is contained in one coded in `V`. So each Sierpiński set of `V` stays a Sierpiński set if `W`
has the same `ω₁`, and there is a Sierpiński set in `W` if `V` satisfies CH.

A null set of `W` is given by a sequence of trees `T k` such that at most `1 / (k + 1)` of all
points leave `T k`. In `W` there is a sequence `a` which increases so fast that few points leave one
of the trees `T k` with `k ≤ a n` after the length `a (n + 1)`. Let `F n` be the set of all
sequences of length `a (n + 2)` which are outside `T (a (n + 1))`, or which leave one of the trees
`T k` with `k ≤ a n` after the length `a (n + 1)`. It contains at most the fraction
`4 ^ (-(n + 1))` of all sequences of this length, and every point of the null set has an initial
segment in `F n` for infinitely many `n`. A slalom of width `2 ^ (n + 1)` in `V` captures the sets
`F n`, and its members which are small enough give a sparse family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel BinarySequence NullCodes MeasureTheory Set
open PartitionTight (natSet zfNat_mem_natSet natSet_subset)
open DyadicSteps (coins initial)
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {A T : ZFSet.{u}}

/-! ### Initial segments of points -/

/-- The first `n` values of a point of the Cantor space, as a finite sequence. -/
noncomputable def seg (x : ℕ → Bool) (n : ℕ) : ZFSet.{u} := rndOfFinBool (initial n x)

/-- An initial segment is a finite binary sequence. -/
theorem seg_mem (x : ℕ → Bool) (n : ℕ) : seg.{u} x n ∈ rndBinSeqs :=
  ZFSet.sep_subset (rndOfFinBool_mem_rndLevel _)

/-- The length of an initial segment. -/
theorem dom_seg (x : ℕ → Bool) (n : ℕ) : dom (seg.{u} x n) = zfNat n :=
  dom_eq_of_isFunc (rndOfFinBool_isFunc _)

/-- Longer initial segments extend shorter ones. -/
theorem seg_subset (x : ℕ → Bool) {m n : ℕ} (h : m ≤ n) : seg.{u} x m ⊆ seg x n := by
  intro z hz
  obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc _).1 hz)
  obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp hz
  exact (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨i, i.isLt.trans_le h⟩, rfl, rfl⟩

/-- Each finite binary sequence is an initial segment of a point. -/
theorem exists_seg {t : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) {n : ℕ} (hd : dom t = zfNat n) :
    ∃ x, seg x n = t := by
  obtain ⟨v, rfl⟩ := exists_rndOfFinBool (hd ▸ seq_isFunc ht)
  exact ⟨DyadicSteps.extend v, by rw [seg, DyadicSteps.initial_extend]⟩

/-- The places where an initial segment has the value `1`. -/
private theorem onesOf_seg (x : ℕ → Bool) (n : ℕ) :
    onesOf (seg.{u} x n) = natSet (supp x ∩ Iio n) := by
  ext z
  rw [onesOf, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, hz⟩
    obtain ⟨i, rfl, hi⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp hz
    refine zfNat_mem_natSet.mpr ⟨by_contra fun h ↦ ?_, i.isLt⟩
    have h : initial n x i = false := by simpa [supp, initial] using h
    rw [h] at hi
    exact zfNat_zero_ne_zfNat_one hi.symm
  · intro hz
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
    obtain ⟨h, hi⟩ := zfNat_mem_natSet.mp hz
    refine ⟨zfNat_mem_omega i, (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨i, hi⟩, rfl, ?_⟩⟩
    have h : initial n x ⟨i, hi⟩ = true := h
    simp [h]

/-- The measure of the set of all points with an initial segment in a set of sequences of length
`n`. -/
theorem size_eq {n : ℕ} (hA : ∀ t ∈ A, t ∈ rndBinSeqs.{u} ∧ dom t = zfNat n) :
    (size A : ℝ≥0∞) = coins {x | seg x n ∈ A} * 2 ^ n := by
  have h : {x | seg x n ∈ A} = initial n ⁻¹' {v | rndOfFinBool v ∈ A} := rfl
  have h1 : {t | t ∈ A} = rndOfFinBool.{u} '' {v : Fin n → Bool | rndOfFinBool v ∈ A} := by
    ext t
    refine ⟨fun ht ↦ ?_, fun ⟨v, hv, h⟩ ↦ h ▸ hv⟩
    obtain ⟨x, rfl⟩ := exists_seg (hA t ht).1 (hA t ht).2
    exact ⟨_, ht, rfl⟩
  rw [size, h1, rndOfFinBool_injective.injOn.encard_image, h, coins_initial, mul_assoc,
    ENNReal.inv_mul_cancel (by simp) (by simp), mul_one]

/-- Smallness of a set of sequences of length `n` in terms of injections. -/
theorem hasInjectionIn_iff_coins {n w : ℕ} (hAV : A ∈ V)
    (hA : ∀ t ∈ A, t ∈ rndBinSeqs.{u} ∧ dom t = zfNat n) :
    HasInjectionIn V (ZFSet.prod (zfNat w) A) (powersetIn V (zfNat n)) ↔
      coins {x | seg x n ∈ A} ≤ (w : ℝ≥0∞)⁻¹ := by
  have hV (k : ℕ) : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  rw [hasInjectionIn_iff_size (prod_mem (hV w) hAV) (powersetIn_mem (hV n)) (by
    rw [size_powersetIn]; norm_cast; exact ENat.natCast_ne_top _), size_prod, size_zfNat,
    size_powersetIn, ← ENat.toENNReal_le, ENNReal.le_inv_iff_mul_le]
  push_cast
  rw [size_eq hA, ← mul_assoc]
  refine Iff.trans ?_ (ENNReal.mul_le_mul_iff_right (a := 2 ^ n) (by simp) (by simp))
  rw [mul_one, mul_comm (2 ^ n), mul_comm (w : ℝ≥0∞)]

/-- A tree contains the initial segments of its members. -/
theorem seg_mem_of_le {T : ZFSet.{u}} (hT : rndIsTree T) {x : ℕ → Bool} {m n : ℕ} (hmn : m ≤ n)
    (h : seg x n ∈ T) : seg x m ∈ T := by
  have := hT.2 _ h _ (zfNat_mem_omega m) (by rw [dom_seg]; exact zfNat_subset_iff.mpr hmn)
  rwa [seg, rndOfFinBool_restrict hmn] at this

/-- Points which leave a tree late form a set of small measure. -/
theorem exists_late (hT : rndIsTree T) {ε : ℝ≥0∞} (hε : ε ≠ 0) :
    ∃ b, ∀ m n, b ≤ m → m ≤ n → coins {x | seg x n ∉ T ∧ seg x m ∈ T} ≤ ε := by
  let U (n : ℕ) : Set (ℕ → Bool) := {x | seg x n ∈ T}ᶜ
  have hU (n : ℕ) : MeasurableSet (U n) :=
    ((DyadicSteps.continuous_initial n).measurable
      (Set.toFinite {v | rndOfFinBool v ∈ T}).measurableSet).compl
  have hmono : Monotone U := fun m n h x hx hn ↦ hx (seg_mem_of_le hT h hn)
  obtain ⟨b, hb⟩ := (ENNReal.tendsto_atTop (measure_ne_top _ _)).mp
    (tendsto_measure_iUnion_atTop (μ := coins) hmono) _ (pos_iff_ne_zero.mpr hε)
  refine ⟨b, fun m n hm hmn ↦ ?_⟩
  have h : {x | seg x n ∉ T ∧ seg x m ∈ T} = U n \ U m := by
    ext x; simp [U]
  rw [h, measure_sdiff (hmono hmn) (hU m).nullMeasurableSet (measure_ne_top _ _),
    tsub_le_iff_left]
  refine (measure_mono (subset_iUnion U n)).trans ?_
  rw [← tsub_le_iff_right]
  exact (hb m hm).1

/-- Points which leave one of finitely many trees late form a set of small measure. -/
theorem exists_late_union {T : ℕ → ZFSet.{u}} (hT : ∀ k, rndIsTree (T k)) (N : ℕ) {ε : ℝ≥0∞}
    (hε : ε ≠ 0) : ∃ b, ∀ m n, b ≤ m → m ≤ n →
      coins {x | ∃ k < N, seg x n ∉ T k ∧ seg x m ∈ T k} ≤ ε := by
  induction N generalizing ε with
  | zero => exact ⟨0, by simp⟩
  | succ N ih =>
    have hε' := (ENNReal.half_pos hε).ne'
    obtain ⟨b, hb⟩ := ih hε'
    obtain ⟨b', hb'⟩ := exists_late (hT N) hε'
    refine ⟨max b b', fun m n hm hmn ↦ ?_⟩
    have hsub : {x | ∃ k < N + 1, seg x n ∉ T k ∧ seg x m ∈ T k} ⊆
        {x | ∃ k < N, seg x n ∉ T k ∧ seg x m ∈ T k} ∪ {x | seg x n ∉ T N ∧ seg x m ∈ T N} := by
      rintro x ⟨k, hk, h⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
      exacts [Or.inl ⟨k, hk, h⟩, Or.inr h]
    exact (measure_mono hsub).trans ((measure_union_le _ _).trans ((add_le_add
      (hb m n (by omega) hmn) (hb' m n (by omega) hmn)).trans (ENNReal.add_halves ε).le))

/-- Few points leave a dense tree. -/
theorem coins_compl {k n : ℕ} (hT : k * 2 ^ n ≤ (k + 1) * (cantorLevelSet T n).card) :
    coins {x | seg x n ∉ T} ≤ ((k + 1 : ℕ) : ℝ≥0∞)⁻¹ := by
  have h : {x | seg x n ∉ T} = initial n ⁻¹' {v | rndOfFinBool v ∉ T} := rfl
  have h' : {v : Fin n → Bool | rndOfFinBool v ∉ T} = ((cantorLevelSet T n)ᶜ : Finset _) := by
    ext v; simp [cantorLevelSet_eq_rndLevelSet, mem_rndLevelSet]
  have hc := Finset.card_compl_add_card (cantorLevelSet T n)
  rw [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] at hc
  have hc' : (k + 1) * (cantorLevelSet T n)ᶜ.card ≤ 2 ^ n := by nlinarith
  rw [h, coins_initial, h', Set.encard_coe_eq_coe_finsetCard, ENNReal.le_inv_iff_mul_le,
    mul_right_comm, ← div_eq_mul_inv]
  refine ENNReal.div_le_of_le_mul ?_
  rw [one_mul, mul_comm]
  exact_mod_cast hc'

/-- A sequence contained in a point is the initial segment of its length. -/
theorem eq_seg {x : ℕ → Bool} {n : ℕ} {r t : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u})
    (hr : ZFSet.IsFunc ZFSet.omega (zfNat 2) r) (htr : t ⊆ r) (hd : dom t = zfNat n)
    (hx : seg x n ⊆ r) : t = seg x n := by
  refine finSeqs_eq_of_subset_dom (rndBinSeqs_subset_finSeqs ht)
    (rndBinSeqs_subset_finSeqs (seg_mem x n)) (fun z hz ↦ ?_) (by rw [dom_seg, hd])
  obtain ⟨k, hk, v, -, rfl⟩ := seq_pair ht hz
  rw [hd, ← dom_seg x n] at hk
  obtain ⟨v', hv'⟩ := mem_dom.mp hk
  exact (isFunction_of_isFunc hr).2 _ _ _ (hx hv') (htr hz) ▸ hv'

/-- The places with the value `1` determine an initial segment. -/
theorem seg_congr {x y : ℕ → Bool} {n : ℕ} (h : supp x ∩ Iio n = supp y ∩ Iio n) :
    seg.{u} x n = seg y n := by
  refine congrArg rndOfFinBool (funext fun i ↦ Bool.eq_iff_iff.mpr ?_)
  have h := Set.ext_iff.mp h i
  simpa [supp, initial] using h

/-- The initial segments of a member of the Cantor space. -/
private theorem exists_point {r : ZFSet.{u}} (hr : ZFSet.IsFunc ZFSet.omega (zfNat 2) r) :
    ∃ x : ℕ → Bool, ∀ n, seg x n ⊆ r ∧ onesOf r ∩ zfNat n = natSet (supp x ∩ Iio n) := by
  classical
  let x (i : ℕ) : Bool := decide (ZFSet.pair (zfNat.{u} i) (zfNat 1) ∈ r)
  have hx {i : ℕ} : x i = true ↔ ZFSet.pair (zfNat.{u} i) (zfNat 1) ∈ r := decide_eq_true_iff
  refine ⟨x, fun n ↦ ⟨fun z hz ↦ ?_, ?_⟩⟩
  · obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc _).1 hz)
    obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp hz
    obtain ⟨b, hb, -⟩ := hr.2 _ (zfNat_mem_omega i)
    rcases mem_zfNat_two_iff.mp (ZFSet.pair_mem_prod.mp (hr.1 hb)).2 with rfl | rfl
    · have h : initial n x i = false := Bool.eq_false_iff.mpr fun h ↦
        empty_ne_zfNat_one ((isFunction_of_isFunc hr).2 _ _ _ hb (hx.mp h))
      simpa [h] using hb
    · have h : initial n x i = true := hx.mpr hb
      simpa [h] using hb
  · rw [← natSet_inter_zfNat]
    congr 1
    ext z
    rw [onesOf, ZFSet.mem_sep]
    constructor
    · rintro ⟨hz, h⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hz
      exact zfNat_mem_natSet.mpr (hx.mpr h)
    · intro hz
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
      exact ⟨zfNat_mem_omega i, hx.mp (zfNat_mem_natSet.mp hz)⟩

/-- Powers form a width. -/
theorem exists_pow_width (b : ℕ) : ∃ γ, Width V (fun n ↦ b ^ (n + 1)) γ := by
  refine CreatureQSet.exists_width_of_primrec (Primrec.nat_iff.mp ((Primrec.nat_rec₁ b
    (Primrec.nat_mul.comp₂ (Primrec₂.const b) .right)).of_eq fun n ↦ ?_))
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ', ← ih]

/-- A family is sparse if its levels are covered by few small sets of finite sequences. -/
theorem sparse_of_level_subset {F : Set (ℕ × Set ℕ)} (B : ℕ → Finset ZFSet.{u})
    (hcard : ∀ J, (B J).card ≤ 2 ^ (J + 1))
    (hsub : ∀ n, level F n ⊆ ⋃ J, ⋃ A ∈ B J, {x | seg x n ∈ A})
    (hone : ∀ J, ∀ A ∈ B J, ∑' n, coins {x | seg x n ∈ A} ≤ ((4 ^ (J + 1) : ℕ) : ℝ≥0∞)⁻¹) :
    Sparse F := by
  refine (sparse_iff _).mpr ?_
  calc _ ≤ ∑' n, ∑' J, ∑ A ∈ B J, coins {x | seg x n ∈ A} :=
        tsum_le_tsum fun n ↦ (measure_mono (hsub n)).trans ((measure_iUnion_le _).trans
          (tsum_le_tsum fun J ↦ measure_biUnion_finset_le _ _))
    _ = ∑' J, ∑ A ∈ B J, ∑' n, coins {x | seg x n ∈ A} := by
        rw [_root_.tsum_comm]
        exact tsum_congr fun J ↦ Summable.tsum_finsetSum fun _ _ ↦ CompleteLattice.summable
    _ ≤ ∑' J, (2⁻¹ : ℝ≥0∞) ^ (J + 1) := tsum_le_tsum fun J ↦ by
        refine (Finset.sum_le_card_nsmul _ _ _ (hone J)).trans ?_
        rw [nsmul_eq_mul]
        refine (mul_le_mul_left (Nat.cast_le.mpr (hcard J)) _).trans ?_
        rw [show 4 ^ (J + 1) = 2 ^ (J + 1) * 2 ^ (J + 1) by rw [← mul_pow]; norm_num,
          Nat.cast_mul, ENNReal.mul_inv (by simp) (by simp), ← mul_assoc,
          ENNReal.mul_inv_cancel (by simp) (by simp), one_mul, ← ENNReal.inv_pow]
        push_cast
        rfl
    _ = 1 := by
        rw [ENNReal.tsum_geometric_add_one, ENNReal.one_sub_inv_two, inv_inv,
          ENNReal.inv_mul_cancel (by simp) (by simp)]

/-- **Null sets.** If `W` has the slalom property over `V`, then every null set of `W` is contained
in one coded in `V`. -/
theorem Slalom.exists_nullCode (hVW : V ⊆ W) (hs : Slalom V W) {c : ZFSet.{u}}
    (hc : IsNullCodeIn W c) : ∃ d ∈ V, IsNullCodeIn V d ∧
      ∀ r, ZFSet.IsFunc ZFSet.omega (zfNat 2) r → InNullCode r c → InNullCode r d := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hP := powersetIn_mem hB
  have hwW := hVW hw
  have hBW := hVW hB
  have hPW := powersetIn_mem hBW
  have hV (k : ℕ) : zfNat.{u} k ∈ V := TransitiveModel.trans hw (zfNat_mem_omega k)
  obtain ⟨hcW, hcF⟩ := (mem_funsIn hwW hPW).mp hc.1
  let T (k : ℕ) := apply c (zfNat k)
  have hTt (k : ℕ) : rndIsTree (T k) := (hc.2 k).1.1
  have hTc (k : ℕ) : ZFSet.pair (zfNat k) (T k) ∈ c := pair_apply_mem (isFunction_of_isFunc hcF)
    ((dom_eq_of_isFunc hcF).symm ▸ zfNat_mem_omega k)
  have hTe {k : ℕ} {t : ZFSet.{u}} (h : ZFSet.pair (zfNat k) t ∈ c) : t = T k :=
    (isFunction_of_isFunc hcF).2 _ _ _ h (hTc k)
  obtain ⟨κ, hκ⟩ := exists_pow_width (V := V) 4
  have hκV := hκ.mem
  have hκW := hVW hκV
  -- from some place on few points leave one of the first trees
  have hsmW : Definable3 W fun w A d ↦ HasInjectionIn W (ZFSet.prod w A) (powersetIn W d) :=
    definable_hasInjectionIn.app (.prod (.var 0) (.var 1)) (.powersetIn (.var 2))
  obtain ⟨h, hh, hhF, hhs⟩ := exists_selector_of_definable hwW hwW
    (P := fun n b ↦ ∀ q ∈ ZFSet.omega, ZFSet.pair (insert (insert n n) (insert n n)) q ∈ κ → q ∈ b ∧
      ∀ m ∈ ZFSet.omega, ∀ m' ∈ ZFSet.omega, b ⊆ m → m ⊆ m' →
        ∀ A ∈ powersetIn W rndBinSeqs.{u}, (∀ t ∈ rndBinSeqs.{u}, t ∈ A ↔ dom t = m' ∧
          ∃ k ∈ insert n n, ∃ T ∈ powersetIn W rndBinSeqs.{u}, ZFSet.pair k T ∈ c ∧ t ∉ T ∧
            restrict t m ∈ T) → HasInjectionIn W (ZFSet.prod q A) (powersetIn W m'))
    (by zfdef [hsmW]) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨b, hb⟩ := exists_late_union hTt (n + 1) (ε := ((4 ^ (n + 3) : ℕ) : ℝ≥0∞)⁻¹) (by simp)
      refine ⟨_, zfNat_mem_omega (max b (4 ^ (n + 3) + 1)), fun q _ hq ↦ ?_⟩
      obtain rfl := hκ.eq (n := n + 2) hq
      refine ⟨zfNat_mem_iff.mpr (by change 4 ^ (n + 3) < _; omega),
        fun m hm m' hm' hbm hmm A hA hAt ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm'
      obtain ⟨hAW, hAB⟩ := (mem_powersetIn hBW).mp hA
      have hbm := zfNat_subset_iff.mp hbm
      have hmm := zfNat_subset_iff.mp hmm
      refine (hasInjectionIn_iff_coins hAW fun t ht ↦ ⟨hAB ht, ((hAt t (hAB ht)).mp ht).1⟩).mpr
        ((measure_mono fun x hx ↦ ?_).trans (hb m m' (by omega) hmm))
      obtain ⟨-, k, hk, t, -, hkt, h1, h2⟩ := (hAt _ (seg_mem x m')).mp hx
      obtain ⟨k, hkn, rfl⟩ := mem_zfNat_nat_iff.mp (show k ∈ zfNat (n + 1) from hk)
      obtain rfl := hTe hkt
      rw [seg, rndOfFinBool_restrict hmm] at h2
      exact ⟨k, hkn, h1, h2⟩
  obtain ⟨e, he, a, hea, hmono, hfast⟩ := exists_fast (mem_omegaFunsIn.mpr ⟨hh, hhF⟩)
  obtain ⟨heW, heF⟩ := mem_omegaFunsIn.mp he
  have hae {i : ℕ} {d : ZFSet.{u}} (h : ZFSet.pair (zfNat i) d ∈ e) : d = zfNat (a i) :=
    (isFunction_of_isFunc heF).2 _ _ _ h (hea i)
  -- the finite sets to be captured
  obtain ⟨F, hF, hFF, hFs⟩ := exists_selector_of_definable hwW (hVW hP)
    (P := fun j A ↦ ∀ t ∈ rndBinSeqs.{u}, t ∈ A ↔ ZFSet.pair (insert (insert j j) (insert j j))
      (dom t) ∈ e ∧ ∃ l ∈ ZFSet.omega, ZFSet.pair j l ∈ e ∧ ∃ m ∈ ZFSet.omega,
        ZFSet.pair (insert j j) m ∈ e ∧ ∃ k ∈ ZFSet.omega, ∃ T ∈ powersetIn W rndBinSeqs.{u},
          ZFSet.pair k T ∈ c ∧ t ∉ T ∧ (k = m ∨ k ∈ insert l l ∧ restrict t m ∈ T)) (by zfdef)
    fun j hj ↦ by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact exists_mem_of_bounded fun t _ ht ↦ hae (i := j + 2) ht.1
  have hFn (j : ℕ) (x : ℕ → Bool) : seg x (a (j + 2)) ∈ apply F (zfNat j) ↔
      seg x (a (j + 2)) ∉ T (a (j + 1)) ∨
        ∃ k < a j + 1, seg x (a (j + 2)) ∉ T k ∧ seg x (a (j + 1)) ∈ T k := by
    refine (hFs _ (zfNat_mem_omega j) _ (seg_mem _ _)).trans ⟨?_, fun h ↦ ⟨?_, _,
      zfNat_mem_omega (a j), hea j, _, zfNat_mem_omega (a (j + 1)), hea (j + 1), ?_⟩⟩
    · rintro ⟨-, l, -, hl, m, -, hm, k, hk, t, -, hkt, h1, h2⟩
      obtain rfl := hae hl
      obtain rfl := hae (i := j + 1) hm
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain rfl := hTe hkt
      rcases h2 with h | ⟨h2, h3⟩
      · exact .inl (zfNat_injective h ▸ h1)
      rw [seg, rndOfFinBool_restrict (hmono (j + 1).lt_succ_self).le] at h3
      exact .inr ⟨k, zfNat_mem_iff.mp (show _ ∈ zfNat (a j + 1) from h2), h1, h3⟩
    · rw [dom_seg]; exact hea (j + 2)
    · have hTP (k : ℕ) := apply_mem_codomain hcF (zfNat_mem_omega k)
      rcases h with h | ⟨k, hk, h1, h2⟩
      · exact ⟨_, zfNat_mem_omega _, _, hTP _, hTc _, h, .inl rfl⟩
      · refine ⟨_, zfNat_mem_omega k, _, hTP _, hTc _, h1, .inr ⟨zfNat_mem_iff.mpr hk, ?_⟩⟩
        rwa [seg, rndOfFinBool_restrict (hmono (j + 1).lt_succ_self).le]
  have hFd (j : ℕ) {t : ZFSet.{u}} (ht : t ∈ apply F (zfNat j)) :
      t ∈ rndBinSeqs.{u} ∧ dom t = zfNat (a (j + 2)) := by
    have htB := ((mem_powersetIn hB).mp (apply_mem_codomain hFF (zfNat_mem_omega j))).2 ht
    exact ⟨htB, hae ((hFs _ (zfNat_mem_omega j) t htB).mp ht).1⟩
  have hFc (j : ℕ) : coins {x | seg x (a (j + 2)) ∈ apply F (zfNat j)} ≤
      ((4 ^ (j + 1) : ℕ) : ℝ≥0∞)⁻¹ := by
    obtain ⟨h1, h2⟩ := hhs _ (zfNat_mem_omega (a j)) _ (zfNat_mem_omega _) (hκ.val (a j + 2))
    have h1 := zfNat_mem_iff.mp ((isOrdinal_zfNat _).isTransitive _ (hfast j) h1)
    obtain ⟨A, hA, hAs⟩ := exists_mem_of_bounded (V := W) (n := a (j + 2))
      (Q := fun t ↦ dom t = zfNat (a (j + 2)) ∧ ∃ k ∈ insert (zfNat (a j)) (zfNat (a j)),
        ∃ T ∈ powersetIn W rndBinSeqs.{u}, ZFSet.pair k T ∈ c ∧ t ∉ T ∧
          restrict t (zfNat (a (j + 1))) ∈ T) fun t _ h ↦ h.1
    have hm := (hmono (j + 1).lt_succ_self).le
    have h2 := (hasInjectionIn_iff_coins (TransitiveModel.trans hPW hA) fun t ht ↦
      have htB := ((mem_powersetIn hBW).mp hA).2 ht
      ⟨htB, ((hAs t htB).mp ht).1⟩).mp (h2 _ (zfNat_mem_omega (a (j + 1))) _ (zfNat_mem_omega _)
        ((isOrdinal_zfNat _).isTransitive _ (hfast j)) (zfNat_subset_iff.mpr hm) A hA hAs)
    have hsub : {x | seg x (a (j + 2)) ∈ apply F (zfNat j)} ⊆
        {x | seg x (a (j + 2)) ∉ T (a (j + 1))} ∪ {x | seg x (a (j + 2)) ∈ A} := fun x hx ↦ by
      refine ((hFn j x).mp hx).imp id fun ⟨k, hk, h1, h2⟩ ↦ (hAs _ (seg_mem _ _)).mpr
        ⟨dom_seg _ _, _, zfNat_mem_iff.mpr hk, _, apply_mem_codomain hcF (zfNat_mem_omega k),
          hTc k, h1, ?_⟩
      rwa [seg, rndOfFinBool_restrict hm]
    have hhalf {N : ℕ} (h : 2 * 4 ^ (j + 1) ≤ N) :
        (N : ℝ≥0∞)⁻¹ ≤ 2⁻¹ * ((4 ^ (j + 1) : ℕ) : ℝ≥0∞)⁻¹ := by
      rw [← ENNReal.mul_inv (by simp) (by simp), ENNReal.inv_le_inv]
      exact_mod_cast h
    have h4 : 2 * 4 ^ (j + 1) ≤ 4 ^ (a j + 2 + 1) := by
      have := Nat.pow_le_pow_right (show 0 < 4 by norm_num)
        (show j + 2 ≤ a j + 2 + 1 by have := hmono.id_le j; simp only [id] at this; omega)
      rw [pow_succ] at this
      omega
    calc _ ≤ _ := (measure_mono hsub).trans (measure_union_le _ _)
      _ ≤ 2⁻¹ * ((4 ^ (j + 1) : ℕ) : ℝ≥0∞)⁻¹ + 2⁻¹ * ((4 ^ (j + 1) : ℕ) : ℝ≥0∞)⁻¹ := add_le_add
        ((coins_compl ((hc.2 _).2 _)).trans (hhalf (by omega))) (h2.trans (hhalf h4))
      _ = _ := by rw [← add_mul, ENNReal.inv_two_add_inv_two, one_mul]
  obtain ⟨γ, hγ⟩ := exists_pow_width (V := V) 2
  obtain ⟨S, hS, hFS⟩ := hs _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by
    have := Nat.lt_two_pow_self (n := n + 1); omega⟩) (fun n ↦ Nat.one_le_two_pow) _ hP F hF hFF
  have hSV := hS.mem
  let Small (J A : ZFSet.{u}) : Prop := ∃ q ∈ ZFSet.omega, ZFSet.pair J q ∈ κ ∧ ∃ d ∈ ZFSet.omega,
    (∀ t ∈ A, dom t = d) ∧ HasInjectionIn V (ZFSet.prod q A) (powersetIn V d)
  have hsmV : Definable3 V fun w A d ↦ HasInjectionIn V (ZFSet.prod w A) (powersetIn V d) :=
    definable_hasInjectionIn.app (.prod (.var 0) (.var 1)) (.powersetIn (.var 2))
  have hSmall : Definable2 V Small := by unfold Small; zfdef [hsmV]
  -- the sparse family of the candidates
  let Φ := ZFSet.pairSep (fun n y ↦ ∃ J ∈ ZFSet.omega, ∃ A ∈ powersetIn V rndBinSeqs.{u},
    ZFSet.pair J A ∈ S ∧ Small J A ∧ ∃ t ∈ A, dom t = n ∧
      ∀ i ∈ ZFSet.omega, i ∈ y ↔ ZFSet.pair i (zfNat 1) ∈ t) ZFSet.omega (powersetIn V ZFSet.omega)
  have hΦ : Φ ∈ V := pairSep_mem (by have := hV 1; zfdef [hSmall]) hw (powersetIn_mem hw)
  have hsparse : Sparse (realFamily Φ) := by
    have hfin (J : ℕ) : {A | A ∈ slice S J ∧ Small (zfNat J) A}.encard ≤ (2 ^ (J + 1) : ℕ) :=
      (encard_le_encard (sep_subset _ _)).trans (hS.bound J)
    have hf (J : ℕ) := finite_of_encard_le_coe (hfin J)
    have hcard (J : ℕ) : (hf J).toFinset.card ≤ 2 ^ (J + 1) := by
      have := hfin J
      rw [(hf J).encard_eq_coe_toFinset_card] at this; exact_mod_cast this
    have hsub (n : ℕ) : level (realFamily Φ) n ⊆
        ⋃ J, ⋃ A ∈ (hf J).toFinset, {x | seg x n ∈ A} := fun x hx ↦ by
      obtain ⟨-, -, J, hJ, A, hA, hJA, hAs, t, ht, htn, hty⟩ := pair_mem_pairSep.mp hx
      obtain ⟨J, rfl⟩ := mem_omega_iff.mp hJ
      obtain ⟨y, rfl⟩ := exists_seg (((mem_powersetIn hB).mp hA).2 ht) htn
      refine mem_iUnion.mpr ⟨J, mem_iUnion₂.mpr ⟨A, (hf J).mem_toFinset.mpr ⟨hJA, hAs⟩, ?_⟩⟩
      rw [mem_ofPred_eq, seg_congr (y := y) (Set.ext fun i ↦ ?_)]
      · exact ht
      · rw [← zfNat_mem_natSet.{u}, hty _ (zfNat_mem_omega i), ← zfNat_mem_natSet.{u},
          ← onesOf_seg, onesOf, ZFSet.mem_sep, and_iff_right (zfNat_mem_omega i)]
    have hone (J : ℕ) {A : ZFSet.{u}} (hA : A ∈ (hf J).toFinset) :
        ∑' n, coins {x | seg x n ∈ A} ≤ ((4 ^ (J + 1) : ℕ) : ℝ≥0∞)⁻¹ := by
      obtain ⟨hAS, q, -, hq, d, hd, hAd, hi⟩ := (hf J).mem_toFinset.mp hA
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      obtain rfl := hκ.eq hq
      obtain ⟨hAV, hAB⟩ := (mem_powersetIn hB).mp (ZFSet.pair_mem_prod.mp (hS.sub hAS)).2
      rw [tsum_eq_single d fun n hn ↦ ?_]
      · exact (hasInjectionIn_iff_coins hAV fun t ht ↦ ⟨hAB ht, hAd t ht⟩).mp hi
      · refine measure_mono_null (fun x hx ↦ hn ?_) measure_empty
        exact zfNat_injective ((dom_seg x n).symm.trans (hAd _ hx))
    exact sparse_of_level_subset _ hcard hsub fun J A ↦ hone J
  obtain ⟨d, hd, hdc, hdr⟩ := exists_nullCode_of_sparse hΦ hsparse
  refine ⟨d, hd, hdc, fun r hr hrc ↦ hdr r hr fun k₀ hk₀ ↦ ?_⟩
  obtain ⟨k₀, rfl⟩ := mem_omega_iff.mp hk₀
  obtain ⟨x, hx⟩ := exists_point hr
  obtain ⟨j, hj, hjF⟩ : ∃ j ≥ k₀, seg x (a (j + 2)) ∈ apply F (zfNat j) := by
    by_contra! hno
    have key (i : ℕ) : seg x (a (k₀ + i + 2)) ∈ T (a (k₀ + 1)) := by
      induction i with
      | zero =>
        by_contra h
        exact hno k₀ le_rfl ((hFn _ _).mpr (.inl h))
      | succ i ih =>
        by_contra h
        exact hno (k₀ + i + 1) (by omega) ((hFn _ _).mpr (.inr
          ⟨_, Nat.lt_succ_of_le (hmono.monotone (by omega)), h, ih⟩))
    refine hrc (a (k₀ + 1)) fun t ht htr ↦ ?_
    obtain ⟨n, hn⟩ := seq_dom ht
    have := hmono.id_le (k₀ + n + 2)
    have h := seg_mem_of_le (hTt _) (show n ≤ _ by simp only [id] at this; omega) (key n)
    rwa [eq_seg ht hr htr hn (hx n).1]
  refine ⟨_, zfNat_mem_omega (a (j + 2)), zfNat_mem_iff.mpr ?_, ?_⟩
  · have := hmono.id_le (j + 2); simp only [id] at this; omega
  rw [(hx _).2]
  have hjA := apply_mem_codomain hFF (zfNat_mem_omega j)
  refine pair_mem_pairSep.mpr ⟨zfNat_mem_omega _, (mem_powersetIn hw).mpr
    ⟨mem_of_subset_zfNat (m := a (j + 2)) ?_, natSet_subset _⟩, _, zfNat_mem_omega j, _, hjA,
    hFS (pair_apply_mem (isFunction_of_isFunc hFF) ((dom_eq_of_isFunc hFF).symm ▸
      zfNat_mem_omega j)), ⟨_, zfNat_mem_omega _, hκ.val j, _, zfNat_mem_omega (a (j + 2)),
      fun t ht ↦ (hFd j ht).2, ?_⟩, _, hjF, dom_seg _ _, fun i hi ↦ ?_⟩
  · rw [← natSet_inter_zfNat]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2
  · exact (hasInjectionIn_iff_coins (TransitiveModel.trans hP hjA) fun t ht ↦ hFd j ht).mpr (hFc j)
  · rw [← onesOf_seg, onesOf, ZFSet.mem_sep, and_iff_right hi]

/-- **Sierpiński sets.** Each Sierpiński set of the ground model stays a Sierpiński set in an
extension with the same `ω₁` and the slalom property. -/
theorem Slalom.preserves_sierpinskiSet (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V)
    (hs : Slalom V W) {L : ZFSet.{u}} (hL : L ∈ V) (hLc : ¬ IsCountableIn V L)
    (hLs : L ⊆ cantorRealsIn V) (hLn : ∀ c ∈ V, IsNullCodeIn V c →
      IsCountableIn V (ZFSet.sep (fun x ↦ InNullCode x c) L)) :
    L ∈ W ∧ ¬ IsCountableIn W L ∧ L ⊆ cantorRealsIn W ∧ ∀ c ∈ W, IsNullCodeIn W c →
      IsCountableIn W (ZFSet.sep (fun x ↦ InNullCode x c) L) := by
  have hsep {U : Set ZFSet.{u}} [TransitiveModel U] (hLU : L ∈ U) {c : ZFSet.{u}}
      (hc : IsNullCodeIn U c) : ZFSet.sep (fun x ↦ InNullCode x c) L ∈ U :=
    let ⟨h, hF⟩ := (mem_funsIn omega_mem (powersetIn_mem rndBinSeqs_mem)).mp hc.1
    sep_inNullCode_mem hLU h hF
  refine ⟨hVW hL, not_isCountableIn_of_aleph1_eq hVW h1 hL hLc,
    fun _ hx ↦ cantorRealsIn_mono hVW (hLs hx), fun c _ hc ↦ ?_⟩
  obtain ⟨d, hd, hdc, hcd⟩ := hs.exists_nullCode hVW hc
  obtain ⟨f, hf, hi⟩ := hLn d hd hdc
  exact isCountableIn_of_subset (hsep (hVW hL) hc) (hVW (hsep hL hdc)) (fun x hx ↦ by
    obtain ⟨hxL, hx⟩ := ZFSet.mem_sep.mp hx
    exact ZFSet.mem_sep.mpr ⟨hxL, hcd x (mem_cantorRealsIn.mp (hLs hxL)).2 hx⟩) ⟨f, hVW hf, hi⟩

/-- The slalom property over a model of CH gives a Sierpiński set. -/
theorem Slalom.existsSierpinskiSetIn (hVW : V ⊆ W) (hCH : CHIn V) (h1 : aleph1In W = aleph1In V)
    (hs : Slalom V W) : ExistsSierpinskiSetIn W :=
  let ⟨L, hL, hLc, hLs, hLn⟩ := chIn_implies_existsSierpinskiSetIn hCH
  ⟨L, hs.preserves_sierpinskiSet hVW h1 hL hLc hLs hLn⟩

end TopologyByExample.Forcing.PartitionForcing
