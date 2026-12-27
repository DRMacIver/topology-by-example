/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DyadicStepFunctions
public import TopologyByExample.Axioms.CichonDiagram
import TopologyByExample.Theorems.UniverseProperties.TwoColumnNull
import Mathlib.Analysis.Real.OfDigits
import Mathlib.Data.Set.Card.Arithmetic
import all Mathlib.MeasureTheory.Measure.Stieltjes

/-!
# Combinatorial codes for null sets

Let `F` be a set of pairs `(n, s)`, where `s` is a set of numbers below `n`. The set `x` of natural
numbers *is hit* by `F` if `(n, x ∩ n) ∈ F` for infinitely many `n`. We call `F` *sparse* if a set
`y` of numbers below `m` has, on average, at most one `n < m` with `(n, y ∩ n) ∈ F`. The sets which
are hit by a sparse family form a null set in the Cantor space, and each null set is contained in
one of this kind. Hence the equation `cov(𝒩) = 𝔠` says that at least `𝔠` sparse families are needed
to hit all sets of natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open MeasureTheory Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.NullCodes

/-- The set `x` is hit by the family `F` if `(n, x ∩ n) ∈ F` for infinitely many `n`. -/
@[expose] def Hit (F : Set (ℕ × Set ℕ)) (x : Set ℕ) : Prop :=
  ∀ k, ∃ n, k < n ∧ (n, x ∩ Iio n) ∈ F

/-- The pairs `(n, y)` with `n < m` and `y` a set of numbers below `m` such that `(n, y ∩ n)`
belongs to `F`. -/
@[expose] def hits (F : Set (ℕ × Set ℕ)) (m : ℕ) : Set (ℕ × Set ℕ) :=
  {p | p.1 < m ∧ p.2 ⊆ Iio m ∧ (p.1, p.2 ∩ Iio p.1) ∈ F}

/-- The family `F` is sparse if, for each `m`, there are at most `2 ^ m` pairs `(n, y)` with `n < m`
and `y` a set of numbers below `m` such that `(n, y ∩ n)` belongs to `F`. -/
@[expose] def Sparse (F : Set (ℕ × Set ℕ)) : Prop :=
  ∀ m, (hits F m).encard ≤ 2 ^ m

/-! ### Counting and measure -/

open DyadicSteps hiding extend

/-- The places at which `x` has the value `true`. -/
@[expose] def supp (x : ℕ → Bool) : Set ℕ := {n | x n = true}

/-- The sequences whose first `n` values are listed in `F`. -/
@[expose] def level (F : Set (ℕ × Set ℕ)) (n : ℕ) : Set (ℕ → Bool) := {x | (n, supp x ∩ Iio n) ∈ F}

theorem coins_initial (n : ℕ) (S : Set (Fin n → Bool)) :
    coins (initial n ⁻¹' S) = S.encard * (2 ^ n : ℝ≥0∞)⁻¹ := by
  classical
  have h (a : Fin n → Bool) : coins (initial n ⁻¹' {a}) = (2 ^ n : ℝ≥0∞)⁻¹ := by
    rw [← ENNReal.ofReal_toReal (measure_ne_top coins (initial n ⁻¹' {a})), ← measureReal_def,
      coins_cylinder, one_div, inv_pow, ENNReal.ofReal_inv_of_pos (by positivity)]
    simp [ENNReal.ofReal_pow]
  have hS : initial n ⁻¹' S = ⋃ a ∈ S.toFinset, initial n ⁻¹' {a} := by ext; simp
  rw [hS, measure_biUnion_finset
    (fun a _ b _ hab ↦ (disjoint_singleton.mpr hab).preimage _)
    fun a _ ↦ (isClopen_cylinder n _).isOpen.measurableSet]
  simp [h, Set.encard_eq_coe_toFinset_card]

private theorem supp_inter {n : ℕ} {x y : ℕ → Bool} (h : ∀ i < n, x i = y i) :
    supp x ∩ Iio n = supp y ∩ Iio n := by
  ext i
  simp only [supp, mem_inter_iff, mem_ofPred_eq, mem_Iio]
  exact and_congr_left fun hi ↦ by rw [h i hi]

theorem level_eq (F : Set (ℕ × Set ℕ)) {n m : ℕ} (h : n ≤ m) :
    level F n = initial m ⁻¹' {a | DyadicSteps.extend a ∈ level F n} := by
  ext x
  have : supp (DyadicSteps.extend (initial m x)) ∩ Iio n = supp x ∩ Iio n :=
    supp_inter fun i hi ↦ by simp [DyadicSteps.extend, initial, hi.trans_le h]
  simp only [level, mem_preimage, mem_ofPred_eq, this]

private theorem measurable_level (F : Set (ℕ × Set ℕ)) (n : ℕ) : MeasurableSet (level F n) := by
  rw [level_eq F le_rfl]
  exact (isClopen_cylinder n _).isOpen.measurableSet

private theorem encard_hits (F : Set (ℕ × Set ℕ)) (m : ℕ) :
    ((hits F m).encard : ℝ≥0∞) = 2 ^ m * ∑ n ∈ Finset.range m, coins (level F n) := by
  classical
  let e (n : ℕ) (a : Fin m → Bool) : ℕ × Set ℕ := (n, supp (DyadicSteps.extend a))
  have hinj (n : ℕ) : Function.Injective (e n) := fun a b hab ↦ by
    have h := (Prod.ext_iff.mp hab).2
    ext i
    have hi : DyadicSteps.extend a i = true ↔ DyadicSteps.extend b i = true := Set.ext_iff.mp h i
    simpa [DyadicSteps.extend] using Bool.eq_iff_iff.mpr hi
  have hE : hits F m = ⋃ n ∈ Finset.range m, e n '' {a | DyadicSteps.extend a ∈ level F n} := by
    ext ⟨n, y⟩
    simp only [hits, mem_ofPred_eq, mem_iUnion, Finset.mem_range, mem_image]
    constructor
    · rintro ⟨hn, hy, h⟩
      have hs : supp (DyadicSteps.extend fun i : Fin m ↦ decide (i.val ∈ y)) = y := by
        ext i
        by_cases hi : i < m
        · simp [supp, DyadicSteps.extend, hi]
        · simpa [supp, DyadicSteps.extend, hi] using fun h ↦ hi (hy h)
      refine ⟨n, hn, fun i ↦ decide (i.val ∈ y), ?_, by simp only [e, hs]⟩
      simpa only [level, mem_ofPred_eq, hs] using h
    · rintro ⟨n', hn, a, ha, hae⟩
      obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp hae
      refine ⟨hn, fun i hi ↦ ?_, ha⟩
      by_contra h
      simp only [mem_Iio] at h
      simp [e, supp, DyadicSteps.extend, h] at hi
  have hd : (Finset.range m : Set ℕ).PairwiseDisjoint fun n ↦
      e n '' {a | DyadicSteps.extend a ∈ level F n} := by
    intro n _ k _ hnk
    refine disjoint_left.mpr ?_
    rintro _ ⟨a, -, rfl⟩ ⟨b, -, hb⟩
    exact hnk (Prod.ext_iff.mp hb).1.symm
  have hc : (hits F m).encard =
      ∑ n ∈ Finset.range m, {a : Fin m → Bool | DyadicSteps.extend a ∈ level F n}.encard := by
    rw [hE, ← Finset.set_biUnion_coe, (Finset.finite_toSet _).encard_biUnion hd,
      finsum_mem_coe_finset]
    exact Finset.sum_congr rfl fun n _ ↦ (hinj n).encard_image _
  rw [hc, Finset.mul_sum, ← ENat.toENNRealRingHom_apply, map_sum]
  refine Finset.sum_congr rfl fun n hn ↦ ?_
  rw [(congrArg coins (level_eq F (Finset.mem_range.mp hn).le)).trans (coins_initial m _), mul_comm,
    mul_assoc, ENNReal.inv_mul_cancel (by simp) (by simp), mul_one]
  rfl

theorem sparse_iff (F : Set (ℕ × Set ℕ)) : Sparse F ↔ ∑' n, coins (level F n) ≤ 1 := by
  have h (m : ℕ) : (hits F m).encard ≤ 2 ^ m ↔ ∑ n ∈ Finset.range m, coins (level F n) ≤ 1 := by
    have h1 := encard_hits F m
    rw [← ENat.toENNReal_le, h1]
    push_cast
    conv_lhs => rw [← mul_one (2 ^ m : ℝ≥0∞), mul_assoc, one_mul]
    exact ENNReal.mul_le_mul_iff_right (by simp) (by simp)
  rw [Sparse, forall_congr' h]
  exact ⟨fun h ↦ ENNReal.tsum_le_of_sum_range_le h, fun h m ↦ (sum_le_tsum _).trans h⟩

/-- Almost no point of the Cantor space is hit by a sparse family. -/
theorem coins_hit {F : Set (ℕ × Set ℕ)} (hF : Sparse F) :
    coins {x | Hit F (supp x)} = 0 := by
  refine measure_mono_null (fun x hx ↦ ?_)
    (measure_limsup_atTop_eq_zero ((((sparse_iff F).mp hF).trans_lt ENNReal.one_lt_top).ne))
  rw [mem_limsup_iff_frequently_mem, frequently_atTop]
  exact fun k ↦ let ⟨n, hn, h⟩ := hx k; ⟨n, hn.le, h⟩

/-- All points of a null set of the Cantor space are hit by one sparse family. -/
theorem exists_sparse {H : Set (ℕ → Bool)} (hH : coins H = 0) :
    ∃ F, Sparse F ∧ ∀ x ∈ H, Hit F (supp x) := by
  have hU (j : ℕ) : ∃ U ⊇ H, IsOpen U ∧ coins U < (2 ^ (j + 1) : ℝ≥0∞)⁻¹ :=
    H.exists_isOpen_lt_of_lt _ (by rw [hH]; simp)
  choose U hHU hUo hUm using hU
  let cyl (n : ℕ) (x : ℕ → Bool) : Set (ℕ → Bool) := initial n ⁻¹' {initial n x}
  let B (j n : ℕ) : Set (ℕ → Bool) := {x | cyl n x ⊆ U j ∧ ∀ k < n, ¬ cyl k x ⊆ U j}
  have hcyl {n k : ℕ} (hk : k ≤ n) {x y : ℕ → Bool} (h : supp x ∩ Iio n = supp y ∩ Iio n) :
      cyl k x = cyl k y := by
    have : initial k x = initial k y := funext fun i ↦ by
      have hi := Set.ext_iff.mp h i
      simp only [supp, mem_inter_iff, mem_ofPred_eq, mem_Iio, i.isLt.trans_le hk, and_true] at hi
      exact Bool.eq_iff_iff.mpr hi
    simp only [cyl, this]
  let F : Set (ℕ × Set ℕ) := {p | ∃ j, ∃ x ∈ B j p.1, p.2 = supp x ∩ Iio p.1}
  have hl (n : ℕ) : level F n = ⋃ j, B j n := by
    ext x
    simp only [level, F, mem_ofPred_eq, mem_iUnion]
    refine exists_congr fun j ↦ ⟨?_, fun h ↦ ⟨x, h, rfl⟩⟩
    rintro ⟨y, hy, h⟩
    exact ⟨hcyl le_rfl h ▸ hy.1, fun k hk ↦ hcyl hk.le h ▸ hy.2 k hk⟩
  have hBm (j n : ℕ) : MeasurableSet (B j n) := by
    have : B j n = initial n ⁻¹' (initial n '' B j n) := by
      refine (subset_preimage_image _ _).antisymm ?_
      rintro x ⟨y, hy, h⟩
      have h' : supp x ∩ Iio n = supp y ∩ Iio n :=
        supp_inter fun i hi ↦ (congrFun h ⟨i, hi⟩).symm
      exact ⟨hcyl le_rfl h' ▸ hy.1, fun k hk ↦ hcyl hk.le h' ▸ hy.2 k hk⟩
    rw [this]
    exact (isClopen_cylinder n _).isOpen.measurableSet
  have hself (n : ℕ) (x : ℕ → Bool) : x ∈ cyl n x := rfl
  have hB (j : ℕ) : ∑' n, coins (B j n) ≤ coins (U j) := by
    rw [← measure_iUnion _ (hBm j)]
    · exact measure_mono (iUnion_subset fun n x hx ↦ hx.1 (hself n x))
    · intro n k hnk
      refine disjoint_left.mpr fun x hx hx' ↦ ?_
      rcases hnk.lt_or_gt with h | h
      exacts [hx'.2 _ h hx.1, hx.2 _ h hx'.1]
  refine ⟨F, (sparse_iff F).mpr ?_, fun x hx k ↦ ?_⟩
  · calc
      ∑' n, coins (level F n) ≤ ∑' n, ∑' j, coins (B j n) :=
        tsum_le_tsum fun n ↦ (hl n ▸ measure_iUnion_le _)
      _ = ∑' j, ∑' n, coins (B j n) := tsum_comm
      _ ≤ ∑' j : ℕ, (2 ^ (j + 1) : ℝ≥0∞)⁻¹ :=
        tsum_le_tsum fun j ↦ (hB j).trans (hUm j).le
      _ = 1 := by
        simp_rw [ENNReal.inv_pow]
        rw [ENNReal.tsum_geometric_add_one, ENNReal.one_sub_inv_two, inv_inv]
        exact ENNReal.inv_mul_cancel (by simp) (by simp)
  · have he : ∃ n, cyl n x ⊆ U k := by
      obtain ⟨_, ⟨y, n, rfl⟩, hy, hs⟩ := (PiNat.isTopologicalBasis_cylinders fun _ : ℕ ↦ Bool)
        |>.exists_subset_of_mem_open (hHU k hx) (hUo k)
      refine ⟨n, fun z hz ↦ hs (PiNat.mem_cylinder_iff.mpr fun i hi ↦ ?_)⟩
      exact (congrFun (show initial n z = initial n x from hz) ⟨i, hi⟩).trans
        (PiNat.mem_cylinder_iff.mp hy i hi)
    classical
    refine ⟨Nat.find he, ?_, k, x, ⟨Nat.find_spec he, fun i hi ↦ Nat.find_min he hi⟩, rfl⟩
    have h1 : coins (cyl (Nat.find he) x) = (2 ^ Nat.find he : ℝ≥0∞)⁻¹ := by
      simp [cyl, coins_initial]
    have h2 := (measure_mono (Nat.find_spec he)).trans_lt (hUm k)
    rw [h1, ENNReal.inv_lt_inv] at h2
    by_contra! hk
    exact h2.not_ge (pow_le_pow_right₀ one_le_two (hk.trans k.le_succ))

/-! ### Binary expansions -/

/-- The bit with the value of `b`. -/
@[expose] def bit (b : Bool) : Fin 2 := if b then 1 else 0

private theorem bit_injective : Function.Injective bit := by decide

/-- The real number with the given binary digits. -/
@[expose] noncomputable def binary (x : ℕ → Bool) : ℝ := Real.ofDigits fun n ↦ bit (x n)

private theorem continuous_binary : Continuous binary :=
  Real.continuous_ofDigits.comp
    (continuous_pi fun n ↦ (continuous_of_discreteTopology (f := bit)).comp (continuous_apply n))

/-- The number with the given binary digits, the first digit being the largest. -/
private def value (n : ℕ) (a : Fin n → Bool) : ℕ :=
  (finFunctionFinEquiv fun i : Fin n ↦ bit (a i.rev) : Fin (2 ^ n))

private theorem value_injective (n : ℕ) : Function.Injective (value n) := fun a b h ↦ by
  have h := finFunctionFinEquiv.injective (Fin.val_injective h)
  ext i
  exact bit_injective (by simpa using congrFun h i.rev)

private theorem value_le (n : ℕ) (x : ℕ → Bool) :
    (value n (initial n x) : ℝ) ≤ 2 ^ n * binary x ∧
      2 ^ n * binary x ≤ value n (initial n x) + 1 := by
  have h : 2 ^ n * binary x =
      value n (initial n x) + Real.ofDigits fun i ↦ bit (x (i + n)) := by
    rw [binary, Real.ofDigits_eq_sum_add_ofDigits _ n, mul_add, ← mul_assoc, Nat.cast_ofNat,
      mul_inv_cancel₀ (by positivity), one_mul, value, finFunctionFinEquiv_apply, Finset.mul_sum,
      Finset.sum_range, ← Equiv.sum_comp Fin.revPerm]
    push_cast
    congr 1
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    simp only [Real.ofDigitsTerm, Fin.revPerm_apply, initial, Nat.cast_ofNat]
    have hi : (2 : ℝ) ^ n = 2 ^ (i : ℕ) * 2 ^ ((i.rev : ℕ) + 1) := by
      rw [← pow_add]
      congr 1
      have := i.isLt
      rw [Fin.val_rev]
      omega
    rw [hi]
    field_simp
  rw [h]
  exact ⟨le_add_of_nonneg_right (Real.ofDigits_nonneg _),
    add_le_add_right (Real.ofDigits_le_one _) _⟩

private theorem coins_binary_Ioc (a b : ℝ) :
    coins (binary ⁻¹' Ioc a b) ≤ ENNReal.ofReal (b - a) := by
  rcases lt_or_ge b a with hab | hab
  · simp [Ioc_eq_empty hab.not_gt]
  have h (n : ℕ) : coins (binary ⁻¹' Ioc a b) ≤ ENNReal.ofReal (b - a + 2 * (1 / 2) ^ n) := by
    let S : Set (Fin n → Bool) :=
      {c | (2 ^ n * a - 1 : ℝ) ≤ value n c ∧ (value n c : ℝ) ≤ 2 ^ n * b}
    have hsub : binary ⁻¹' Ioc a b ⊆ initial n ⁻¹' S := fun x hx ↦ by
      obtain ⟨h1, h2⟩ := value_le n x
      have h3 := mul_le_mul_of_nonneg_left hx.1.le (by positivity : (0 : ℝ) ≤ 2 ^ n)
      have h4 := mul_le_mul_of_nonneg_left hx.2 (by positivity : (0 : ℝ) ≤ 2 ^ n)
      exact ⟨by linarith, h1.trans h4⟩
    have hS : (S.ncard : ℝ) ≤ 2 ^ n * (b - a) + 2 := by
      let f (c : Fin n → Bool) : ℤ := value n c
      have hf : Function.Injective f := Nat.cast_injective.comp (value_injective n)
      have h1 : S.ncard ≤ (Finset.Icc ⌈(2 ^ n * a - 1 : ℝ)⌉ ⌊(2 ^ n * b : ℝ)⌋).card := by
        rw [← ncard_image_of_injective S hf, ← ncard_coe_finset]
        refine ncard_le_ncard ?_ (Finset.finite_toSet _)
        rintro _ ⟨c, hc, rfl⟩
        rw [Finset.coe_Icc]
        exact ⟨Int.ceil_le.mpr (by simpa [f] using hc.1),
          Int.le_floor.mpr (by simpa [f] using hc.2)⟩
      refine (Nat.cast_le.mpr h1).trans ?_
      have h2 := Int.floor_le (2 ^ n * b : ℝ)
      have h3 := Int.le_ceil (2 ^ n * a - 1 : ℝ)
      have h4 := mul_le_mul_of_nonneg_left hab (by positivity : (0 : ℝ) ≤ 2 ^ n)
      rw [Int.card_Icc, ← Int.cast_natCast (R := ℝ), Int.toNat_eq_max]
      push_cast
      refine max_le (by linarith) (by linarith)
    refine (measure_mono hsub).trans ?_
    have h5 : (S.encard : ℝ≥0∞) * (2 ^ n)⁻¹ = ENNReal.ofReal (S.ncard * (1 / 2) ^ n) := by
      have h6 : (S.encard : ℝ≥0∞) = (S.ncard : ℝ≥0∞) := by
        rw [← (toFinite S).cast_ncard_eq]
        exact ENat.toENNReal_coe _
      rw [h6, ENNReal.ofReal_mul (by positivity), ENNReal.ofReal_natCast, one_div, inv_pow,
        ENNReal.ofReal_inv_of_pos (by positivity), ENNReal.ofReal_pow (by positivity)]
      simp
    rw [coins_initial, h5]
    refine ENNReal.ofReal_le_ofReal ((mul_le_mul_of_nonneg_right hS (by positivity)).trans_eq ?_)
    rw [add_mul, mul_right_comm, ← mul_pow]
    norm_num
  have ht : Tendsto (fun n : ℕ ↦ ENNReal.ofReal (b - a + 2 * (1 / 2) ^ n)) atTop
      (𝓝 (ENNReal.ofReal (b - a))) := by
    refine ENNReal.tendsto_ofReal ?_
    simpa using ((tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
      (by norm_num)).const_mul 2).const_add (b - a)
  exact ge_of_tendsto' ht h

/-- The binary expansions of the members of a null set of reals form a null set. -/
theorem coins_binary {N : Set ℝ} (hN : volume N = 0) : coins (binary ⁻¹' N) = 0 := by
  have h : (OuterMeasure.map binary coins.toOuterMeasure) ≤ StieltjesFunction.id.outer := by
    refine OuterMeasure.le_ofFunction.mpr fun s ↦ ?_
    rw [StieltjesFunction.length_eq]
    refine le_iInf₂ fun a b ↦ le_iInf fun hs ↦ ?_
    exact (measure_mono (preimage_mono fun x hx ↦ hs ⟨hx, not_isBot x⟩)).trans
      (coins_binary_Ioc a b)
  rw [Real.volume_val, StieltjesFunction.measure] at hN
  exact le_antisymm ((h N).trans_eq hN) zero_le

/-- The equation `cov(𝒩) = 𝔠` says that at least `𝔠` sparse families are needed to hit all sets of
natural numbers. -/
theorem nullCoveringNumber_eq_continuum_iff :
    CardinalCharacteristics.nullCoveringNumber = Cardinal.continuum ↔
      ∀ D : Set (Set (ℕ × Set ℕ)), (∀ F ∈ D, Sparse F) → (∀ x, ∃ F ∈ D, Hit F x) →
        Cardinal.continuum ≤ Cardinal.mk D := by
  have hs (x : Set ℕ) : supp (fun n ↦ @decide (n ∈ x) (Classical.dec _)) = x := by
    ext; simp [supp]
  constructor
  · intro h D hD hx
    rw [← h]
    by_contra! hlt
    obtain ⟨y, hy⟩ := SetTheory.exists_forall_of_cardinal_lt_nullCoveringNumber coins hlt
      (p := fun F y ↦ ¬ Hit F.val (supp y)) fun F ↦ by
        simpa [ae_iff] using coins_hit (hD F.val F.property)
    obtain ⟨F, hF, h⟩ := hx (supp y)
    exact hy ⟨F, hF⟩ h
  · intro h
    refine CardinalCharacteristics.nullCoveringNumber_le_continuum.antisymm ?_
    obtain ⟨ℱ, hℱ, hcov, hc⟩ : CardinalCharacteristics.nullCoveringNumber ∈
        {κ | ∃ ℱ : Set (Set ℝ), (∀ N ∈ ℱ, volume N = 0) ∧ ⋃₀ ℱ = univ ∧ Cardinal.mk ℱ = κ} :=
      csInf_mem ⟨_, range fun x : ℝ ↦ {x}, by simp, by ext; simp, rfl⟩
    choose F hF hFx using fun N : ℱ ↦ exists_sparse (coins_binary (hℱ N N.property))
    refine (h (range F) (forall_mem_range.mpr hF) fun x ↦ ?_).trans
      (Cardinal.mk_range_le.trans hc.le)
    obtain ⟨N, hN, hxN⟩ := mem_sUnion.mp
      (hcov.symm ▸ mem_univ (binary fun n ↦ @decide (n ∈ x) (Classical.dec _)))
    exact ⟨_, mem_range_self ⟨N, hN⟩, hs x ▸ hFx ⟨N, hN⟩ _ hxN⟩

end TopologyByExample.NullCodes
