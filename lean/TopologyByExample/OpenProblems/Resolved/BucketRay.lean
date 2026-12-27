/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.TinyBundle013
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic
import TopologyByExample.Spaces.BucketHandleRefinements
import TopologyByExample.Spaces.IndecomposableExamples

/-!
# Homeomorphisms of the bucket-handle continuum and the ray at its end point

Let `w t` be the distance of the real number `t` to the even integers. The function `w` satisfies
`tent (w t) = w (2 * t)`. So the points `ray t` with the coordinates `w (t / 2 ^ n)` for `t ≥ 0`
form a ray in the bucket-handle continuum. It starts at the point `origin` all of whose coordinates
are zero.

A proper subcontinuum which contains `origin` is an initial arc of this ray. In particular the
proper subcontinua which contain `origin` are linearly ordered by inclusion, and no other point has
this property. So every homeomorphism fixes `origin`, and it acts on the ray by a strictly
increasing bijection of the parameters.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Resolved.BucketOrbits

open TopologyByExample.BucketHandle

/-! ### The distance to the even integers -/

/-- The distance of a real number to the even integers. -/
@[expose] public def w (t : ℝ) : ℝ := arccos (cos (π * t)) / π

public theorem w_mem (t : ℝ) : w t ∈ Icc (0 : ℝ) 1 :=
  ⟨div_nonneg (arccos_nonneg _) pi_pos.le, (div_le_one pi_pos).2 (arccos_le_pi _)⟩

public theorem continuous_w : Continuous w :=
  (continuous_arccos.comp (continuous_cos.comp (continuous_const.mul continuous_id))).div_const _

public theorem w_of_mem {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : w t = t := by
  rw [w, arccos_cos (by positivity) (by nlinarith [pi_pos]), mul_div_cancel_left₀ _ pi_ne_zero]

theorem cos_w (t : ℝ) : cos (π * w t) = cos (π * t) := by
  rw [w, mul_div_cancel₀ _ pi_ne_zero, cos_arccos (neg_one_le_cos _) (cos_le_one _)]

public theorem w_eq_iff {s t : ℝ} : w s = w t ↔ cos (π * s) = cos (π * t) :=
  ⟨fun h ↦ by rw [← cos_w s, h, cos_w], fun h ↦ by rw [w, h, w]⟩

public theorem w_neg (t : ℝ) : w (-t) = w t := w_eq_iff.2 (by rw [mul_neg, cos_neg])

public theorem w_add_two_mul (t : ℝ) (k : ℤ) : w (t + 2 * k) = w t :=
  w_eq_iff.2 (by rw [← cos_add_int_mul_two_pi (π * t) k]; congr 1; ring)

public theorem w_eq_cases {s t : ℝ} (h : w s = w t) :
    ∃ k : ℤ, t = 2 * k + s ∨ t = 2 * k - s := by
  obtain ⟨k, hk | hk⟩ := Real.cos_eq_cos_iff.1 (w_eq_iff.1 h)
  · exact ⟨k, .inl (mul_left_cancel₀ pi_ne_zero (by linarith))⟩
  · exact ⟨k, .inr (mul_left_cancel₀ pi_ne_zero (by linarith))⟩

theorem w_two_mul_w (t : ℝ) : w (2 * w t) = w (2 * t) :=
  w_eq_iff.2 (by rw [mul_left_comm, cos_two_mul, cos_w, ← cos_two_mul, mul_left_comm])

theorem tent_w (t : ℝ) : tent ⟨w t, w_mem t⟩ = ⟨w (2 * t), w_mem _⟩ := by
  refine Subtype.ext ?_
  have h := w_mem t
  change _ = w (2 * t)
  rcases le_total (w t) (1 / 2) with h1 | h1
  · exact (tent_of_le_half _ h1).trans ((w_of_mem (t := 2 * w t) (by linarith [h.1])
      (by linarith)).symm.trans (w_two_mul_w t))
  · have h2 : w (2 - 2 * w t) = w (2 * t) := by
      rw [← w_two_mul_w, ← w_neg (2 * w t), ← w_add_two_mul (-(2 * w t)) 1, Int.cast_one]
      congr 1
      ring
    exact (tent_of_half_le _ h1).trans ((w_of_mem (by linarith [h.2])
      (by linarith)).symm.trans h2)

/-! ### Points with given angles -/

/-- The coordinates of a point as real numbers. -/
@[expose] public def co (x : Space) (n : ℕ) : ℝ := x.val n

public theorem continuous_co (n : ℕ) : Continuous fun x : Space ↦ co x n :=
  continuous_subtypeVal.comp ((continuous_apply n).comp continuous_subtypeVal)

theorem tent_co (x : Space) (n : ℕ) : tent (x.val (n + 1)) = x.val n := x.property n

theorem ext_of_ge {x y : Space} (n : ℕ) (h : ∀ m, n ≤ m → co x m = co y m) : x = y := by
  have h1 (k : ℕ) : ∀ m, n ≤ m + k → x.val m = y.val m := by
    induction k with
    | zero => exact fun m hm ↦ Subtype.ext (h m hm)
    | succ k ih =>
      intro m hm
      rw [← tent_co, ← tent_co y, ih (m + 1) (by omega)]
  exact Subtype.ext (funext fun m ↦ h1 n m (by omega))

public theorem eq_of_le {x y : Space} {m n : ℕ} (hmn : m ≤ n) (h : co x n = co y n) :
    co x m = co y m := by
  induction n, hmn using Nat.le_induction with
  | base => exact h
  | succ n _ ih =>
    refine ih (congrArg Subtype.val ?_)
    rw [← tent_co, ← tent_co y, (Subtype.ext h : x.val (n + 1) = y.val (n + 1))]

/-- Sequences of angles which describe the points of the bucket-handle. -/
@[expose] public def IsLift (θ : ℕ → ℝ) : Prop := ∀ n, ∃ k : ℤ, θ n = 2 * θ (n + 1) + 2 * k

public theorem IsLift.shift {θ : ℕ → ℝ} (h : IsLift θ) (s : ℝ) :
    IsLift fun n ↦ θ n + s / 2 ^ n := by
  intro n
  obtain ⟨k, hk⟩ := h n
  refine ⟨k, ?_⟩
  simp only [hk, pow_succ]
  field_simp
  ring

/-- The point with given angles. -/
@[expose] public def pt (θ : ℕ → ℝ) (h : IsLift θ) : Space :=
  ⟨fun n ↦ ⟨w (θ n), w_mem _⟩, fun n ↦ by
    change tent _ = _
    obtain ⟨k, hk⟩ := h n
    rw [tent_w]
    refine Subtype.ext ?_
    change w (2 * θ (n + 1)) = w (θ n)
    rw [hk, w_add_two_mul]⟩

public theorem co_pt (θ : ℕ → ℝ) (h : IsLift θ) (n : ℕ) : co (pt θ h) n = w (θ n) := rfl

public theorem isLift_ray (t : ℝ) : IsLift fun n ↦ t / 2 ^ n := by
  intro n
  refine ⟨0, ?_⟩
  simp only [pow_succ, Int.cast_zero]
  field_simp
  ring

/-- The ray at the end point. -/
@[expose] public def ray (t : ℝ) : Space := pt _ (isLift_ray t)

public theorem co_ray (t : ℝ) (n : ℕ) : co (ray t) n = w (t / 2 ^ n) := rfl

theorem continuous_pt {X : Type*} [TopologicalSpace X] {θ : X → ℕ → ℝ} (h : ∀ x, IsLift (θ x))
    (hθ : ∀ n, Continuous fun x ↦ θ x n) : Continuous fun x ↦ pt (θ x) (h x) :=
  Continuous.subtype_mk (continuous_pi fun n ↦ (continuous_w.comp (hθ n)).subtype_mk _) _

theorem continuous_ray : Continuous ray :=
  continuous_pt isLift_ray fun n ↦ continuous_id.div_const (2 ^ n)

theorem ray_zero : ray 0 = origin :=
  ext_of_ge 0 fun n _ ↦ by
    rw [co_ray, zero_div, w_of_mem le_rfl zero_le_one]
    rfl

/-- For large indices the coordinates on the ray are given by division. -/
theorem exists_co_ray (a : ℝ) : ∃ n : ℕ, ∀ t, 0 ≤ t → t ≤ a →
    t / 2 ^ n < 1 ∧ ∀ m, n ≤ m → co (ray t) m = t / 2 ^ m := by
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt a (one_lt_two (α := ℝ))
  have h1 (t : ℝ) (ht : t ≤ a) (m : ℕ) (hm : n ≤ m) : t / 2 ^ m < 1 := by
    rw [div_lt_one (by positivity)]
    exact (ht.trans_lt hn).trans_le (pow_le_pow_right₀ one_le_two hm)
  exact ⟨n, fun t h0 ht ↦ ⟨h1 t ht n le_rfl, fun m hm ↦
    w_of_mem (by positivity) (h1 t ht m hm).le⟩⟩

theorem ray_inj {s t : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) (h : ray s = ray t) : s = t := by
  obtain ⟨n, hn⟩ := exists_co_ray (max s t)
  have h1 := (hn s hs (le_max_left _ _)).2 n le_rfl
  rw [h, (hn t ht (le_max_right _ _)).2 n le_rfl] at h1
  exact ((div_left_inj₀ (by positivity)).1 h1).symm

/-- A closed set which contains the ray is the whole space. -/
public theorem mem_of_ray {S : Set Space} (hS : IsClosed S) (h : ∀ t, 0 ≤ t → ray t ∈ S)
    (x : Space) : x ∈ S := by
  have h1 : Tendsto (fun N : ℕ ↦ ray (2 ^ N * co x N)) atTop (𝓝 x) := by
    refine tendsto_subtype_rng.2 (tendsto_pi_nhds.2 fun n ↦ ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop n] with N hN
    refine Subtype.ext (eq_of_le hN ?_)
    rw [co_ray, mul_div_cancel_left₀ _ (by positivity)]
    exact (w_of_mem (x.val N).property.1 (x.val N).property.2).symm
  exact hS.mem_of_tendsto h1 (.of_forall fun N ↦
    h _ (mul_nonneg (by positivity) (x.val N).property.1))

/-! ### Subcontinua which contain the end point -/

/-- A proper subcontinuum which contains the end point is an initial arc of the ray. -/
theorem exists_eq_image {A : Set Space} (hA : IsCompact A) (hc : IsPreconnected A)
    (h0 : origin ∈ A) (hne : A ≠ univ) : ∃ a, 0 ≤ a ∧ A = ray '' Icc 0 a := by
  have h1 : ¬_ := fun h ↦ hne (eq_univ_of_cofinally_midpoint hA hc h)
  push Not at h1
  obtain ⟨n, hn⟩ := h1
  have h2 (x : Space) (hx : x ∈ A) (m : ℕ) (hm : n ≤ m) : co x m < 1 / 2 := by
    by_contra! h3
    obtain ⟨y, hy, hy'⟩ := (hc.image _ (continuous_co m).continuousOn).Icc_subset
      (mem_image_of_mem _ h0) (mem_image_of_mem _ hx) ⟨(by norm_num : (0 : ℝ) ≤ 1 / 2), h3⟩
    exact hn m hm ⟨y, hy, Subtype.ext hy'⟩
  have h3 (x : Space) (hx : x ∈ A) (k : ℕ) : co x (n + k) = co x n / 2 ^ k := by
    induction k with
    | zero => rw [add_zero, pow_zero, div_one]
    | succ k ih =>
      have h4 : co x (n + k) = 2 * co x (n + (k + 1)) := by
        rw [co, ← tent_co, tent_of_le_half _ (h2 x hx _ (by omega)).le]
        rfl
      rw [pow_succ, ← div_div, ← ih, h4]
      ring
  have h4 (x : Space) (hx : x ∈ A) : ray (2 ^ n * co x n) = x := by
    refine ext_of_ge n fun m hm ↦ ?_
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hm
    have h5 : 2 ^ n * co x n / 2 ^ (n + k) = co x (n + k) := by
      rw [h3 x hx, pow_add]
      field_simp
    rw [co_ray, h5]
    exact w_of_mem (x.val _).property.1 (x.val _).property.2
  let S := (fun x ↦ 2 ^ n * co x n) '' A
  have hφ : Continuous fun x : Space ↦ 2 ^ n * co x n := continuous_const.mul (continuous_co n)
  have hS0 : 0 ∈ S := ⟨origin, h0, by
    change 2 ^ n * (0 : ℝ) = 0
    rw [mul_zero]⟩
  have hSc : IsCompact S := hA.image hφ
  have hS1 : ∀ s ∈ S, 0 ≤ s := by
    rintro _ ⟨x, -, rfl⟩
    exact mul_nonneg (by positivity) (x.val n).property.1
  have hS : S = Icc (sInf S) (sSup S) :=
    eq_Icc_of_connected_compact ⟨⟨0, hS0⟩, hc.image _ hφ.continuousOn⟩ hSc
  have hinf : sInf S = 0 := le_antisymm (csInf_le hSc.bddBelow hS0) (le_csInf ⟨0, hS0⟩ hS1)
  rw [hinf] at hS
  refine ⟨sSup S, le_csSup hSc.bddAbove hS0, ?_⟩
  rw [← hS, image_image]
  exact (image_congr h4).symm ▸ (image_id' A).symm

theorem image_ne_univ (a : ℝ) : ray '' Icc 0 a ≠ univ := by
  obtain ⟨n, hn⟩ := exists_co_ray a
  obtain ⟨x, hx⟩ := surjective_projection n 1
  intro h
  obtain ⟨t, ht, rfl⟩ : x ∈ ray '' Icc 0 a := h ▸ mem_univ x
  have h1 := (hn t ht.1 ht.2).2 n le_rfl
  have h2 : co (ray t) n = 1 := congrArg Subtype.val hx
  exact (hn t ht.1 ht.2).1.ne (h1.symm.trans h2)

/-- The proper subcontinua which contain the end point are nested. -/
theorem nested {A B : Set Space} (hA : IsCompact A) (hAc : IsPreconnected A) (hA0 : origin ∈ A)
    (hA' : A ≠ univ) (hB : IsCompact B) (hBc : IsPreconnected B) (hB0 : origin ∈ B)
    (hB' : B ≠ univ) : A ⊆ B ∨ B ⊆ A := by
  obtain ⟨a, -, rfl⟩ := exists_eq_image hA hAc hA0 hA'
  obtain ⟨b, -, rfl⟩ := exists_eq_image hB hBc hB0 hB'
  exact (le_total a b).imp (fun h ↦ image_mono (Icc_subset_Icc_right h))
    fun h ↦ image_mono (Icc_subset_Icc_right h)

/-! ### Pairs of points on the same line -/

/-- The point `y` is obtained from the point `x` by a shift of the angles which is at most `2`. -/
@[expose] public def Near (x y : Space) : Prop :=
  ∃ (θ : ℕ → ℝ) (u : ℝ), IsLift θ ∧ |u| ≤ 2 ∧ (∀ n, co x n = w (θ n)) ∧
    ∀ n, co y n = w (θ n + u / 2 ^ n)

public theorem near_ray {t u : ℝ} (hu : |u| ≤ 2) : Near (ray t) (ray (t + u)) :=
  ⟨_, u, isLift_ray t, hu, co_ray t, fun n ↦ by rw [co_ray, add_div]⟩

public theorem isClosed_near : IsClosed {p : Space × Space | Near p.1 p.2} := by
  let C : Set ((ℕ → ℝ) × ℝ) := (univ.pi fun _ ↦ Icc 0 2) ×ˢ Icc (-2) 2
  have hC : IsCompact C := (isCompact_univ_pi fun _ ↦ isCompact_Icc).prod isCompact_Icc
  let Q : Set (((ℕ → ℝ) × ℝ) × (Space × Space)) :=
    {q | (∀ n, cos (π * (q.1.1 n - 2 * q.1.1 (n + 1))) = 1) ∧ (∀ n, co q.2.1 n = w (q.1.1 n)) ∧
      ∀ n, co q.2.2 n = w (q.1.1 n + q.1.2 / 2 ^ n)}
  have hθ (n : ℕ) : Continuous fun q : ((ℕ → ℝ) × ℝ) × (Space × Space) ↦ q.1.1 n :=
    (continuous_apply n).comp (continuous_fst.comp continuous_fst)
  have q1 : IsClosed {q : ((ℕ → ℝ) × ℝ) × (Space × Space) |
      ∀ n, cos (π * (q.1.1 n - 2 * q.1.1 (n + 1))) = 1} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_eq (continuous_cos.comp (continuous_const.mul
      ((hθ n).sub (continuous_const.mul (hθ (n + 1)))))) continuous_const
  have q2 : IsClosed {q : ((ℕ → ℝ) × ℝ) × (Space × Space) |
      ∀ n, co q.2.1 n = w (q.1.1 n)} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_eq ((continuous_co n).comp
      (continuous_fst.comp continuous_snd)) (continuous_w.comp (hθ n))
  have q3 : IsClosed {q : ((ℕ → ℝ) × ℝ) × (Space × Space) |
      ∀ n, co q.2.2 n = w (q.1.1 n + q.1.2 / 2 ^ n)} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_eq ((continuous_co n).comp
      (continuous_snd.comp continuous_snd)) (continuous_w.comp ((hθ n).add
        ((continuous_snd.comp continuous_fst).div_const _)))
  have hQ : IsClosed Q := q1.inter (q2.inter q3)
  have h1 : IsCompact (Prod.snd '' ((C ×ˢ univ) ∩ Q)) :=
    ((hC.prod isCompact_univ).inter_right hQ).image continuous_snd
  convert h1.isClosed using 1
  ext ⟨x, y⟩
  constructor
  · rintro ⟨θ, u, h2, hu, h3, h4⟩
    let k (n : ℕ) : ℤ := -⌊θ n / 2⌋
    have h5 (n : ℕ) : 0 ≤ θ n + 2 * k n ∧ θ n + 2 * k n ≤ 2 := by
      have h6 := Int.floor_le (θ n / 2)
      have h7 := Int.lt_floor_add_one (θ n / 2)
      simp only [k, Int.cast_neg]
      constructor <;> linarith
    refine ⟨((fun n ↦ θ n + 2 * k n, u), (x, y)),
      ⟨⟨⟨fun n _ ↦ h5 n, abs_le.1 hu⟩, trivial⟩, fun n ↦ ?_, fun n ↦ ?_, fun n ↦ ?_⟩, rfl⟩
    · obtain ⟨m, hm⟩ := h2 n
      refine (cos_eq_one_iff _).2 ⟨m + k n - 2 * k (n + 1), ?_⟩
      change _ = π * (θ n + 2 * k n - 2 * (θ (n + 1) + 2 * k (n + 1)))
      rw [hm]
      push_cast
      ring
    · exact (h3 n).trans (w_add_two_mul _ _).symm
    · refine (h4 n).trans ((w_add_two_mul _ (k n)).symm.trans (congrArg w ?_))
      change _ = θ n + 2 * k n + u / 2 ^ n
      ring
  · rintro ⟨⟨⟨θ, u⟩, x, y⟩, ⟨⟨⟨-, hu⟩, -⟩, h2, h3, h4⟩, h5⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h5
    refine ⟨θ, u, fun n ↦ ?_, abs_le.2 hu, h3, h4⟩
    obtain ⟨k, hk⟩ := (cos_eq_one_iff _).1 (h2 n)
    refine ⟨k, mul_left_cancel₀ pi_ne_zero ?_⟩
    change _ = π * (θ n - 2 * θ (n + 1)) at hk
    linarith

theorem exists_lift (x : Space) : ∃ θ, IsLift θ ∧ ∀ n, co x n = w (θ n) := by
  have h : x ∈ {x : Space | Near x x} := mem_of_ray
    (isClosed_near.preimage (continuous_id.prodMk continuous_id)) (fun t _ ↦ by
      have h1 := near_ray (t := t) (u := 0) (by norm_num)
      rwa [add_zero] at h1) x
  obtain ⟨θ, u, h1, -, h2, -⟩ := h
  exact ⟨θ, h1, h2⟩

/-! ### The action of homeomorphisms on the ray -/

/-- Every homeomorphism fixes the end point. -/
theorem map_origin (h : Space ≃ₜ Space) : h origin = origin := by
  by_contra hne
  have h1 : ∃ n, co (h origin) n ≠ 0 := by
    by_contra! h2
    exact hne (ext_of_ge 0 fun n _ ↦ h2 n)
  obtain ⟨n, hn⟩ := h1
  obtain ⟨θ, hθ, hx⟩ := exists_lift (h origin)
  set c := co (h origin) (n + 1) with hc
  have hc0 : 0 ≤ c := ((h origin).val (n + 1)).property.1
  have hc1 : c ≤ 1 := ((h origin).val (n + 1)).property.2
  have hc0' : c ≠ 0 := fun h2 ↦ hn (by
    rw [co, ← tent_co, (Subtype.ext h2 : (h origin).val (n + 1) = 0), tent_zero]
    rfl)
  have hc1' : c ≠ 1 := fun h2 ↦ hn (by
    rw [co, ← tent_co, (Subtype.ext h2 : (h origin).val (n + 1) = 1), tent_one]
    rfl)
  obtain ⟨e, he⟩ : ∃ e : ℝ, ∀ v, 0 ≤ c + v → c + v ≤ 1 → w (θ (n + 1) + e * v) = c + v := by
    obtain ⟨k, hk | hk⟩ := w_eq_cases ((w_of_mem hc0 hc1).trans (hx (n + 1)))
    · refine ⟨1, fun v h2 h3 ↦ ?_⟩
      rw [hk, show 2 * (k : ℝ) + c + 1 * v = c + v + 2 * k by ring, w_add_two_mul, w_of_mem h2 h3]
    · refine ⟨-1, fun v h2 h3 ↦ ?_⟩
      rw [hk, show 2 * (k : ℝ) - c + -1 * v = -(c + v) + 2 * k by ring, w_add_two_mul, w_neg,
        w_of_mem h2 h3]
  let γ (v : ℝ) : Space := pt _ (hθ.shift (e * v * 2 ^ (n + 1)))
  have hγ : Continuous γ := continuous_pt _ fun m ↦ continuous_const.add
    (((continuous_const.mul continuous_id).mul continuous_const).div_const _)
  have hγ1 (v : ℝ) (h2 : 0 ≤ c + v) (h3 : c + v ≤ 1) : co (γ v) (n + 1) = c + v := by
    rw [co_pt, mul_div_cancel_right₀ _ (by positivity), he v h2 h3]
  have hγ0 : γ 0 = h origin := ext_of_ge 0 fun m _ ↦ by
    rw [co_pt, hx, mul_zero, zero_mul, zero_div, add_zero]
  have key (I : Set ℝ) (hI : IsCompact I) (hI' : IsPreconnected I) (h2 : 0 ∈ I) {y : Space}
      (hy : y ∉ γ '' I) : IsCompact (h.symm '' (γ '' I)) ∧ IsPreconnected (h.symm '' (γ '' I)) ∧
        origin ∈ h.symm '' (γ '' I) ∧ h.symm '' (γ '' I) ≠ univ := by
    refine ⟨(hI.image hγ).image h.symm.continuous,
      (hI'.image _ hγ.continuousOn).image _ h.symm.continuous.continuousOn,
      ⟨h origin, ⟨0, h2, hγ0⟩, h.symm_apply_apply _⟩, fun h3 ↦ hy ?_⟩
    have h4 : h.symm y ∈ h.symm '' (γ '' I) := h3 ▸ mem_univ _
    exact h.symm.injective.mem_set_image.1 h4
  have hR (v : ℝ) (hv : v ∈ Icc 0 (1 - c)) : c ≤ co (γ v) (n + 1) := by
    rw [hγ1 v (by linarith [hv.1]) (by linarith [hv.2])]
    linarith [hv.1]
  have hL (v : ℝ) (hv : v ∈ Icc (-c) 0) : co (γ v) (n + 1) ≤ c := by
    rw [hγ1 v (by linarith [hv.1]) (by linarith [hv.2])]
    linarith [hv.2]
  have hR1 : co (γ (1 - c)) (n + 1) = 1 := by
    rw [hγ1 _ (by linarith) (by linarith)]
    ring
  have hL0 : co (γ (-c)) (n + 1) = 0 := by
    rw [hγ1 _ (by linarith) (by linarith)]
    ring
  have hy0 : γ (-c) ∉ γ '' Icc 0 (1 - c) := by
    rintro ⟨v, hv, h2⟩
    have h3 := hR v hv
    rw [h2, hL0] at h3
    exact hc0' (le_antisymm h3 hc0)
  have hy1 : γ (1 - c) ∉ γ '' Icc (-c) 0 := by
    rintro ⟨v, hv, h2⟩
    have h3 := hL v hv
    rw [h2, hR1] at h3
    exact hc1' (le_antisymm hc1 h3)
  obtain ⟨a1, a2, a3, a4⟩ := key (Icc 0 (1 - c)) isCompact_Icc isPreconnected_Icc
    ⟨le_rfl, by linarith⟩ hy0
  obtain ⟨b1, b2, b3, b4⟩ := key (Icc (-c) 0) isCompact_Icc isPreconnected_Icc
    ⟨by linarith, le_rfl⟩ hy1
  rcases nested a1 a2 a3 a4 b1 b2 b3 b4 with h2 | h2
  · exact hy1 ((image_subset_image_iff h.symm.injective).1 h2 ⟨_, ⟨by linarith, le_rfl⟩, rfl⟩)
  · exact hy0 ((image_subset_image_iff h.symm.injective).1 h2 ⟨_, ⟨le_rfl, by linarith⟩, rfl⟩)

theorem exists_image_eq (h : Space ≃ₜ Space) {a : ℝ} (ha : 0 ≤ a) :
    ∃ b, 0 ≤ b ∧ h '' (ray '' Icc 0 a) = ray '' Icc 0 b := by
  refine exists_eq_image ((isCompact_Icc.image continuous_ray).image h.continuous)
    ((isPreconnected_Icc.image _ continuous_ray.continuousOn).image _ h.continuous.continuousOn)
    ⟨origin, ⟨0, ⟨le_rfl, ha⟩, ray_zero⟩, map_origin h⟩ fun h1 ↦ image_ne_univ a ?_
  rw [← preimage_image_eq (ray '' Icc 0 a) h.injective, h1, preimage_univ]

/-- Every homeomorphism acts on the ray by a strictly increasing bijection of the parameters. -/
public theorem exists_reparametrization (h : Space ≃ₜ Space) : ∃ σ : ℝ → ℝ,
    (∀ t, 0 ≤ t → 0 ≤ σ t ∧ h (ray t) = ray (σ t)) ∧ StrictMonoOn σ (Ici 0) ∧ σ 0 = 0 ∧
      ∀ s, 0 ≤ s → ∃ t, 0 ≤ t ∧ σ t = s := by
  have h1 (h : Space ≃ₜ Space) (t : ℝ) (ht : 0 ≤ t) : ∃ s, 0 ≤ s ∧ h (ray t) = ray s := by
    obtain ⟨b, -, hb⟩ := exists_image_eq h ht
    have h2 : h (ray t) ∈ ray '' Icc 0 b := hb ▸
      mem_image_of_mem _ (mem_image_of_mem _ (right_mem_Icc.2 ht))
    obtain ⟨s, hs, h3⟩ := h2
    exact ⟨s, hs.1, h3.symm⟩
  choose! σ hσ using h1 h
  have hinj (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) (h2 : σ s = σ t) : s = t :=
    ray_inj hs ht (h.injective (by rw [(hσ s hs).2, (hσ t ht).2, h2]))
  refine ⟨σ, hσ, fun t ht a ha hta ↦ ?_, ?_, fun s hs ↦ ?_⟩
  · by_contra! h2
    obtain ⟨b, -, hb⟩ := exists_image_eq h ht
    have h3 : ray (σ t) ∈ ray '' Icc 0 b := by
      rw [← hb, ← (hσ t ht).2]
      exact mem_image_of_mem _ (mem_image_of_mem _ (right_mem_Icc.2 ht))
    obtain ⟨s, hs, h4⟩ := h3
    have h5 : ray (σ a) ∈ h '' (ray '' Icc 0 t) := by
      rw [hb]
      refine mem_image_of_mem _ ⟨(hσ a ha).1, h2.trans ?_⟩
      rw [← ray_inj hs.1 (hσ t ht).1 h4]
      exact hs.2
    obtain ⟨_, ⟨r, hr, rfl⟩, h6⟩ := h5
    rw [← (hσ a ha).2] at h6
    have h7 := ray_inj hr.1 ha (h.injective h6)
    exact (hr.2.trans_lt hta).ne h7
  · refine ray_inj (hσ 0 le_rfl).1 le_rfl ?_
    rw [← (hσ 0 le_rfl).2, ray_zero, map_origin]
  · obtain ⟨t, ht, h2⟩ := h1 h.symm s hs
    refine ⟨t, ht, ray_inj (hσ t ht).1 hs ?_⟩
    rw [← (hσ t ht).2, ← h2, h.apply_symm_apply]

end TopologyByExample.OpenProblems.Resolved.BucketOrbits
