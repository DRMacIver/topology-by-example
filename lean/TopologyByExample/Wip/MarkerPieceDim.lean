/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.MarkerPiece
public import TopologyByExample.Wip.MarkerDim

/-!
# The weight of a marker piece

On `ℓ²` a finite set of coordinates together with an upper bound on the norm controls the
distance, and a finite set of coordinates bounds the norm from below (`kadec_L2`). In the dyadic
complete Erdős space `E` the coordinate conditions can be taken relatively clopen
(`exists_cylinder`).

The weight of a point `p` of the ambient space of a marker piece is
`weight p = ‖p.1‖ + |p.2.2.1| + |p.2.2.2|` (the Erdős part, the label coordinate and the floor
coordinate of the bridge). It is Lipschitz, bounds the norm on the piece (`norm_le_weight`),
its level sets in the piece together with any countable set are zero-dimensional
(`zeroDimensionalSpace_level`), and at every point of irrational weight the piece has Kadec
neighbourhoods (`kadec_piece`). On the floor `n` the weight is an increasing function of the norm
of the Erdős point, and at the markers it is rational.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric
open scoped lp

namespace TopologyByExample.MarkerPiece

/-! ### Norm control in `ℓ²` -/

/-- **Kadec estimate.** Close coordinates up to `n` bound the norm from below, and together with
an upper bound on the norm they control the distance. -/
theorem kadec_L2 (x : L2) {η : ℝ} (hη : 0 < η) : ∃ n : ℕ, ∃ γ > 0, ∃ δ > 0, ∀ y : L2,
    (∀ k < n, |y k - x k| < γ) → ‖x‖ - η < ‖y‖ ∧ (‖y‖ < ‖x‖ + δ → ‖y - x‖ < η) := by
  set A := ‖x‖ + 1 with hA
  have hA1 : 1 ≤ A := by rw [hA]; linarith [norm_nonneg x]
  set ε₁ := min (η / 4) (η ^ 2 / (8 * A)) with hε₁
  have hε₁pos : 0 < ε₁ := by positivity
  have hε₁a : ε₁ ≤ η / 4 := min_le_left _ _
  have hε₁b : ε₁ * (8 * A) ≤ η ^ 2 := by
    have := min_le_right (η / 4) (η ^ 2 / (8 * A))
    rw [← hε₁, le_div_iff₀ (by positivity)] at this
    exact this
  let v : ℕ → L2 := fun n ↦ ∑ k ∈ Finset.range n, lp.single 2 k (x k)
  have hv : Tendsto v atTop (𝓝 x) :=
    (lp.hasSum_single (p := 2) (by norm_num) x).tendsto_sum_nat
  obtain ⟨n, hn⟩ := (Metric.tendsto_atTop.mp hv) ε₁ hε₁pos
  have hτ : ‖x - v n‖ < ε₁ := by rw [← dist_eq_norm, dist_comm]; exact hn n le_rfl
  refine ⟨n, ε₁ / (n + 1), by positivity, min 1 ε₁, by positivity, fun y hy ↦ ?_⟩
  have hiv : ∀ z : L2, inner ℝ z (v n) = ∑ k ∈ Finset.range n, z k * x k := by
    intro z
    simp only [v, inner_sum, lp.inner_single_right]
    refine Finset.sum_congr rfl fun k _ ↦ ?_
    simp [mul_comm]
  have hsum : |inner ℝ y (v n) - inner ℝ x (v n)| ≤ ε₁ * ‖x‖ := by
    rw [hiv, hiv, ← Finset.sum_sub_distrib]
    calc |∑ k ∈ Finset.range n, (y k * x k - x k * x k)|
        ≤ ∑ k ∈ Finset.range n, |y k * x k - x k * x k| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ _k ∈ Finset.range n, ε₁ / (n + 1) * ‖x‖ := by
          refine Finset.sum_le_sum fun k hk ↦ ?_
          rw [← sub_mul, abs_mul]
          have h1 := (hy k (Finset.mem_range.1 hk)).le
          have h2 : |x k| ≤ ‖x‖ := by
            have := lp.norm_apply_le_norm (by norm_num : (2 : ENNReal) ≠ 0) x k
            rwa [Real.norm_eq_abs] at this
          exact mul_le_mul h1 h2 (abs_nonneg _) (by positivity)
      _ = n / (n + 1) * ε₁ * ‖x‖ := by rw [Finset.sum_const, Finset.card_range]; simp; ring
      _ ≤ 1 * ε₁ * ‖x‖ := by
          gcongr
          rw [div_le_one (by positivity)]; linarith
      _ = ε₁ * ‖x‖ := by ring
  have hy1 : |inner ℝ y (x - v n)| ≤ ‖y‖ * ε₁ :=
    (abs_real_inner_le_norm _ _).trans (by gcongr)
  have hx1 : |inner ℝ x (x - v n)| ≤ ‖x‖ * ε₁ :=
    (abs_real_inner_le_norm _ _).trans (by gcongr)
  have hyx : inner ℝ y x = inner ℝ y (v n) + inner ℝ y (x - v n) := by
    rw [inner_sub_right]; ring
  have hxx : ‖x‖ ^ 2 = inner ℝ x (v n) + inner ℝ x (x - v n) := by
    rw [inner_sub_right, real_inner_self_eq_norm_sq]; ring
  have hkey : ‖x‖ ^ 2 - 2 * ε₁ * ‖x‖ - ε₁ * ‖y‖ ≤ inner ℝ y x := by
    have := abs_le.1 hsum
    have := abs_le.1 hy1
    have := abs_le.1 hx1
    nlinarith
  have hxn := norm_nonneg x
  have hyn := norm_nonneg y
  constructor
  · by_contra hcon
    push Not at hcon
    have hle := real_inner_le_norm y x
    have hxη : η ≤ ‖x‖ := by linarith
    have hxpos : 0 < ‖x‖ := hη.trans_le hxη
    have h3 : η * ‖x‖ ≤ 3 * ε₁ * ‖x‖ := by nlinarith
    have h4 : 3 * ε₁ * ‖x‖ < η * ‖x‖ := by nlinarith
    linarith
  · intro hlt
    have hδ1 : min 1 ε₁ ≤ 1 := min_le_left _ _
    have hδ2 : min 1 ε₁ ≤ ε₁ := min_le_right _ _
    have hsq : ‖y - x‖ ^ 2 < η ^ 2 := by
      rw [norm_sub_sq_real]
      have hy2 : ‖y‖ ^ 2 ≤ (‖x‖ + min 1 ε₁) ^ 2 := by gcongr
      have hyle : ‖y‖ ≤ ‖x‖ + 1 := by linarith
      nlinarith
    exact (pow_lt_pow_iff_left₀ (norm_nonneg _) hη.le two_ne_zero).1 hsq

/-! ### Relatively clopen cylinders of `E` -/

theorem continuous_coord2 (k : ℕ) : Continuous fun y : L2 ↦ y k := by
  refine (LipschitzWith.of_dist_le_mul (K := 1) fun a b ↦ ?_).continuous
  rw [dist_eq_norm, dist_eq_norm, NNReal.coe_one, one_mul]
  have := lp.norm_apply_le_norm (by norm_num : (2 : ENNReal) ≠ 0) (a - b) k
  rwa [lp.coeFn_sub, Pi.sub_apply] at this

theorem exists_rat_of_mem_dyadicValues {t : ℝ} (ht : t ∈ dyadicValues) : ∃ q : ℚ, (q : ℝ) = t := by
  rcases ht with rfl | ⟨n, rfl⟩
  · exact ⟨0, by simp⟩
  · exact ⟨(1 / 2) ^ n, by push_cast; rfl⟩

/-- Around a point of `E`, the points with close first coordinates are cut out by an open and a
closed set agreeing on `E`. -/
theorem exists_cylinder {x : L2} (hx : x ∈ Ec) (n : ℕ) {γ : ℝ} (hγ : 0 < γ) :
    ∃ U F : Set L2, IsOpen U ∧ IsClosed F ∧ U ∩ Ec = F ∩ Ec ∧ x ∈ U ∧
      ∀ y ∈ U, ∀ k < n, |y k - x k| < γ := by
  obtain ⟨r, hr, hr0, hrγ⟩ := exists_irrational_btwn hγ
  refine ⟨⋂ k ∈ Iio n, {y : L2 | |y k - x k| < r}, ⋂ k ∈ Iio n, {y : L2 | |y k - x k| ≤ r},
    (finite_Iio n).isOpen_biInter fun k _ ↦
      isOpen_lt (((continuous_coord2 k).sub continuous_const).abs) continuous_const,
    isClosed_biInter fun k _ ↦
      isClosed_le (((continuous_coord2 k).sub continuous_const).abs) continuous_const,
    ?_, ?_, ?_⟩
  · ext y
    simp only [mem_inter_iff, mem_iInter, mem_Iio, mem_ofPred_eq]
    constructor
    · rintro ⟨h, hy⟩; exact ⟨fun k hk ↦ (h k hk).le, hy⟩
    · rintro ⟨h, hy⟩
      refine ⟨fun k hk ↦ lt_of_le_of_ne (h k hk) fun he ↦ hr ?_, hy⟩
      obtain ⟨q₁, hq₁⟩ := exists_rat_of_mem_dyadicValues (hy k)
      obtain ⟨q₂, hq₂⟩ := exists_rat_of_mem_dyadicValues (hx k)
      exact ⟨|q₁ - q₂|, by rw [← he, ← hq₁, ← hq₂]; push_cast; rfl⟩
  · simp only [mem_iInter, mem_Iio, mem_ofPred_eq, sub_self, abs_zero]
    exact fun _ _ ↦ hr0
  · intro y hy k hk
    simp only [mem_iInter, mem_Iio, mem_ofPred_eq] at hy
    exact (hy k hk).trans hrγ

/-- A set clopen in a subspace is cut out by an open and a closed set agreeing on the subspace. -/
theorem exists_open_closed_of_isClopen {X : Type*} [TopologicalSpace X] {P : Set X}
    {C : Set P} (hC : IsClopen C) : ∃ U F : Set X, IsOpen U ∧ IsClosed F ∧ U ∩ P = F ∩ P ∧
      ∀ x (hx : x ∈ P), (⟨x, hx⟩ : P) ∈ C ↔ x ∈ U := by
  obtain ⟨U, hU, hUC⟩ := isOpen_induced_iff.1 hC.isOpen
  obtain ⟨F, hF, hFC⟩ := isClosed_induced_iff.1 hC.isClosed
  refine ⟨U, F, hU, hF, ?_, fun x hx ↦ ?_⟩
  · ext x
    constructor
    · rintro ⟨hxU, hxP⟩
      have : (⟨x, hxP⟩ : P) ∈ (↑) ⁻¹' F := by rw [hFC, ← hUC]; exact hxU
      exact ⟨this, hxP⟩
    · rintro ⟨hxF, hxP⟩
      have : (⟨x, hxP⟩ : P) ∈ (↑) ⁻¹' U := by rw [hUC, ← hFC]; exact hxF
      exact ⟨this, hxP⟩
  · rw [← hUC]; rfl

/-! ### The weight -/

variable {m : ℕ}

/-- The weight of a point of the ambient space of a piece: the norm of its Erdős part plus the
absolute values of its label and floor coordinates. -/
def weight (p : VP) : ℝ := ‖p.1‖ + |p.2.2.1| + |p.2.2.2|

theorem lipschitzWith_weight : LipschitzWith 3 weight := by
  refine LipschitzWith.of_dist_le_mul fun p q ↦ ?_
  rw [Real.dist_eq, dist_eq_norm]
  have h1 : ‖p.1 - q.1‖ ≤ ‖p - q‖ := norm_fst_le (p - q)
  have h2 : ‖(p - q).2‖ ≤ ‖p - q‖ := norm_snd_le (p - q)
  have h3 : ‖(p - q).2.2‖ ≤ ‖(p - q).2‖ := norm_snd_le _
  have h4 : |p.2.2.1 - q.2.2.1| ≤ ‖(p - q).2.2‖ := by
    have := norm_fst_le (p - q).2.2; rwa [Real.norm_eq_abs] at this
  have h5 : |p.2.2.2 - q.2.2.2| ≤ ‖(p - q).2.2‖ := by
    have := norm_snd_le (p - q).2.2; rwa [Real.norm_eq_abs] at this
  have e : weight p - weight q = (‖p.1‖ - ‖q.1‖) + (|p.2.2.1| - |q.2.2.1|) +
      (|p.2.2.2| - |q.2.2.2|) := by unfold weight; ring
  rw [e]
  have a1 := abs_norm_sub_norm_le p.1 q.1
  have a2 := abs_abs_sub_abs_le_abs_sub p.2.2.1 q.2.2.1
  have a3 := abs_abs_sub_abs_le_abs_sub p.2.2.2 q.2.2.2
  have a4 := abs_add_three (‖p.1‖ - ‖q.1‖) (|p.2.2.1| - |q.2.2.1|) (|p.2.2.2| - |q.2.2.2|)
  push_cast
  linarith

theorem weight_epart (x : L2) : weight (epart x) = ‖x‖ := by simp [weight, epart]

theorem weight_bpart (b : BS) : weight (bpart b) = |b.2.1| + |b.2.2| := by simp [weight, bpart]

theorem one_sub_height (x : L2) :
    1 - NormInfinity.height x = ‖x‖ * NormInfinity.height x := by
  have h : NormInfinity.height x * (1 + ‖x‖) = 1 := by
    unfold NormInfinity.height
    exact inv_mul_cancel₀ (by positivity)
  linarith

theorem norm_embed_sub_c0_le (x : L2) :
    ‖NormInfinity.embed x - c0‖ ≤ 1 - NormInfinity.height x := by
  have hh := NormInfinity.height_le_one x
  have hp := NormInfinity.height_pos x
  rw [Prod.norm_def, c0_eq]
  simp only [Prod.fst_sub, Prod.snd_sub, sub_zero, NormInfinity.norm_embed_fst,
    Real.norm_eq_abs]
  refine max_le (by nlinarith) ?_
  rw [show (NormInfinity.embed x).2 = NormInfinity.height x from rfl, abs_of_nonpos (by linarith)]
  linarith

/-- The weight of a floor point, as a function of the norm of the Erdős point. -/
def gfun (m n : ℕ) (t : ℝ) : ℝ := scale m * (lab m n * (t / (1 + t))) + scale m * ((n : ℝ) + 1)⁻¹

theorem weight_floor (n : ℕ) (x : L2) : weight (bpart (floorPt m n x)) = gfun m n ‖x‖ := by
  have hs : 0 ≤ scale m := by unfold scale; positivity
  have hh := NormInfinity.height_le_one x
  have h1 : 1 - NormInfinity.height x = ‖x‖ / (1 + ‖x‖) := by
    rw [one_sub_height]; unfold NormInfinity.height; rw [div_eq_mul_inv]
  rw [weight_bpart, gfun, ← h1]
  simp only [floorPt, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  rw [abs_of_nonneg (by have : (0 : ℝ) ≤ lab m n := by positivity
                        positivity), abs_of_nonneg (by positivity)]

theorem gfun_lt_iff (hm : 2 ≤ m) (n : ℕ) {t t' : ℝ} (ht : 0 ≤ t) (ht' : 0 ≤ t') :
    gfun m n t < gfun m n t' ↔ t < t' := by
  have hs := scale_pos hm
  have hl : (0 : ℝ) < lab m n := by have := (lab_mem hm n).1; exact_mod_cast this
  have key : t / (1 + t) < t' / (1 + t') ↔ t < t' := by
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    constructor <;> intro h <;> nlinarith
  unfold gfun
  rw [add_lt_add_iff_right, mul_lt_mul_iff_right₀ hs, mul_lt_mul_iff_right₀ hl, key]

theorem continuous_gfun_at (m n : ℕ) {t : ℝ} (ht : 0 ≤ t) : ContinuousAt (gfun m n) t := by
  unfold gfun
  refine ((continuousAt_const.mul (continuousAt_const.mul
    (continuousAt_id.div (continuousAt_const.add continuousAt_id)
      (show (1 : ℝ) + t ≠ 0 by positivity)))).add continuousAt_const)

theorem norm_le_of_fst_le (b : BS) (h : ‖b.1‖ ≤ |b.2.1|) : ‖b‖ ≤ |b.2.1| + |b.2.2| := by
  rw [Prod.norm_def]
  refine max_le (h.trans (le_add_of_nonneg_right (abs_nonneg _))) ?_
  rw [Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs]
  exact max_le (le_add_of_nonneg_right (abs_nonneg _)) (le_add_of_nonneg_left (abs_nonneg _))

theorem norm_le_weight (hm : 2 ≤ m) {p : VP} (hp : p ∈ piece m) : ‖p‖ ≤ weight p := by
  have hs : 0 ≤ scale m := (scale_pos hm).le
  rcases mem_piece_cases hp with ⟨x, -, rfl⟩ | ⟨b, hb, rfl⟩ | ⟨n, x, -, rfl⟩
  · rw [norm_epart, weight_epart]
  · rw [norm_bpart, weight_bpart]
    refine norm_le_of_fst_le b ?_
    rcases hb with rfl | ⟨j, hj, rfl⟩
    · simp
    · have hj1 : (1 : ℝ) ≤ j := by exact_mod_cast hj.1
      have h1 : (endPt m j).1 = scale m • -c0 := by simp [endPt]
      rw [h1, endPt_w, norm_smul, norm_neg, norm_c0, Real.norm_eq_abs, abs_of_nonneg hs,
        abs_of_nonneg (by positivity)]
      nlinarith
  · rw [norm_bpart, weight_bpart]
    refine norm_le_of_fst_le _ ?_
    have hh := NormInfinity.height_le_one x
    have hl : (1 : ℝ) ≤ lab m n := by have := (lab_mem hm n).1; exact_mod_cast this
    have h1 : (floorPt m n x).1 = scale m • (NormInfinity.embed x - c0) := by simp [floorPt]
    have h2 : (floorPt m n x).2.1 = scale m * (lab m n * (1 - NormInfinity.height x)) := by
      simp [floorPt]
    have he := norm_embed_sub_c0_le x
    rw [h1, h2, norm_smul, Real.norm_eq_abs, abs_of_nonneg hs, abs_of_nonneg (by
      have : 0 ≤ 1 - NormInfinity.height x := by linarith
      positivity)]
    gcongr
    nlinarith

/-! ### Level sets of the weight -/

/-- A subsingleton is zero-dimensional. -/
theorem zeroDimensionalSpace_of_subsingleton {X : Type*} [PseudoMetricSpace X] {S : Set X}
    (hS : S.Subsingleton) : ZeroDimensionalSpace S :=
  MarkerTree.zeroDimensionalSpace_of_forall fun z hz ε hε ↦ ⟨univ, univ, isOpen_univ,
    isClosed_univ, rfl, trivial, fun y hy ↦ by rw [hS hy.2 hz]; exact mem_ball_self hε⟩

/-- The trace of a set on a subspace is zero-dimensional if it lies in a zero-dimensional set. -/
theorem zeroDimensionalSpace_preimage {Y : Type*} [TopologicalSpace Y] {X S C : Set Y}
    (hS : ZeroDimensionalSpace S) (h : X ∩ C ⊆ S) :
    ZeroDimensionalSpace ((Subtype.val : X → Y) ⁻¹' C) := by
  let f : ((Subtype.val : X → Y) ⁻¹' C) → S := fun y ↦ ⟨y.val.val, h ⟨y.val.property, y.property⟩⟩
  have h2 : IsInducing ((Subtype.val : S → Y) ∘ f) :=
    (IsInducing.subtypeVal (t := X)).comp IsInducing.subtypeVal
  exact (IsInducing.subtypeVal.of_comp_iff.1 h2).hasSmallInductiveDimensionLT hS

theorem exists_floor (hm : 2 ≤ m) {n : ℕ} {p : VP} (hp : p ∈ piece m)
    (hz : p.2.2.2 = scale m * ((n : ℝ) + 1)⁻¹) : ∃ x ∈ Ec, p = bpart (floorPt m n x) :=
  (mem_Fl_iff hm (p := ⟨p, hp⟩)).1 hz

theorem eq_of_gfun_eq (hm : 2 ≤ m) (n : ℕ) {t t' : ℝ} (ht : 0 ≤ t) (ht' : 0 ≤ t')
    (h : gfun m n t = gfun m n t') : t = t' :=
  le_antisymm (not_lt.1 fun h' ↦ ((gfun_lt_iff hm n ht' ht).2 h').ne' h)
    (not_lt.1 fun h' ↦ ((gfun_lt_iff hm n ht ht').2 h').ne h)

/-- A relatively clopen set of the piece made of the points of the floor `n` whose Erdős point
lies in a cylinder. -/
theorem exists_floor_clopen (hm : 2 ≤ m) (n : ℕ) {U₀ F₀ : Set L2} (hU₀ : IsOpen U₀)
    (hF₀ : IsClosed F₀) (hUF₀ : U₀ ∩ Ec = F₀ ∩ Ec) :
    ∃ U F : Set VP, IsOpen U ∧ IsClosed F ∧ U ∩ piece m = F ∩ piece m ∧
      (∀ x ∈ Ec, (bpart (floorPt m n x) ∈ U ↔ x ∈ U₀)) ∧
      ∀ q ∈ piece m, q ∈ U → ∃ y ∈ Ec, q = bpart (floorPt m n y) ∧ y ∈ U₀ := by
  set T : Set CompleteErdosSpace := {y | y.val ∈ U₀} with hT
  have hTc : IsClopen T := by
    refine ⟨?_, hU₀.preimage continuous_subtypeVal⟩
    have : T = {y | y.val ∈ F₀} := by
      ext y
      constructor
      · intro h
        exact (show y.val ∈ F₀ ∩ Ec by rw [← hUF₀]; exact ⟨h, y.property⟩).1
      · intro h
        exact (show y.val ∈ U₀ ∩ Ec by rw [hUF₀]; exact ⟨h, y.property⟩).1
    rw [this]; exact hF₀.preimage continuous_subtypeVal
  obtain ⟨U, F, hU, hF, hUF, hC⟩ :=
    exists_open_closed_of_isClopen (isClopen_floor_preimage hm n hTc)
  refine ⟨U, F, hU, hF, hUF, fun x hx ↦ ?_, fun q hq hqU ↦ ?_⟩
  · rw [← hC _ (floor_mem hx)]
    simp only [mem_inter_iff, mem_preimage, rec_floor hm]
    constructor
    · rintro ⟨-, y, hy, hyx⟩; rw [← hyx]; exact hy
    · intro h
      exact ⟨floorPt_z n x, ⟨x, hx⟩, h, rfl⟩
  · rw [← hC _ hq] at hqU
    obtain ⟨hFl, y, hy, hyr⟩ := hqU
    obtain ⟨x, hx, hqx⟩ := (mem_Fl_iff hm).1 hFl
    refine ⟨x, hx, hqx, ?_⟩
    have : rec (⟨q, hq⟩ : piece m) = x := by
      have h' : (⟨q, hq⟩ : piece m) = ⟨bpart (floorPt m n x), floor_mem hx⟩ := Subtype.ext hqx
      rw [h', rec_floor hm]
    rw [← this, ← hyr]; exact hy

theorem zeroDimensionalSpace_levelE (s : ℝ) :
    ZeroDimensionalSpace {p : VP | p ∈ piece m ∧ p.2 = 0 ∧ weight p = s} := by
  apply MarkerTree.zeroDimensionalSpace_of_forall
  rintro p ⟨hp, hp2, hps⟩ ε hε
  have hpE : p = epart p.1 := Prod.ext rfl hp2
  obtain ⟨n, γ, hγ, δ, hδ, hK⟩ := kadec_L2 p.1 hε
  obtain ⟨U, F, hU, hF, hUF, hxU, hcyl⟩ := exists_cylinder (fst_mem_Ec hp) n hγ
  refine ⟨{q | q.1 ∈ U}, {q | q.1 ∈ F}, hU.preimage continuous_fst,
    hF.preimage continuous_fst, ?_, hxU, ?_⟩
  · ext q
    constructor
    · rintro ⟨hqU, hq⟩
      have : q.1 ∈ F ∩ Ec := by rw [← hUF]; exact ⟨hqU, fst_mem_Ec hq.1⟩
      exact ⟨this.1, hq⟩
    · rintro ⟨hqF, hq⟩
      have : q.1 ∈ U ∩ Ec := by rw [hUF]; exact ⟨hqF, fst_mem_Ec hq.1⟩
      exact ⟨this.1, hq⟩
  · rintro q ⟨hqF, hq, hq2, hqs⟩
    have hqU : q.1 ∈ U := by
      have : q.1 ∈ U ∩ Ec := by rw [hUF]; exact ⟨hqF, fst_mem_Ec hq⟩
      exact this.1
    have hqE : q = epart q.1 := Prod.ext rfl hq2
    have hw : ‖q.1‖ = ‖p.1‖ := by
      rw [hqE, weight_epart] at hqs; rw [hpE, weight_epart] at hps; linarith
    have := (hK q.1 (hcyl q.1 hqU)).2 (by rw [hw]; linarith)
    rw [mem_ball]
    calc dist q p = dist (epart q.1) (epart p.1) := by rw [← hqE, ← hpE]
      _ = ‖q.1 - p.1‖ := by rw [dist_epart, dist_eq_norm]
      _ < ε := this

theorem zeroDimensionalSpace_levelF (hm : 2 ≤ m) (n : ℕ) (s : ℝ) :
    ZeroDimensionalSpace
      {p : VP | p ∈ piece m ∧ p.2.2.2 = scale m * ((n : ℝ) + 1)⁻¹ ∧ weight p = s} := by
  apply MarkerTree.zeroDimensionalSpace_of_forall
  rintro p ⟨hp, hpz, hps⟩ ε hε
  obtain ⟨x, hx, rfl⟩ := exists_floor hm hp hpz
  obtain ⟨η₁, hη₁, hcont⟩ := Metric.continuous_iff.1 (continuous_floorPt (m := m) n) x ε hε
  obtain ⟨k, γ, hγ, δ, hδ, hK⟩ := kadec_L2 x hη₁
  obtain ⟨U₀, F₀, hU₀, hF₀, hUF₀, hxU₀, hcyl⟩ := exists_cylinder hx k hγ
  obtain ⟨U, F, hU, hF, hUF, hfl, hback⟩ := exists_floor_clopen hm n hU₀ hF₀ hUF₀
  refine ⟨U, F, hU, hF, ?_, (hfl x hx).2 hxU₀, ?_⟩
  · ext q
    constructor
    · rintro ⟨hqU, hq⟩
      have : q ∈ F ∩ piece m := by rw [← hUF]; exact ⟨hqU, hq.1⟩
      exact ⟨this.1, hq⟩
    · rintro ⟨hqF, hq⟩
      have : q ∈ U ∩ piece m := by rw [hUF]; exact ⟨hqF, hq.1⟩
      exact ⟨this.1, hq⟩
  · rintro q ⟨hqF, hq, -, hqs⟩
    have hqU : q ∈ U := by
      have : q ∈ U ∩ piece m := by rw [hUF]; exact ⟨hqF, hq⟩
      exact this.1
    obtain ⟨y, hy, rfl, hyU₀⟩ := hback q hq hqU
    rw [weight_floor] at hqs hps
    have hw : ‖y‖ = ‖x‖ :=
      eq_of_gfun_eq hm n (norm_nonneg _) (norm_nonneg _) (hqs.trans hps.symm)
    have hd := (hK y (hcyl y hyU₀)).2 (by rw [hw]; linarith)
    rw [mem_ball, dist_bpart]
    exact hcont y (by rwa [dist_eq_norm])

theorem countable_R (m : ℕ) : (R m).Countable :=
  ((((finite_Icc 1 (m - 1)).image _).insert 0).image _).countable

/-- **Level sets.** A level set of the weight in a piece, together with a countable subset of the
piece, is zero-dimensional. -/
theorem zeroDimensionalSpace_level (hm : 2 ≤ m) (s : ℝ) {A : Set VP} (hA : A.Countable)
    (hAp : A ⊆ piece m) : ZeroDimensionalSpace ↥({p | p ∈ piece m ∧ weight p = s} ∪ A) := by
  set X := {p | p ∈ piece m ∧ weight p = s} ∪ A with hX
  have hXp : X ⊆ piece m := union_subset (fun p hp ↦ hp.1) hAp
  have : SeparableSpace X := (isSeparable_piece.mono hXp).separableSpace
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable _
  let ι := Option ℕ ⊕ ↥(R m ∪ A)
  have : Countable ↥(R m ∪ A) := ((countable_R m).union hA).to_subtype
  have : Countable ι := inferInstance
  have : Nonempty ι := ⟨Sum.inl none⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  let C : ι → Set VP
    | Sum.inl none => {p | p.2 = 0 ∧ weight p = s}
    | Sum.inl (some n) => {p | p.2.2.2 = scale m * ((n : ℝ) + 1)⁻¹ ∧ weight p = s}
    | Sum.inr a => {a.val}
  have hCc : ∀ i, IsClosed (C i) := by
    rintro ((_ | n) | a)
    · exact (isClosed_eq continuous_snd continuous_const).inter
        (isClosed_eq lipschitzWith_weight.continuous continuous_const)
    · exact (isClosed_eq (continuous_snd.comp (continuous_snd.comp continuous_snd))
        continuous_const).inter (isClosed_eq lipschitzWith_weight.continuous continuous_const)
    · exact isClosed_singleton
  have hCz : ∀ i, ZeroDimensionalSpace ((Subtype.val : X → VP) ⁻¹' C i) := by
    rintro ((_ | n) | a)
    · exact zeroDimensionalSpace_preimage (zeroDimensionalSpace_levelE (m := m) s)
        fun p ⟨hpX, hp2, hps⟩ ↦ ⟨hXp hpX, hp2, hps⟩
    · exact zeroDimensionalSpace_preimage (zeroDimensionalSpace_levelF hm n s)
        fun p ⟨hpX, hpz, hps⟩ ↦ ⟨hXp hpX, hpz, hps⟩
    · exact zeroDimensionalSpace_preimage (S := {a.val})
        (zeroDimensionalSpace_of_subsingleton subsingleton_singleton) fun p hp ↦ hp.2
  refine PolishSpaces.zeroDimensionalSpace_of_countable_isClosed_union
    (fun k ↦ (Subtype.val : X → VP) ⁻¹' C (e k))
    (fun k ↦ (hCc _).preimage continuous_subtypeVal) ?_ fun k ↦ hCz _
  refine eq_univ_of_forall fun y ↦ mem_iUnion.2 ?_
  have hmem : ∃ i, y.val ∈ C i := by
    rcases y.property with ⟨hyp, hys⟩ | hyA
    · rcases mem_piece_cases hyp with ⟨x, -, hx⟩ | ⟨b, hb, hb'⟩ | ⟨n, x, -, hx⟩
      · exact ⟨Sum.inl none, by rw [hx]; rfl, hys⟩
      · exact ⟨Sum.inr ⟨y.val, Or.inl ⟨b, hb, hb'.symm⟩⟩, rfl⟩
      · exact ⟨Sum.inl (some n), by rw [hx]; exact floorPt_z n x, hys⟩
    · exact ⟨Sum.inr ⟨y.val, Or.inr hyA⟩, rfl⟩
  obtain ⟨i, hi⟩ := hmem
  obtain ⟨k, rfl⟩ := he i
  exact ⟨k, hi⟩

/-! ### Kadec neighbourhoods -/

/-- The markers have rational weight. -/
theorem not_irrational_weight_R (hm : 2 ≤ m) {p : VP} (hp : p ∈ R m) :
    ¬ Irrational (weight p) := by
  obtain ⟨b, hb, rfl⟩ := hp
  rw [weight_bpart]
  intro h
  rcases hb with rfl | ⟨j, -, rfl⟩
  · exact h ⟨0, by simp⟩
  · rw [endPt_w, endPt_z, abs_zero, add_zero, abs_of_nonneg (by
      have := (scale_pos hm).le; positivity)] at h
    exact h ⟨((m : ℚ) ^ 2)⁻¹ * j, by simp [scale]⟩

/-- **Kadec neighbourhoods.** At a point of irrational weight, the piece has a relatively clopen
neighbourhood on which the weight is almost bounded below by the weight of the point, and on which
weights slightly larger than it force proximity. -/
theorem kadec_piece (hm : 2 ≤ m) {p : VP} (hp : p ∈ piece m) (hirr : Irrational (weight p))
    {η : ℝ} (hη : 0 < η) : ∃ U F : Set VP, IsOpen U ∧ IsClosed F ∧ U ∩ piece m = F ∩ piece m ∧
      p ∈ U ∧ ∃ δ > 0, ∀ q ∈ piece m, q ∈ U →
        weight p - η < weight q ∧ (weight q < weight p + δ → ‖q - p‖ < η) := by
  rcases mem_piece_cases hp with ⟨x, hx, rfl⟩ | ⟨b, hb, rfl⟩ | ⟨n, x, hx, rfl⟩
  · rw [weight_epart] at hirr
    have hx0 : x ≠ 0 := by rintro rfl; exact hirr ⟨0, by simp⟩
    obtain ⟨i, hi⟩ : ∃ i, x i ≠ 0 := by
      by_contra h
      push Not at h
      exact hx0 (lp.ext (funext h))
    obtain ⟨k, γ, hγ, δ, hδ, hK⟩ := kadec_L2 x hη
    obtain ⟨U₀, F₀, hU₀, hF₀, hUF₀, hxU₀, hcyl⟩ :=
      exists_cylinder hx (max k (i + 1)) (lt_min hγ (abs_pos.2 hi))
    refine ⟨{q | q.1 ∈ U₀}, {q | q.1 ∈ F₀}, hU₀.preimage continuous_fst,
      hF₀.preimage continuous_fst, ?_, hxU₀, δ, hδ, fun q hq hqU ↦ ?_⟩
    · ext q
      constructor
      · rintro ⟨hqU, hq⟩
        exact ⟨(show q.1 ∈ F₀ ∩ Ec by rw [← hUF₀]; exact ⟨hqU, fst_mem_Ec hq⟩).1, hq⟩
      · rintro ⟨hqF, hq⟩
        exact ⟨(show q.1 ∈ U₀ ∩ Ec by rw [hUF₀]; exact ⟨hqF, fst_mem_Ec hq⟩).1, hq⟩
    · have hc := hcyl q.1 hqU
      have hcyl' : ∀ j < k, |q.1 j - x j| < γ := fun j hj ↦
        (hc j (lt_of_lt_of_le hj (le_max_left _ _))).trans_le (min_le_left _ _)
      have hq1 : q.1 ≠ 0 := by
        intro h0
        have := (hc i (lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_right _ _))).trans_le
          (min_le_right _ _)
        rw [h0] at this
        simp at this
      have hqE := eq_epart_of_fst_ne_zero hq hq1
      rw [hqE, weight_epart, weight_epart]
      obtain ⟨h1, h2⟩ := hK q.1 hcyl'
      refine ⟨h1, fun h ↦ ?_⟩
      rw [← dist_eq_norm, dist_epart, dist_eq_norm]
      exact h2 h
  · exact (not_irrational_weight_R hm ⟨b, hb, rfl⟩ hirr).elim
  · have hcont : ContinuousAt (gfun m n) ‖x‖ := continuous_gfun_at m n (norm_nonneg x)
    obtain ⟨η₃, hη₃, hg⟩ := Metric.continuousAt_iff.1 hcont η hη
    obtain ⟨η₁, hη₁, hfl⟩ := Metric.continuous_iff.1 (continuous_floorPt (m := m) n) x η hη
    obtain ⟨k, γ, hγ, δ', hδ', hK⟩ := kadec_L2 x (lt_min hη₁ hη₃)
    obtain ⟨U₀, F₀, hU₀, hF₀, hUF₀, hxU₀, hcyl⟩ := exists_cylinder hx k hγ
    obtain ⟨U, F, hU, hF, hUF, hfl', hback⟩ := exists_floor_clopen hm n hU₀ hF₀ hUF₀
    have hδpos : 0 < gfun m n (‖x‖ + δ') - gfun m n ‖x‖ :=
      sub_pos.2 ((gfun_lt_iff hm n (norm_nonneg _) (by positivity)).2 (by linarith))
    refine ⟨U, F, hU, hF, hUF, (hfl' x hx).2 hxU₀, _, hδpos, fun q hq hqU ↦ ?_⟩
    obtain ⟨y, hy, rfl, hyU₀⟩ := hback q hq hqU
    obtain ⟨h1, h2⟩ := hK y (hcyl y hyU₀)
    rw [weight_floor, weight_floor]
    have hm1 := min_le_left η₁ η₃
    have hm3 := min_le_right η₁ η₃
    constructor
    · by_cases hle : ‖x‖ ≤ ‖y‖
      · have : gfun m n ‖x‖ ≤ gfun m n ‖y‖ := not_lt.1 fun h ↦
          (not_lt.2 hle) ((gfun_lt_iff hm n (norm_nonneg _) (norm_nonneg _)).1 h)
        linarith
      · push Not at hle
        have hd : dist ‖y‖ ‖x‖ < η₃ := by
          rw [Real.dist_eq, abs_lt]; constructor <;> linarith
        have := hg hd
        rw [Real.dist_eq, abs_lt] at this
        linarith
    · intro h
      have hlt : ‖y‖ < ‖x‖ + δ' :=
        (gfun_lt_iff hm n (norm_nonneg _) (by positivity)).1 (by linarith)
      have hd := h2 hlt
      rw [← dist_eq_norm, dist_bpart]
      exact hfl y (by rw [dist_eq_norm]; linarith)

end TopologyByExample.MarkerPiece
