/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Pieces
public import TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import TopologyByExample.Forcing.ColumnModels.RandomDensity
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# Independent fair bits

We consider sequences of independent fair bits. If an event `A` has conditional probability at
least `3 / 4` given each of `k` of the bits, up to the choice of a common value, then `k` times the
probability of `A` is at most `4`. This is a form of Bessel's inequality. Moreover, each event of
positive probability has conditional probability close to one given some initial segment.

The argument is that of the notes on models with one random real in pull request 1717 of this
repository, by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneRandom

open MeasureTheory PartitionTight Filter

/-- Independent fair bits, one for each natural number. -/
def bits : Measure (ℕ → Bool) := Measure.infinitePi fun _ ↦ fairCoin

instance : IsProbabilityMeasure bits := by
  unfold bits
  infer_instance

/-- The points which extend the string. -/
def cyl (s : Str) : Set (ℕ → Bool) := {y | seg y s.length = s}

theorem mem_cyl {s : Str} {y : ℕ → Bool} : y ∈ cyl s ↔ seg y s.length = s := Iff.rfl

/-- The probability of prescribed values at finitely many places. -/
theorem bits_values (F : Finset ℕ) (v : ℕ → Bool) :
    bits.real {y | ∀ i ∈ F, y i = v i} = 2⁻¹ ^ F.card := by
  have h : {y : ℕ → Bool | ∀ i ∈ F, y i = v i} = Set.pi (F : Set ℕ) fun i ↦ {v i} := by
    ext y
    simp [Set.mem_pi]
  rw [h, measureReal_def, bits, Measure.infinitePi_pi _ fun _ _ ↦ (Set.toFinite _).measurableSet]
  simp [fairCoin_singleton]

theorem measurableSet_values (F : Finset ℕ) (v : ℕ → Bool) :
    MeasurableSet {y : ℕ → Bool | ∀ i ∈ F, y i = v i} := by
  have h : {y : ℕ → Bool | ∀ i ∈ F, y i = v i} = Set.pi (F : Set ℕ) fun i ↦ {v i} := by
    ext y
    simp [Set.mem_pi]
  exact h ▸ .pi F.countable_toSet fun _ _ ↦ (Set.toFinite _).measurableSet

private theorem cyl_eq (s : Str) :
    cyl s = {y | ∀ i ∈ Finset.range s.length, y i = s.getD i false} := by
  ext y
  simp only [cyl, Set.mem_ofPred_eq, Finset.mem_range]
  constructor
  · intro h i hi
    have := congrArg (fun t : Str ↦ t.getD i false) h
    simpa [seg, hi] using this
  · intro h
    refine List.ext_getElem (by simp) fun i h1 h2 ↦ ?_
    simpa [seg, h2] using h i h2

theorem measurableSet_cyl (s : Str) : MeasurableSet (cyl s) := cyl_eq s ▸ measurableSet_values _ _

/-- The probability of an initial segment. -/
theorem bits_cyl (s : Str) : bits.real (cyl s) = 2⁻¹ ^ s.length := by
  rw [cyl_eq, bits_values, Finset.card_range]

/-- The initial segments of a given length are measurable. -/
theorem measurableSet_seg (L : ℕ) (D : Str → Prop) : MeasurableSet {y | D (seg y L)} := by
  have h : {y : ℕ → Bool | D (seg y L)} = ⋃ s ∈ {s : Str | s.length = L ∧ D s}, cyl s := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion, cyl]
    exact ⟨fun h ↦ ⟨seg y L, ⟨by simp, h⟩, by simp⟩, fun ⟨s, ⟨hl, h⟩, hs⟩ ↦ by rwa [← hl, hs]⟩
  rw [h]
  exact .biUnion (Set.to_countable _) fun s _ ↦ measurableSet_cyl s

/-- The probability of an event given by a list of initial segments. -/
theorem bits_list {l : List Str} (hl : l.Nodup) {L : ℕ} (h : ∀ s ∈ l, s.length = L) :
    bits.real {y | seg y L ∈ l} = l.length / 2 ^ L := by
  classical
  have he : {y : ℕ → Bool | seg y L ∈ l} = ⋃ s ∈ l.toFinset, cyl s := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion, List.mem_toFinset, cyl, exists_prop]
    exact ⟨fun hy ↦ ⟨_, hy, by simp⟩, fun ⟨s, hs, hy⟩ ↦ by rw [h s hs] at hy; rwa [hy]⟩
  rw [he, measureReal_biUnion_finset (fun s hs t ht hst ↦ ?_) fun s _ ↦ measurableSet_cyl s]
  · rw [Finset.sum_congr rfl fun s hs ↦ (bits_cyl s).trans
      (by rw [h s (List.mem_toFinset.mp hs)]), Finset.sum_const,
      List.toFinset_card_of_nodup hl, nsmul_eq_mul, inv_pow, div_eq_mul_inv]
  · refine Set.disjoint_left.mpr fun y hy hy' ↦ hst ?_
    have h1 := h s (by simpa using hs)
    have h2 := h t (by simpa using ht)
    simp only [cyl, Set.mem_ofPred_eq, h1, h2] at hy hy'
    exact hy.symm.trans hy'

/-! ### Bessel's inequality -/

/-- The sign of the bit with index `i`, relative to `b`. -/
private def sgn (b : Bool) (i : ℕ) (y : ℕ → Bool) : ℝ := if y i = b then 1 else -1

private theorem measurableSet_bit (i : ℕ) (b : Bool) : MeasurableSet {y : ℕ → Bool | y i = b} :=
  (measurable_pi_apply (X := fun _ : ℕ ↦ Bool) i) (measurableSet_singleton b)

private theorem integral_ind {A : Set (ℕ → Bool)} (hA : MeasurableSet A) :
    ∫ y, A.indicator (fun _ ↦ (1 : ℝ)) y ∂bits = bits.real A := integral_indicator_one hA

private theorem sgn_eq (b : Bool) (i : ℕ) :
    sgn b i = fun y ↦ 2 * {y : ℕ → Bool | y i = b}.indicator (fun _ ↦ (1 : ℝ)) y - 1 := by
  funext y
  by_cases h : y i = b <;> simp [sgn, h]
  norm_num

private theorem measurable_sgn (b : Bool) (i : ℕ) : Measurable (sgn b i) :=
  .ite (measurableSet_bit i b) measurable_const measurable_const

private theorem abs_sgn (b : Bool) (i : ℕ) (y : ℕ → Bool) : |sgn b i y| = 1 := by
  unfold sgn; split <;> simp

private theorem integrable_of_bound {f : (ℕ → Bool) → ℝ} (hf : Measurable f) (C : ℝ)
    (h : ∀ y, |f y| ≤ C) : Integrable f bits :=
  .of_bound hf.aestronglyMeasurable C (.of_forall h)

private theorem integral_sgn_mul (b : Bool) {i j : ℕ} (hij : i ≠ j) :
    ∫ y, sgn b i y * sgn b j y ∂bits = 0 := by
  have hbit (i : ℕ) : bits.real {y | y i = b} = 2⁻¹ := by
    simpa using bits_values {i} fun _ ↦ b
  have h2 : bits.real ({y | y i = b} ∩ {y | y j = b}) = 4⁻¹ := by
    have := bits_values {i, j} fun _ ↦ b
    rw [Finset.card_pair hij] at this
    norm_num at this
    rw [show (4 : ℝ)⁻¹ = 1 / 4 by norm_num, ← this]
    rfl
  have hi := measurableSet_bit i b
  have hj := measurableSet_bit j b
  have h : ∀ y, sgn b i y * sgn b j y =
      4 * ({y | y i = b} ∩ {y | y j = b}).indicator (fun _ ↦ (1 : ℝ)) y -
        2 * {y : ℕ → Bool | y i = b}.indicator (fun _ ↦ (1 : ℝ)) y -
          2 * {y : ℕ → Bool | y j = b}.indicator (fun _ ↦ (1 : ℝ)) y + 1 := fun y ↦ by
    by_cases h1 : y i = b <;> by_cases h2 : y j = b <;> simp [sgn, h1, h2] <;> norm_num
  have hI {A : Set (ℕ → Bool)} (hA : MeasurableSet A) (c : ℝ) :
      Integrable (fun y ↦ c * A.indicator (fun _ ↦ (1 : ℝ)) y) bits :=
    ((integrable_const 1).indicator hA).const_mul c
  simp only [h]
  have e1 : Integrable (fun y ↦ 4 * ({y | y i = b} ∩ {y | y j = b}).indicator (fun _ ↦ (1 : ℝ)) y -
      2 * {y : ℕ → Bool | y i = b}.indicator (fun _ ↦ (1 : ℝ)) y) bits :=
    (hI (hi.inter hj) 4).sub (hI hi 2)
  have e2 : Integrable (fun y ↦ 4 * ({y | y i = b} ∩ {y | y j = b}).indicator (fun _ ↦ (1 : ℝ)) y -
      2 * {y : ℕ → Bool | y i = b}.indicator (fun _ ↦ (1 : ℝ)) y -
        2 * {y : ℕ → Bool | y j = b}.indicator (fun _ ↦ (1 : ℝ)) y) bits := e1.sub (hI hj 2)
  rw [integral_add e2 (integrable_const 1), integral_sub e1 (hI hj 2),
    integral_sub (hI (hi.inter hj) 4) (hI hi 2)]
  simp only [integral_const_mul, integral_ind hi, integral_ind hj,
    integral_ind (hi.inter hj), h2, hbit]
  simp

/-- **Bessel's inequality.** An event has a large correlation with few of the bits only. -/
theorem card_mul_le {A : Set (ℕ → Bool)} (hA : MeasurableSet A) (b : Bool) (I : Finset ℕ)
    (h : ∀ i ∈ I, 3 * bits.real A ≤ 4 * bits.real (A ∩ {y | y i = b})) :
    I.card * bits.real A ≤ 4 := by
  set p := bits.real A
  have hp0 : 0 ≤ p := measureReal_nonneg
  rcases hp0.eq_or_lt with hp | hp
  · rw [← hp]; norm_num
  let T (y : ℕ → Bool) : ℝ := ∑ i ∈ I, sgn b i y
  have hTm : Measurable T := Finset.measurable_sum _ fun i _ ↦ measurable_sgn b i
  have hTb (y) : |T y| ≤ I.card := (Finset.abs_sum_le_sum_abs _ _).trans (by simp [abs_sgn])
  have hT2 : ∫ y, T y ^ 2 ∂bits = I.card := by
    have h1 (y) : T y ^ 2 = ∑ i ∈ I, ∑ j ∈ I, sgn b i y * sgn b j y := by
      rw [sq, Finset.sum_mul_sum]
    have hint (i j : ℕ) : Integrable (fun y ↦ sgn b i y * sgn b j y) bits :=
      integrable_of_bound ((measurable_sgn b i).mul (measurable_sgn b j)) 1 fun y ↦ by
        rw [abs_mul, abs_sgn, abs_sgn, one_mul]
    simp only [h1]
    rw [integral_finsetSum _ fun i _ ↦ integrable_finsetSum _ fun j _ ↦ hint i j]
    simp only [integral_finsetSum _ fun j _ ↦ hint _ j]
    rw [Finset.sum_congr rfl fun i hi ↦ Finset.sum_eq_single_of_mem i hi fun j _ hj ↦
      integral_sgn_mul b hj.symm]
    have h2 (i y) : sgn b i y * sgn b i y = 1 := by unfold sgn; split <;> norm_num
    simp [h2]
  have hAi : Integrable (A.indicator fun _ ↦ (1 : ℝ)) bits := (integrable_const 1).indicator hA
  have hTA : I.card * p / 2 ≤ ∫ y, A.indicator (fun _ ↦ (1 : ℝ)) y * T y ∂bits := by
    have h1 (i : ℕ) (y) : A.indicator (fun _ ↦ (1 : ℝ)) y * sgn b i y =
        2 * (A ∩ {y | y i = b}).indicator (fun _ ↦ (1 : ℝ)) y -
          A.indicator (fun _ ↦ (1 : ℝ)) y := by
      by_cases h1 : y ∈ A <;> by_cases h2 : y i = b <;> simp [sgn, h1, h2]
      norm_num
    have hBi (i : ℕ) := (integrable_const (μ := bits) (1 : ℝ)).indicator
      (hA.inter (measurableSet_bit i b))
    have h2 (i : ℕ) : ∫ y, A.indicator (fun _ ↦ (1 : ℝ)) y * sgn b i y ∂bits =
        2 * bits.real (A ∩ {y | y i = b}) - p := by
      simp only [h1]
      rw [integral_sub ((hBi i).const_mul 2) hAi, integral_const_mul,
        integral_ind hA, integral_ind (hA.inter (measurableSet_bit i b))]
    simp only [T, Finset.mul_sum]
    rw [integral_finsetSum _ fun i _ ↦ by
      simp only [h1]; exact ((hBi i).const_mul 2).sub hAi]
    simp only [h2]
    rw [show (I.card : ℝ) * p / 2 = ∑ _i ∈ I, p / 2 by simp; ring]
    exact Finset.sum_le_sum fun i hi ↦ by linarith [h i hi]
  have hle : ∫ y, A.indicator (fun _ ↦ (1 : ℝ)) y * T y ∂bits ≤ p / 4 * I.card + 1 := by
    have hT2i : Integrable (fun y ↦ T y ^ 2) bits :=
      integrable_of_bound (hTm.pow_const 2) (I.card ^ 2) fun y ↦ by
        rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) (hTb y) 2
    calc
      _ ≤ ∫ y, (p / 4 * T y ^ 2 + 1 / p * A.indicator (fun _ ↦ (1 : ℝ)) y) ∂bits := by
        refine integral_mono ?_ ((hT2i.const_mul _).add (hAi.const_mul _)) fun y ↦ ?_
        · refine integrable_of_bound ((measurable_const.indicator hA).mul hTm) I.card fun y ↦ ?_
          by_cases h1 : y ∈ A
          · simpa [h1] using hTb y
          · simp [h1]
        · by_cases h1 : y ∈ A
          · have : 0 ≤ (p * T y - 2) ^ 2 / (4 * p) := by positivity
            have h2 : (p * T y - 2) ^ 2 / (4 * p) = p / 4 * T y ^ 2 + 1 / p - T y := by
              field_simp; ring
            simp only [Set.indicator_of_mem h1]
            linarith
          · simp only [Set.indicator_of_notMem h1]
            have : 0 ≤ p / 4 * T y ^ 2 := by positivity
            linarith
      _ = _ := by
        rw [integral_add (hT2i.const_mul _) (hAi.const_mul _), integral_const_mul,
          integral_const_mul, hT2, integral_ind hA,
          one_div_mul_cancel hp.ne']
  linarith

/-! ### Density -/

/-- An event of positive probability has a conditional probability close to one, given a suitable
initial segment. -/
theorem exists_dense {B : Set (ℕ → Bool)} (hB : MeasurableSet B) (h0 : bits.real B ≠ 0) {r : ℝ}
    (hr : r < 1) : ∃ s : Str, r * bits.real (cyl s) < bits.real (B ∩ cyl s) := by
  let G (m : ℕ) : Set ℕ := Set.Iio m
  have h := RandomDensity.ae_eventually_lt (ν := fun _ : ℕ ↦ fairCoin) (G := G)
    (fun _ _ h ↦ Set.Iio_subset_Iio h) (fun i ↦ ⟨i + 1, Nat.lt_succ_self i⟩) hB hr
  obtain ⟨y, hyB, hy⟩ : ∃ y ∈ B, ∀ᶠ m in atTop,
      r < bits.real {z | RandomDensity.merge (G m) y z ∈ B} := by
    by_contra! hno
    refine h0 ((measureReal_eq_zero_iff (measure_ne_top _ _)).mpr
      (measure_eq_zero_iff_ae_notMem.mpr ?_))
    filter_upwards [h] with y hy hyB using
      hno y hyB ((hy hyB).mono fun _ h ↦ not_le.mpr h)
  obtain ⟨m, hm⟩ := hy.exists
  refine ⟨seg y m, ?_⟩
  have h1 : (fun p : (ℕ → Bool) × (ℕ → Bool) ↦ RandomDensity.merge (G m) p.1 p.2) ⁻¹'
      (B ∩ cyl (seg y m)) = cyl (seg y m) ×ˢ {z | RandomDensity.merge (G m) y z ∈ B} := by
    ext ⟨x, z⟩
    have h2 : (∀ i ∈ Finset.range (seg y m).length, x i = (seg y m).getD i false) ↔
        ∀ i < m, x i = y i := by
      simp only [length_seg, Finset.mem_range]
      exact forall₂_congr fun i hi ↦ by simp [seg, hi]
    have h3 (w : ℕ → Bool) : w ∈ cyl (seg y m) ↔ ∀ i < m, w i = y i := by
      rw [cyl_eq]
      simp only [length_seg, Finset.mem_range, Set.mem_ofPred_eq]
      exact forall₂_congr fun i hi ↦ by simp [seg, hi]
    simp only [Set.mem_preimage, Set.mem_inter_iff, Set.mem_prod, h3, Set.mem_ofPred_eq]
    have h4 : (∀ i < m, RandomDensity.merge (G m) x z i = y i) ↔ ∀ i < m, x i = y i :=
      forall₂_congr fun i hi ↦ by rw [RandomDensity.merge_of_mem (show i ∈ G m from hi)]
    rw [h4, and_comm]
    refine and_congr_right fun hx ↦ ?_
    have : RandomDensity.merge (G m) x z = RandomDensity.merge (G m) y z := by
      funext i
      by_cases hi : i ∈ G m
      · rw [RandomDensity.merge_of_mem hi, RandomDensity.merge_of_mem hi, hx i hi]
      · rw [RandomDensity.merge_of_notMem hi, RandomDensity.merge_of_notMem hi]
    rw [this]
  have h2 : bits.real (B ∩ cyl (seg y m)) =
      bits.real (cyl (seg y m)) * bits.real {z | RandomDensity.merge (G m) y z ∈ B} := by
    have h3 := congrArg (fun μ : Measure (ℕ → Bool) ↦ μ.real (B ∩ cyl (seg y m)))
      (RandomDensity.map_merge (ν := fun _ : ℕ ↦ fairCoin) (G m))
    rw [map_measureReal_apply (RandomDensity.measurable_merge _) (hB.inter (measurableSet_cyl _)),
      h1, measureReal_prod_prod] at h3
    exact h3.symm
  rw [h2, mul_comm]
  exact mul_lt_mul_of_pos_left hm (by rw [bits_cyl]; positivity)

/-- The coin tosses indexed by the natural numbers are independent fair bits. -/
theorem map_coinMeasure : coinMeasure.{u}.map (fun x i ↦ x (zfNat i)) = bits := by
  classical
  have hm : Measurable fun (x : ZFSet.{u} → Bool) (i : ℕ) ↦ x (zfNat i) :=
    measurable_pi_iff.mpr fun i ↦ measurable_pi_apply _
  refine Measure.eq_infinitePi _ fun s t ht ↦ ?_
  rw [Measure.map_apply hm (.pi s.countable_toSet fun i _ ↦ ht i)]
  have h : (fun (x : ZFSet.{u} → Bool) (i : ℕ) ↦ x (zfNat i)) ⁻¹' Set.pi s t =
      Set.pi (s.image zfNat : Finset ZFSet.{u}) fun z ↦ t (Function.invFun zfNat z) := by
    ext x
    simp [Set.mem_pi, Function.leftInverse_invFun zfNat_injective _]
  rw [h, coinMeasure, Measure.infinitePi_pi _ fun _ _ ↦ (Set.toFinite _).measurableSet,
    Finset.prod_image fun i _ j _ h ↦ zfNat_injective h]
  simp [Function.leftInverse_invFun zfNat_injective _]

end TopologyByExample.Forcing.OneRandom
