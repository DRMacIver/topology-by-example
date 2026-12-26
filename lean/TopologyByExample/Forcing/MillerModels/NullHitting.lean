/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Theorems.HittingPrinciples
public import TopologyByExample.Theorems.UniverseProperties.AlphaHittingFamilies
import Mathlib.Data.Int.CardIntervalMod
import TopologyByExample.Theorems.MengerNotHurewicz
import TopologyByExample.Theorems.UniverseProperties.AlphaSplittingNumber
import TopologyByExample.Theorems.UniverseProperties.TwoColumnNull
import all TopologyByExample.Theorems.UniverseProperties.AlphaSplittingNumber
import all TopologyByExample.Theorems.UniverseProperties.TwoColumnNull

/-!
# Hitting families and the null ideal

Split the positive integers into the intervals from `2 ^ k` to `2 ^ (k + 1)`. For a function `u`
and a function `e` with `e k ≤ k`, take in the `k`th interval the numbers congruent to `u k` modulo
`2 ^ e k`.

* If `e k = k`, these sets have one point in each interval, and they form an ω-hitting family. A
  random choice of one point in each interval almost surely meets a given such set in a finite set.
  So `cov(𝒩) = ℵ₁` if every ω-hitting family has an ω-hitting subfamily of size at most `ℵ₁`.
* If `e` tends to infinity slowly, a random `u` gives a set meeting each of countably many given
  infinite sets in an infinite set. Fewer than `𝔟` functions `e` all grow fast enough on some
  infinite set of integers, so fewer than `𝔟` of the sets are all almost disjoint from one infinite
  set if `𝔟 ≤ cov(𝒩)`. If also `non(𝒩) ≤ 𝔡`, there is a countable space with the property `α₂` but
  not `α₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set MeasureTheory ProbabilityTheory
open TopologyByExample.CardinalCharacteristics
open scoped ENNReal

namespace TopologyByExample

namespace SetTheory

/-- For a probability measure on a standard Borel space, some set of at most `non(𝒩)` points
meets each set of full measure. -/
theorem exists_card_le_nullUniformityNumber {Y : Type} [MeasurableSpace Y] [StandardBorelSpace Y]
    (μ : Measure Y) [IsProbabilityMeasure μ] : ∃ S : Set Y, #S ≤ nullUniformityNumber ∧
      ∀ p : Y → Prop, (∀ᵐ y ∂μ, p y) → ∃ y ∈ S, p y := by
  have : Nonempty Y := nonempty_of_isProbabilityMeasure μ
  obtain ⟨T, hT, hTμ⟩ := μ.exists_measurable_map_eq
  obtain ⟨R, hR, hc⟩ : nullUniformityNumber ∈ {κ | ∃ S : Set ℝ, volume S ≠ 0 ∧ #S = κ} :=
    csInf_mem ⟨_, univ, by simp, rfl⟩
  have hI (x : ℝ) : Int.fract x ∈ unitInterval := ⟨Int.fract_nonneg x, (Int.fract_lt_one x).le⟩
  refine ⟨(fun x ↦ T ⟨_, hI x⟩) '' R, mk_image_le.trans hc.le, fun p hp ↦ ?_⟩
  by_contra! h
  refine hR (measure_mono_null (t := ⋃ k : ℤ, (· + (k : ℝ)) ⁻¹'
    (Subtype.val '' (T ⁻¹' {y | ¬p y}))) (fun x hx ↦ ?_) (measure_iUnion_null fun k ↦ ?_))
  · refine mem_iUnion.mpr ⟨-⌊x⌋, ⟨_, hI x⟩, h _ ⟨x, hx, rfl⟩, ?_⟩
    simp [Int.fract, sub_eq_add_neg]
  · rw [measure_preimage_add_right, ← comap_subtypeVal_apply measurableSet_Icc]
    exact QuasiMeasurePreserving.preimage_null
      (⟨hT.aemeasurable, hTμ.le.absolutelyContinuous⟩ : QuasiMeasurePreserving T volume μ) hp

end SetTheory

namespace Alpha

open CompactHausdorff.Cohen

/-! ### Random residues -/

private theorem coins_modEq {k e : ℕ} (h : e ≤ k) (a : ℕ) :
    coins {ω | ω k ≡ a [MOD 2 ^ e]} = (2 ^ e : ℝ≥0∞)⁻¹ := by
  have h1 := coins_apply k {x | x ≡ a [MOD 2 ^ e]}
  simp only [mem_ofPred_eq] at h1
  rw [h1, coin, Measure.uniformOfFinset_apply]
  simp only [mem_ofPred_eq]
  have h3 : 2 ^ k = 2 ^ e * 2 ^ (k - e) := by rw [← pow_add, Nat.add_sub_cancel' h]
  have h4 : ((Finset.range (2 ^ k)).filter (· ≡ a [MOD 2 ^ e])).card = 2 ^ (k - e) := by
    rw [← Nat.count_eq_card_filter_range, Nat.count_modEq_card _ (by positivity), h3]
    simp
  rw [h4, Finset.card_range, h3]
  push_cast
  rw [ENNReal.div_eq_inv_mul, ENNReal.mul_inv (by simp) (by simp), mul_assoc,
    ENNReal.inv_mul_cancel (by simp) (by simp), mul_one]

private theorem ae_lt : ∀ᵐ ω ∂coins, ∀ k, ω k < 2 ^ k := by
  refine ae_all_iff.mpr fun k ↦ ?_
  have h := coins_apply k {x | ¬x < 2 ^ k}
  rw [coin, Measure.uniformOfFinset_apply] at h
  rw [ae_iff]
  refine h.trans ?_
  simp

/-- If the probabilities have an infinite sum, almost surely infinitely many of the residues are the
given ones. -/
private theorem ae_frequently_modEq (K : Set ℕ) (a e : ℕ → ℕ) (he : ∀ k, e k ≤ k)
    (h : ∑' k, K.indicator (fun k ↦ (2 ^ e k : ℝ≥0∞)⁻¹) k = ∞) :
    ∀ᵐ ω ∂coins, ∃ᶠ k in atTop, k ∈ K ∧ ω k ≡ a k [MOD 2 ^ e k] := by
  let A (k : ℕ) : Set ℕ := {x | k ∈ K ∧ x ≡ a k [MOD 2 ^ e k]}
  let s (k : ℕ) : Set (ℕ → ℕ) := {ω | ω k ∈ A k}
  have hm (k : ℕ) : MeasurableSet (s k) := measurable_pi_apply k .of_discrete
  have hs (k : ℕ) : coins (s k) = K.indicator (fun k ↦ (2 ^ e k : ℝ≥0∞)⁻¹) k := by
    by_cases hk : k ∈ K
    · simpa [s, A, hk] using coins_modEq (he k) (a k)
    · simp [s, A, hk]
  have hind : iIndepSet s coins := by
    rw [iIndepSet_iff_meas_biInter hm]
    intro t
    have := Measure.infinitePi_pi coin (s := t) (t := A) fun _ _ ↦ .of_discrete
    simp only [s, coins_apply]
    rw [← this, coins]
    congr 1
    ext ω
    simp [Set.pi]
  have h1 := measure_limsup_eq_one hm hind (by simp_rw [hs]; exact h)
  filter_upwards [(mem_ae_iff_prob_eq_one (MeasurableSet.measurableSet_limsup hm)).mpr h1] with ω hω
  simpa [mem_limsup_iff_frequently_mem, s, A] using hω

/-- If the exponents grow fast enough along a sequence, almost surely only finitely many of the
residues along the sequence are the given ones. -/
private theorem ae_eventually_not_modEq (c a e : ℕ → ℕ) (he : ∀ k, e k ≤ k) {N : ℕ}
    (hc : ∀ i ≥ N, i ≤ e (c i)) :
    ∀ᵐ ω ∂coins, {i | ω (c i) ≡ a (c i) [MOD 2 ^ e (c i)]}.Finite := by
  refine ae_finite_setOfPred_mem (s := fun i ↦ {ω : ℕ → ℕ | ω (c i) ≡ a (c i) [MOD 2 ^ e (c i)]}) ?_
  have h2 : ∑' i : ℕ, (2 ^ N : ℝ≥0∞) * (2 ^ i : ℝ≥0∞)⁻¹ ≠ ∞ := by
    rw [ENNReal.tsum_mul_left]
    simp_rw [ENNReal.inv_pow, ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
    exact ENNReal.mul_ne_top (by simp) ENNReal.ofNat_ne_top
  refine ne_top_of_le_ne_top h2 (tsum_le_tsum fun i ↦ ?_)
  rw [coins_modEq (he _)]
  rcases le_or_gt N i with hi | hi
  · calc (2 ^ e (c i) : ℝ≥0∞)⁻¹ ≤ (2 ^ i : ℝ≥0∞)⁻¹ :=
        ENNReal.inv_le_inv.mpr (pow_le_pow_right₀ (by simp) (hc i hi))
      _ ≤ _ := le_mul_of_one_le_left (by simp) (one_le_pow₀ (by simp))
  · calc (2 ^ e (c i) : ℝ≥0∞)⁻¹ ≤ 1 := ENNReal.inv_le_one.mpr (one_le_pow₀ (by simp))
      _ = 2 ^ i * (2 ^ i : ℝ≥0∞)⁻¹ := (ENNReal.mul_inv_cancel (by simp) (by simp)).symm
      _ ≤ _ := by gcongr; simp

/-! ### The sets -/

/-- In the `k`th interval, the numbers congruent to `u k` modulo `2 ^ e k`. -/
private def residues (e u : ℕ → ℕ) : Set ℕ := {n | n ≡ u (Nat.log 2 n) [MOD 2 ^ e (Nat.log 2 n)]}

private theorem log_add {k x : ℕ} (h : x < 2 ^ k) : Nat.log 2 (2 ^ k + x) = k :=
  Nat.log_eq_of_pow_le_of_lt_pow (Nat.le_add_right _ _) (by rw [pow_succ]; lia)

private theorem add_mem_residues {e u : ℕ → ℕ} (he : ∀ k, e k ≤ k) {k x : ℕ} (h : x < 2 ^ k) :
    2 ^ k + x ∈ residues e u ↔ x ≡ u k [MOD 2 ^ e k] := by
  rw [residues, mem_ofPred_eq, log_add h]
  have h1 : 2 ^ k + x ≡ x [MOD 2 ^ e k] := by
    simpa using ((Nat.modEq_zero_iff_dvd.mpr (pow_dvd_pow 2 (he k))).add_right x)
  exact ⟨h1.symm.trans, h1.trans⟩

/-- The points chosen in the intervals with numbers `c i`. -/
private def choice (c ω : ℕ → ℕ) : Set ℕ := range fun i ↦ 2 ^ c i + ω (c i)

private theorem infinite_choice {c ω : ℕ → ℕ} (hc : Function.Injective c) (hω : ∀ k, ω k < 2 ^ k) :
    (choice c ω).Infinite :=
  infinite_range_of_injective fun i j h ↦ hc (by
    have := congrArg (Nat.log 2) h
    simpa only [log_add (hω _)] using this)

/-- Fewer than `cov(𝒩)` of the sets are all almost disjoint from one infinite set if the exponents
grow fast enough along one sequence. -/
private theorem exists_almostDisjoint_residues {I : Type} (hI : #I < nullCoveringNumber)
    (e u : I → ℕ → ℕ) (he : ∀ i k, e i k ≤ k) {c : ℕ → ℕ} (hc : Function.Injective c)
    (hec : ∀ i, ∀ᶠ j in atTop, j ≤ e i (c j)) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ i, (A ∩ residues (e i) (u i)).Finite := by
  obtain ⟨ω, hω⟩ := SetTheory.exists_forall_of_cardinal_lt_nullCoveringNumber coins
    (J := Option I) (by
      rw [mk_option]
      exact add_lt_of_lt (aleph0_lt_aleph_one.le.trans aleph_one_le_nullCoveringNumber) hI
        (one_lt_aleph0.trans (aleph0_lt_aleph_one.trans_le aleph_one_le_nullCoveringNumber)))
    (p := fun i ω ↦ match i with
      | none => ∀ k, ω k < 2 ^ k
      | some i => {j | ω (c j) ≡ u i (c j) [MOD 2 ^ e i (c j)]}.Finite)
    (by
      rintro (_ | i)
      · exact ae_lt
      · obtain ⟨N, hN⟩ := eventually_atTop.mp (hec i)
        exact ae_eventually_not_modEq c (u i) (e i) (he i) hN)
  have hlt : ∀ k, ω k < 2 ^ k := hω none
  refine ⟨choice c ω, infinite_choice hc hlt, fun i ↦ ?_⟩
  refine (Set.Finite.image (fun j ↦ 2 ^ c j + ω (c j)) (hω (some i))).subset ?_
  rintro _ ⟨⟨j, rfl⟩, hj⟩
  exact ⟨j, (add_mem_residues (he i) (hlt _)).mp hj, rfl⟩

/-! ### Small hitting subfamilies -/

private theorem infinite_residues (u : ℕ → ℕ) : (residues id u).Infinite := by
  refine (infinite_choice (c := id) (ω := fun k ↦ u k % 2 ^ k) Function.injective_id
    fun k ↦ Nat.mod_lt _ (by positivity)).mono ?_
  rintro _ ⟨k, rfl⟩
  exact (add_mem_residues (fun _ ↦ le_rfl) (Nat.mod_lt _ (by positivity))).mpr (Nat.mod_modEq _ _)

private theorem finite_log_le (m : ℕ) : {n | Nat.log 2 n ≤ m}.Finite :=
  (finite_Iio (2 ^ (m + 1))).subset fun _ hn ↦
    Nat.lt_pow_of_log_lt (by simp) (Nat.lt_succ_of_le hn)

private theorem omegaHitting_range_residues : OmegaHitting (range (residues id)) := by
  intro A hA
  have hex (i m : ℕ) : ∃ x ∈ A i, m < Nat.log 2 x := by
    by_contra! h
    exact hA i ((finite_log_le m).subset h)
  choose g hgA hg using hex
  let x : ℕ → ℕ := fun n ↦ Nat.rec (g 0 0) (fun n y ↦ g (n + 1).unpair.1 (Nat.log 2 y)) n
  have hxA (n : ℕ) : x n ∈ A n.unpair.1 := by
    cases n with
    | zero => exact hgA 0 0
    | succ n => exact hgA _ _
  have hinj : Function.Injective fun n ↦ Nat.log 2 (x n) :=
    (strictMono_nat_of_lt_succ fun n ↦ hg _ _).injective
  refine ⟨_, ⟨Function.extend (fun n ↦ Nat.log 2 (x n)) x 0, rfl⟩, fun i ↦ ?_⟩
  have hinj' : Function.Injective fun k ↦ x (Nat.pair i k) := fun k l h ↦
    (Nat.pair_eq_pair.mp (hinj (congrArg (Nat.log 2) h))).2
  refine (infinite_range_of_injective hinj').mono ?_
  rintro _ ⟨k, rfl⟩
  refine ⟨by simpa using hxA (Nat.pair i k), ?_⟩
  rw [residues, mem_ofPred_eq, hinj.extend_apply x 0 (Nat.pair i k)]

/-- **The small hitting principle implies `cov(𝒩) = ℵ₁`.** -/
theorem SmallHitting.nullCoveringNumber_eq (h : SmallHitting) : nullCoveringNumber = ℵ₁ := by
  refine le_antisymm (le_of_not_gt fun hlt ↦ ?_) aleph_one_le_nullCoveringNumber
  obtain ⟨G, hG, hc, hhit⟩ := h (range (residues id))
    (forall_mem_range.mpr infinite_residues) omegaHitting_range_residues
  choose u hu using fun B : G ↦ hG B.property
  obtain ⟨A, hA, hAG⟩ := exists_almostDisjoint_residues (hc.trans_lt hlt) (fun _ ↦ id) u
    (fun _ _ ↦ le_rfl) Function.injective_id fun _ ↦ .of_forall fun _ ↦ le_rfl
  obtain ⟨B, hB, hAB⟩ := hhit (fun _ ↦ A) fun _ ↦ hA
  have h1 := hAG ⟨B, hB⟩
  rw [hu ⟨B, hB⟩] at h1
  exact hAB 0 h1

/-! ### Spaces with `α₂` but not `α₁` -/

/-- If `𝔟 = 𝔡`, a list of `𝔟` sets which hits any countably many infinite sets at once, and
whose proper initial segments are almost disjoint from some infinite set, gives a countable space
with `α₂` but not `α₁`. -/
theorem exists_two_not_one_of_hitting_list (hbd : boundingNumber = dominatingNumber)
    (E : BoundingIndex → Set ℕ)
    (hE : ∀ Y : ℕ → Set ℕ, (∀ i, (Y i).Infinite) → ∃ b, ∀ i, (Y i ∩ E b).Infinite)
    (hA : ∀ a, ∃ A : Set ℕ, A.Infinite ∧ ∀ b < a, (A ∩ E b).Finite) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬Space .one X := by
  obtain ⟨f, hf, -, hdom⟩ := exists_increasing_dominating_scale hbd
  choose A hA hAE using hA
  choose T hTA hT hsp using fun a ↦ exists_sparse_subset (hA a) (f a)
  refine exists_two_not_one_of_hitting mk_Iic_boundingIndex_lt T E hT
    (fun b a hba ↦ (hAE a b hba).subset (inter_subset_inter_left _ (hTA a))) hE fun g ↦ ?_
  -- If `g` bounds the next members of `T a`, then `f a` is bounded by an iterate of `g`.
  let G (n : ℕ) : ℕ := (Finset.range (n + 1)).sup g
  have le_G {m n : ℕ} (hmn : m ≤ n) : g m ≤ G n :=
    Finset.le_sup (f := g) (Finset.mem_range.mpr (Nat.lt_succ_of_le hmn))
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hdom fun n ↦ G (g n + 1) + 1
  refine ⟨a, ?_⟩
  by_contra! hb
  obtain ⟨k, hk⟩ := hb
  obtain ⟨N, hN⟩ := eventually_atTop.mp ha
  obtain ⟨m₁, hm₁, hle₁, hg₁⟩ := hk (max k N) (le_max_left _ _)
  obtain ⟨m₂, hm₂, hle₂, hg₂⟩ := hk (m₁ + 1)
    (((le_max_left _ _).trans hle₁).trans (Nat.le_succ _))
  have h1 := hN _ (le_max_right k N)
  have h2 := (hf a).monotone hle₁
  have h3 := hsp a m₁ hm₁ m₂ hm₂ hle₂
  have h4 : g (m₁ + 1) ≤ G (g (max k N) + 1) := le_G (Nat.succ_le_succ hg₁)
  dsimp only at h1
  lia

/-- The number of the interval between the values of `q` which contains `k`. -/
private def level (q : ℕ → ℕ) (k : ℕ) : ℕ := Nat.findGreatest (fun j ↦ q j ≤ k) k

private theorem level_le (q : ℕ → ℕ) (k : ℕ) : level q k ≤ k := Nat.findGreatest_le k

private theorem le_level {q : ℕ → ℕ} (hq : StrictMono q) {j k : ℕ} (h : q j ≤ k) :
    j ≤ level q k :=
  Nat.le_findGreatest (hq.le_apply.trans h) h

private theorem level_le_of_lt {q : ℕ → ℕ} (hq : StrictMono q) (h0 : q 0 = 0) {j k : ℕ}
    (h : k < q (j + 1)) : level q k ≤ j := by
  have h1 : q (level q k) ≤ k := Nat.findGreatest_spec (P := fun j ↦ q j ≤ k) (Nat.zero_le k)
    (by simp [h0])
  exact Nat.lt_succ_iff.mp (hq.lt_iff_lt.mp (h1.trans_lt h))

/-- For an infinite set `K` the levels grow slowly on `K` if the intervals are long enough. -/
private theorem exists_slow {K : Set ℕ} (hK : K.Infinite) : ∃ φ : ℕ → ℕ, ∀ f, φ ≤ᶠ[atTop] f →
    ∑' k, K.indicator (fun k ↦ (2 ^ level (steps f) k : ℝ≥0∞)⁻¹) k = ∞ := by
  have hex (n : ℕ) : ∃ m, ∃ F : Finset ℕ, (F : Set ℕ) ⊆ K ∧ F.card = 2 ^ n ∧
      ∀ k ∈ F, n ≤ k ∧ k ≤ m := by
    obtain ⟨F, hF, hFc⟩ := (hK.sdiff (finite_Iio n)).exists_subset_card_eq (2 ^ n)
    exact ⟨F.sup id, F, fun k hk ↦ (hF hk).1, hFc, fun k hk ↦
      ⟨not_lt.mp (hF hk).2, Finset.le_sup (f := id) hk⟩⟩
  choose φ F hFK hFc hFφ using hex
  refine ⟨φ, fun f hf ↦ by_contra fun hne ↦ ?_⟩
  have hq := strictMono_steps f
  obtain ⟨N, hN⟩ := eventually_atTop.mp hf
  have ht := (ENNReal.tendsto_sum_nat_add _ hne).comp hq.tendsto_atTop
  obtain ⟨M, hM⟩ := eventually_atTop.mp (ht.eventually_lt_const (u := 1) (by simp))
  let j := max M N
  have hj : j ≤ steps f j := hq.le_apply
  refine (hM j (le_max_left _ _)).not_ge ?_
  have h1 : steps f (j + 1) > φ (steps f j) := by
    have := hN _ ((le_max_right M N).trans hj)
    rw [steps_succ]
    lia
  have hinj : InjOn (fun k ↦ k - steps f j) (F (steps f j)) := fun k hk l hl h ↦ by
    have := (hFφ _ k hk).1
    have := (hFφ _ l hl).1
    dsimp only at h
    lia
  refine le_trans ?_ (sum_le_tsum ((F (steps f j)).image fun k ↦ k - steps f j))
  rw [Finset.sum_image hinj]
  calc (1 : ℝ≥0∞) = 2 ^ j * (2 ^ j : ℝ≥0∞)⁻¹ := (ENNReal.mul_inv_cancel (by simp) (by simp)).symm
    _ ≤ (F (steps f j)).card • (2 ^ j : ℝ≥0∞)⁻¹ := by
      rw [hFc, nsmul_eq_mul]
      push_cast
      gcongr
      simp
    _ ≤ _ := Finset.card_nsmul_le_sum _ _ _ fun k hk ↦ by
      obtain ⟨h2, h3⟩ := hFφ _ k hk
      rw [Nat.sub_add_cancel h2, indicator_of_mem (hFK _ hk)]
      exact ENNReal.inv_le_inv.mpr (pow_le_pow_right₀ (by simp)
        (level_le_of_lt hq rfl (h3.trans_lt h1)))

/-- For slow exponents a random set meets countably many given infinite sets in infinite sets. -/
private theorem exists_ae_infinite (Y : ℕ → Set ℕ) (hY : ∀ i, (Y i).Infinite) :
    ∃ g : ℕ → ℕ, ∀ f, g ≤ᶠ[atTop] f →
      ∀ᵐ u ∂coins, ∀ i, (Y i ∩ residues (level (steps f)) u).Infinite := by
  have hK (i : ℕ) : (Nat.log 2 '' Y i).Infinite := fun hf ↦ by
    obtain ⟨m, hm⟩ := hf.bddAbove
    exact hY i ((finite_log_le m).subset fun n hn ↦ hm ⟨n, hn, rfl⟩)
  choose φ hφ using fun i ↦ exists_slow (hK i)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable (countable_range φ)
  refine ⟨g, fun f hf ↦ ae_all_iff.mpr fun i ↦ ?_⟩
  choose! a ha using fun k (hk : k ∈ Nat.log 2 '' Y i) ↦ hk
  filter_upwards [ae_frequently_modEq (Nat.log 2 '' Y i) a _ (level_le _)
    (hφ i f ((hg _ ⟨i, rfl⟩).trans hf))] with u hu hfin
  refine Nat.frequently_atTop_iff_infinite.mp hu ((hfin.image (Nat.log 2)).subset ?_)
  rintro k ⟨hk, hku⟩
  obtain ⟨h1, h2⟩ := ha k hk
  refine ⟨a k, ⟨h1, ?_⟩, h2⟩
  rw [residues, mem_ofPred_eq, h2]
  exact hku.symm

/-- If `𝔟 ≤ cov(𝒩)` and `non(𝒩) ≤ 𝔡`, then some countable space has the property `α₂` but not
`α₁`. -/
theorem exists_two_not_one_of_boundingNumber_le_nullCoveringNumber
    (h : boundingNumber ≤ nullCoveringNumber) (hn : nullUniformityNumber ≤ dominatingNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬Space .one X := by
  rcases boundingNumber_le_dominatingNumber.eq_or_lt with hbd | hlt
  swap
  · exact exists_two_not_one_of_boundingNumber_lt hlt
  obtain ⟨f, -, -, hdom⟩ := exists_increasing_dominating_scale hbd
  obtain ⟨S, hS, hSp⟩ := SetTheory.exists_card_le_nullUniformityNumber coins
  obtain ⟨u₀, hu₀, -⟩ := hSp (fun _ ↦ True) (.of_forall fun _ ↦ trivial)
  have hcard : #(BoundingIndex × S) ≤ #BoundingIndex := by
    rw [mk_prod, lift_id, lift_id, cardinal_boundingIndex]
    exact (mul_le_mul' le_rfl (hS.trans (hn.trans hbd.ge))).trans
      (mul_eq_self aleph0_lt_boundingNumber.le).le
  have : Nonempty BoundingIndex := mk_ne_zero_iff.mp (by
    rw [cardinal_boundingIndex]
    exact (aleph0_pos.trans aleph0_lt_boundingNumber).ne')
  have : Nonempty (BoundingIndex × S) := ⟨(Classical.arbitrary _, ⟨u₀, hu₀⟩)⟩
  obtain ⟨j⟩ := hcard
  let w : BoundingIndex → BoundingIndex × S := Function.invFun j
  have hw : Function.Surjective w := Function.invFun_surjective j.injective
  let q (b : BoundingIndex) : ℕ → ℕ := steps (f (w b).1)
  refine exists_two_not_one_of_hitting_list hbd (fun b ↦ residues (level (q b)) (w b).2)
    (fun Y hY ↦ ?_) fun a ↦ ?_
  · obtain ⟨g, hg⟩ := exists_ae_infinite Y hY
    obtain ⟨_, ⟨c, rfl⟩, hc⟩ := hdom g
    obtain ⟨u, hu, h⟩ := hSp _ (hg _ hc)
    obtain ⟨b, hb⟩ := hw (c, ⟨u, hu⟩)
    exact ⟨b, by simpa only [q, hb] using h⟩
  · have hlt := cardinal_initial_boundingIndex a
    obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
      (mk_range_le.trans_lt hlt : #(range fun b : Iio a ↦ q b) < _)
    have hc : StrictMono fun n ↦ ∑ i ∈ Finset.range (n + 1), (g i + 1) :=
      strictMono_nat_of_lt_succ fun n ↦ by
        rw [Finset.sum_range_succ _ (n + 1)]
        lia
    obtain ⟨A, hA, hAE⟩ := exists_almostDisjoint_residues (hlt.trans_le h)
      (fun b : Iio a ↦ level (q b)) (fun b ↦ (w b).2) (fun _ ↦ level_le _) hc.injective
      fun b ↦ (hg _ ⟨b, rfl⟩).mono fun n hn ↦ le_level (strictMono_steps _) (hn.trans (by
        rw [Finset.sum_range_succ]
        lia))
    exact ⟨A, hA, fun b hb ↦ hAE ⟨b, hb⟩⟩

end Alpha

end TopologyByExample
