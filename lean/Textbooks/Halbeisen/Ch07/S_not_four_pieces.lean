/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.not_four_pieces: the solid ball is not four-piece equidecomposable with two copies of itself

The item says that the decomposition of the solid unit ball into five pieces (7.S.robinson_two_balls) cannot
be improved to four: the solid unit ball `B₁` is not equidecomposable with `B₁ ⊔ B₁` using at most four
pieces. The Lean statement uses the glossary's `Metric.closedBall (0 : R3) 1` for `B₁`, the glossary's
`EquidecomposableWith 4` for "at most four pieces", and quantifies over every set `D` that is a disjoint
union of two congruent copies of `B₁` (`IsTwoDisjointCopies`), as the glossary prescribes for `B₁ ⊔ B₁`.
Congruence is the glossary's `IsCongruent`, which uses rotations and translations only. The book's argument
is phrased with all distance-preserving maps, which would also give the stronger version in which reflections
are allowed; that version is not stated here, since the book's definition of congruence is the one above.
The optimality remark in the book is a comment on the five-piece item and is not a separate claim here.

The proof follows the book's hemisphere argument, extended to cover a point the book passes over: the
definition of `EquidecomposableWith` allows a piece of `D` to meet both copies of the ball, while the book
assumes that two pieces rebuild each copy. Each piece of `D` is carried into the ball by a motion; call
it centred at a copy when it moves that copy's centre to the origin. A piece that is not centred at a copy
meets that copy's boundary sphere in a cap lying in an open hemisphere, and since the two centres are more
than `2` apart, the two caps of such a piece have heights adding up to more than `1`. The argument splits
by how many pieces are centred at each copy. If some piece is centred at one copy and none at the other,
the other sphere would be covered by three caps in open hemispheres, which is impossible. If every piece is
centred at a copy, both centres would come from the centre of the ball, which lies in one piece only. In the
remaining cases the disjointness of the pieces forces the unit sphere to be covered by a few caps whose
heights are too large; this is ruled out by measuring caps by the volume of the cones over them, where
Archimedes' formula gives the cap at height `h` the size `2π(1 - h)/3`, against `4π/3` for the whole
sphere. The measure is only ever applied to caps, never to the pieces.

No degenerate-case hypothesis is needed, no labelling is involved (so the lightface convention does not
apply), and no part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set MeasureTheory Metric Real

/-! ### Volume of a disc and of a spherical sector -/

/-- The area of a disc of squared radius `ρ` in the coordinate plane. -/
private lemma nf_vol_disk (ρ : ℝ) (hρ : 0 ≤ ρ) :
    volume {w : Fin 2 → ℝ | w 0 ^ 2 + w 1 ^ 2 ≤ ρ} = ENNReal.ofReal (π * ρ) := by
  have h := (PiLp.volume_preserving_toLp (Fin 2)).measure_preimage
    (s := closedBall (0 : EuclideanSpace ℝ (Fin 2)) (Real.sqrt ρ))
    measurableSet_closedBall.nullMeasurableSet
  have hset : (WithLp.toLp 2 : (Fin 2 → ℝ) → EuclideanSpace ℝ (Fin 2)) ⁻¹'
      closedBall 0 (Real.sqrt ρ) = {w : Fin 2 → ℝ | w 0 ^ 2 + w 1 ^ 2 ≤ ρ} := by
    ext w
    simp only [mem_preimage, mem_closedBall, dist_zero_right, EuclideanSpace.norm_eq,
      Fin.sum_univ_two, Real.norm_eq_abs, sq_abs]
    exact Real.sqrt_le_sqrt_iff hρ
  rw [hset] at h
  rw [h, EuclideanSpace.volume_closedBall_fin_two, ← ENNReal.ofReal_pow (Real.sqrt_nonneg _),
    Real.sq_sqrt hρ, ← ENNReal.ofReal_mul hρ, mul_comm]

/-- The region of `ℝ × ℝ²` that contains the image of a solid sector of the unit ball. -/
private def nfY (h : ℝ) : Set (ℝ × (Fin 2 → ℝ)) :=
  {p | p.1 ^ 2 + p.2 0 ^ 2 + p.2 1 ^ 2 ≤ 1 ∧
    h ^ 2 * (p.1 ^ 2 + p.2 0 ^ 2 + p.2 1 ^ 2) ≤ p.1 ^ 2 ∧ 0 ≤ p.1}

private lemma nfY_meas (h : ℝ) : MeasurableSet (nfY h) := by
  have c1 : IsClosed {p : ℝ × (Fin 2 → ℝ) | p.1 ^ 2 + p.2 0 ^ 2 + p.2 1 ^ 2 ≤ 1} :=
    isClosed_le (by fun_prop) (by fun_prop)
  have c2 : IsClosed {p : ℝ × (Fin 2 → ℝ) |
      h ^ 2 * (p.1 ^ 2 + p.2 0 ^ 2 + p.2 1 ^ 2) ≤ p.1 ^ 2} :=
    isClosed_le (by fun_prop) (by fun_prop)
  have c3 : IsClosed {p : ℝ × (Fin 2 → ℝ) | 0 ≤ p.1} := isClosed_le (by fun_prop) (by fun_prop)
  exact (c1.inter (c2.inter c3)).measurableSet

/-- The profile of the slices of `nfY h`: the area of the slice at height `t`. -/
private noncomputable def nfF (h t : ℝ) : ENNReal :=
  indicator (Icc 0 h) (fun t => ENNReal.ofReal (π * ((1 - h ^ 2) / h ^ 2 * t ^ 2))) t +
    indicator (Ioc h 1) (fun t => ENNReal.ofReal (π * (1 - t ^ 2))) t

private lemma nf_slice (h : ℝ) (h0 : 0 < h) (h1 : h ≤ 1) (t : ℝ) :
    volume (Prod.mk t ⁻¹' nfY h) ≤ nfF h t := by
  have hk0 : 0 ≤ (1 - h ^ 2) / h ^ 2 := div_nonneg (by nlinarith) (by positivity)
  unfold nfF
  by_cases ht1 : t ∈ Icc 0 h
  · rw [indicator_of_mem ht1]
    refine le_trans ?_ le_self_add
    calc volume (Prod.mk t ⁻¹' nfY h)
        ≤ volume {w : Fin 2 → ℝ | w 0 ^ 2 + w 1 ^ 2 ≤ (1 - h ^ 2) / h ^ 2 * t ^ 2} := by
          refine measure_mono ?_
          intro w hw
          have hw2 : h ^ 2 * (t ^ 2 + w 0 ^ 2 + w 1 ^ 2) ≤ t ^ 2 := hw.2.1
          show w 0 ^ 2 + w 1 ^ 2 ≤ (1 - h ^ 2) / h ^ 2 * t ^ 2
          rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
          nlinarith
      _ = ENNReal.ofReal (π * ((1 - h ^ 2) / h ^ 2 * t ^ 2)) :=
          nf_vol_disk _ (mul_nonneg hk0 (sq_nonneg t))
  · by_cases ht2 : t ∈ Ioc h 1
    · rw [indicator_of_notMem ht1, indicator_of_mem ht2, zero_add]
      have ht0 : 0 ≤ t := le_trans h0.le ht2.1.le
      have ht21 : t ^ 2 ≤ 1 := pow_le_one₀ ht0 ht2.2
      calc volume (Prod.mk t ⁻¹' nfY h)
          ≤ volume {w : Fin 2 → ℝ | w 0 ^ 2 + w 1 ^ 2 ≤ 1 - t ^ 2} := by
            refine measure_mono ?_
            intro w hw
            have hw1 : t ^ 2 + w 0 ^ 2 + w 1 ^ 2 ≤ 1 := hw.1
            show w 0 ^ 2 + w 1 ^ 2 ≤ 1 - t ^ 2
            linarith
        _ = ENNReal.ofReal (π * (1 - t ^ 2)) := nf_vol_disk (1 - t ^ 2) (sub_nonneg.2 ht21)
    · have hempty : Prod.mk t ⁻¹' nfY h = ∅ := by
        refine eq_empty_iff_forall_notMem.2 ?_
        intro w hw
        have hw1 : t ^ 2 + w 0 ^ 2 + w 1 ^ 2 ≤ 1 := hw.1
        have ht0 : (0 : ℝ) ≤ t := hw.2.2
        have htle : t ≤ 1 := by nlinarith [sq_nonneg (w 0), sq_nonneg (w 1)]
        by_cases hth : t ≤ h
        · exact ht1 ⟨ht0, hth⟩
        · exact ht2 ⟨lt_of_not_ge hth, htle⟩
      rw [hempty, measure_empty]
      exact bot_le

private lemma nf_lintegral_F (h : ℝ) (h0 : 0 < h) (h1 : h ≤ 1) :
    ∫⁻ t, nfF h t = ENNReal.ofReal (2 * π / 3 * (1 - h)) := by
  have hk0 : 0 ≤ (1 - h ^ 2) / h ^ 2 := div_nonneg (by nlinarith) (by positivity)
  have hm1 : Measurable (indicator (Icc 0 h)
      (fun t : ℝ => ENNReal.ofReal (π * ((1 - h ^ 2) / h ^ 2 * t ^ 2)))) :=
    (Measurable.ennreal_ofReal (by fun_prop)).indicator measurableSet_Icc
  have hI1 : ∫⁻ t, indicator (Icc 0 h)
      (fun t : ℝ => ENNReal.ofReal (π * ((1 - h ^ 2) / h ^ 2 * t ^ 2))) t =
      ENNReal.ofReal (π * ((1 - h ^ 2) / h ^ 2 * (h ^ 3 / 3))) := by
    rw [lintegral_indicator measurableSet_Icc, ← ofReal_integral_eq_lintegral_ofReal
      ((by fun_prop : Continuous fun t : ℝ =>
        π * ((1 - h ^ 2) / h ^ 2 * t ^ 2)).integrableOn_Icc)
      (Filter.Eventually.of_forall fun t => mul_nonneg pi_pos.le (mul_nonneg hk0 (sq_nonneg t))),
      integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le h0.le,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, integral_pow]
    norm_num
  have hI2 : ∫⁻ t, indicator (Ioc h 1) (fun t : ℝ => ENNReal.ofReal (π * (1 - t ^ 2))) t =
      ENNReal.ofReal (π * ((1 - h) - (1 - h ^ 3) / 3)) := by
    rw [lintegral_indicator measurableSet_Ioc, ← ofReal_integral_eq_lintegral_ofReal
      ((by fun_prop : Continuous fun t : ℝ => π * (1 - t ^ 2)).integrableOn_Icc.mono_set
        Ioc_subset_Icc_self)
      ((ae_restrict_iff' measurableSet_Ioc).2 (Filter.Eventually.of_forall fun t ht =>
        mul_nonneg pi_pos.le (by nlinarith [ht.1, ht.2]))),
      ← intervalIntegral.integral_of_le h1, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_sub intervalIntegrable_const
        (intervalIntegral.intervalIntegrable_pow 2), integral_pow]
    norm_num
  unfold nfF
  rw [lintegral_add_left hm1, hI1, hI2]
  have hA : 0 ≤ π * ((1 - h ^ 2) / h ^ 2 * (h ^ 3 / 3)) := by positivity
  have hB : 0 ≤ π * ((1 - h) - (1 - h ^ 3) / 3) := by
    refine mul_nonneg pi_pos.le ?_
    nlinarith [pow_le_one₀ h0.le h1 (n := 2), mul_pos h0 h0]
  rw [← ENNReal.ofReal_add hA hB]
  congr 1
  field_simp
  ring

/-- The solid sector of the unit ball around the first coordinate axis, cut out by the cone
`h ‖z‖ ≤ z₀`, has volume at most `2π(1 - h)/3`. The proof slices along the axis: each slice is a
disc, of squared radius `(1 - h²) t² / h²` below height `h` and `1 - t²` above it. -/
private lemma nf_vol_sector (h : ℝ) (h0 : 0 < h) (h1 : h ≤ 1) :
    volume {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ z 0} ≤ ENNReal.ofReal (2 * π / 3 * (1 - h)) := by
  have hΦ : MeasurePreserving (fun z : R3 =>
      MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) 0 (WithLp.ofLp z)) volume volume :=
    (volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) 0).comp
      (PiLp.volume_preserving_ofLp (Fin 3))
  have hsub : {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ z 0} ⊆ (fun z : R3 =>
      MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) 0 (WithLp.ofLp z)) ⁻¹' nfY h := by
    rintro z ⟨hz1, hz2⟩
    have hn : ‖z‖ ^ 2 = z 0 ^ 2 + z 1 ^ 2 + z 2 ^ 2 := by
      rw [EuclideanSpace.norm_eq, Real.sq_sqrt (by positivity)]
      simp [Fin.sum_univ_three]
    have hz0 : 0 ≤ z 0 := le_trans (by positivity) hz2
    have hsq : (h * ‖z‖) ^ 2 ≤ z 0 ^ 2 := pow_le_pow_left₀ (by positivity) hz2 2
    show z 0 ^ 2 + z 1 ^ 2 + z 2 ^ 2 ≤ 1 ∧
      h ^ 2 * (z 0 ^ 2 + z 1 ^ 2 + z 2 ^ 2) ≤ z 0 ^ 2 ∧ 0 ≤ z 0
    rw [← hn]
    refine ⟨by nlinarith [norm_nonneg z], by nlinarith, hz0⟩
  calc volume {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ z 0}
      ≤ volume ((fun z : R3 =>
          MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) 0 (WithLp.ofLp z)) ⁻¹' nfY h) :=
        measure_mono hsub
    _ ≤ volume (nfY h) := hΦ.measure_preimage_le _
    _ = ∫⁻ t, volume (Prod.mk t ⁻¹' nfY h) := by
      rw [Measure.volume_eq_prod, Measure.prod_apply (nfY_meas h)]
    _ ≤ ∫⁻ t, nfF h t := lintegral_mono (nf_slice h h0 h1)
    _ = ENNReal.ofReal (2 * π / 3 * (1 - h)) := nf_lintegral_F h h0 h1

/-- The same bound for the sector around any unit vector `v`, by a reflection carrying `v` to the
first coordinate vector. -/
private lemma nf_vol_sector_dir (v : R3) (hv : ‖v‖ = 1) (h : ℝ) (h0 : 0 < h) (h1 : h ≤ 1) :
    volume {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ inner ℝ z v} ≤
      ENNReal.ofReal (2 * π / 3 * (1 - h)) := by
  set e₀ : R3 := EuclideanSpace.single 0 1 with he₀
  have he : ‖v‖ = ‖e₀‖ := by simp [e₀, hv]
  set T := (ℝ ∙ (v - e₀))ᗮ.reflection with hTdef
  have hT : T v = e₀ := Submodule.reflection_sub he
  have hset : {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ inner ℝ z v} =
      T ⁻¹' {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ z 0} := by
    ext z
    have hz : (T z) 0 = inner ℝ z v := by
      rw [← T.inner_map_map z v, hT, he₀, EuclideanSpace.inner_single_right]
      simp
    show (‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ inner ℝ z v) ↔ (‖T z‖ ≤ 1 ∧ h * ‖T z‖ ≤ (T z).ofLp 0)
    rw [LinearIsometryEquiv.norm_map, hz]
  rw [hset]
  exact (T.measurePreserving.measure_preimage_le _).trans (nf_vol_sector h h0 h1)

/-! ### A measure on the subsets of the sphere -/

/-- The cone over a set of directions: the nonzero points of the closed unit ball whose
direction lies in `X`. -/
private def nfCone (X : Set R3) : Set R3 := {z | z ≠ 0 ∧ ‖z‖ ≤ 1 ∧ ‖z‖⁻¹ • z ∈ X}

/-- The size of a set of directions: the volume of the cone over it. It is an outer measure on
the sphere that is defined on all subsets. -/
private noncomputable def nfNu (X : Set R3) : ENNReal := volume (nfCone X)

private lemma nfNu_union {X Y Z : Set R3} (h : X ⊆ Y ∪ Z) : nfNu X ≤ nfNu Y + nfNu Z := by
  refine (measure_mono ?_).trans (measure_union_le _ _)
  rintro z ⟨hz0, hz1, hz⟩
  rcases h hz with hy | hy
  · exact Or.inl ⟨hz0, hz1, hy⟩
  · exact Or.inr ⟨hz0, hz1, hy⟩

private lemma nfNu_mono {X Y : Set R3} (h : X ⊆ Y) : nfNu X ≤ nfNu Y :=
  measure_mono fun _ ⟨hz0, hz1, hz⟩ => ⟨hz0, hz1, h hz⟩

/-- The whole sphere has size `4π/3`, the volume of the ball. -/
private lemma nfNu_sphere : ENNReal.ofReal (π * 4 / 3) ≤ nfNu {y : R3 | ‖y‖ = 1} := by
  have hsub : closedBall (0 : R3) 1 \ {0} ⊆ nfCone {y : R3 | ‖y‖ = 1} := by
    rintro z ⟨hz1, hz0⟩
    refine ⟨hz0, by simpa using hz1, ?_⟩
    exact norm_smul_inv_norm hz0
  calc ENNReal.ofReal (π * 4 / 3) = volume (closedBall (0 : R3) 1 \ {0}) := by
        rw [measure_sdiff_null (measure_singleton 0), EuclideanSpace.volume_closedBall_fin_three]
        simp
    _ ≤ nfNu {y : R3 | ‖y‖ = 1} := measure_mono hsub

/-- The cap of the sphere inside the closed unit ball around `u`. -/
private def nfCap (u : R3) : Set R3 := {y | ‖y‖ = 1 ∧ ‖y - u‖ ≤ 1}

/-- The bound for the size of a cap, by Archimedes' formula: a cap at height `h` has size at most
`2π(1 - h)/3`, and the cap inside the unit ball around `u` lies at height `min (‖u‖/2) 1`. -/
private lemma nfNu_cap (u : R3) (hu : u ≠ 0) :
    nfNu (nfCap u) ≤ ENNReal.ofReal (2 * π / 3 * (1 - min (‖u‖ / 2) 1)) := by
  have hun : 0 < ‖u‖ := norm_pos_iff.2 hu
  set h := min (‖u‖ / 2) 1 with hh
  have h0 : 0 < h := lt_min (half_pos hun) one_pos
  have h1 : h ≤ 1 := min_le_right _ _
  have hv : ‖‖u‖⁻¹ • u‖ = 1 := norm_smul_inv_norm hu
  refine le_trans (measure_mono ?_) (nf_vol_sector_dir _ hv h h0 h1)
  rintro z ⟨hz0, hz1, hy1, hy2⟩
  refine ⟨hz1, ?_⟩
  set y := ‖z‖⁻¹ • z with hy
  have hzn : 0 < ‖z‖ := norm_pos_iff.2 hz0
  have hzy : z = ‖z‖ • y := by rw [hy, smul_inv_smul₀ hzn.ne']
  have hsq : ‖y - u‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg (y - u)]
  rw [norm_sub_sq_real, hy1] at hsq
  have hyu : ‖u‖ ^ 2 / 2 ≤ inner ℝ y u := by nlinarith
  have hin : inner ℝ z (‖u‖⁻¹ • u) = ‖z‖ * ‖u‖⁻¹ * inner ℝ y u := by
    conv_lhs => rw [hzy]
    rw [real_inner_smul_left, real_inner_smul_right]
    ring
  rw [hin]
  have hhu : h ≤ ‖u‖ / 2 := min_le_left _ _
  have : ‖u‖ / 2 ≤ ‖u‖⁻¹ * inner ℝ y u := by
    rw [le_inv_mul_iff₀ hun]
    nlinarith
  calc h * ‖z‖ ≤ ‖u‖ / 2 * ‖z‖ := mul_le_mul_of_nonneg_right hhu hzn.le
    _ ≤ ‖u‖⁻¹ * inner ℝ y u * ‖z‖ := mul_le_mul_of_nonneg_right this hzn.le
    _ = ‖z‖ * ‖u‖⁻¹ * inner ℝ y u := by ring

/-! ### Rotations -/

open Matrix in
/-- Rotations preserve the Euclidean norm, because their matrices are orthogonal. -/
private lemma nf_rotate_norm (g : SO3) (x : R3) : ‖rotate g x‖ = ‖x‖ := by
  have hg : Matrix.transpose (g : Matrix (Fin 3) (Fin 3) ℝ) * (g : Matrix (Fin 3) (Fin 3) ℝ) = 1 :=
    (Matrix.mem_orthogonalGroup_iff' (Fin 3) ℝ).1 (Matrix.mem_specialOrthogonalGroup_iff.1 g.2).1
  have key : ∀ v : Fin 3 → ℝ,
      ∑ i, ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) i ^ 2 = ∑ i, v i ^ 2 := by
    intro v
    have e : ∑ i, ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) i ^ 2
        = ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) ⬝ᵥ ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) := by
      simp [dotProduct, sq]
    rw [e, dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hg,
      Matrix.one_mulVec]
    simp [dotProduct, sq]
  rw [EuclideanSpace.norm_eq, EuclideanSpace.norm_eq]
  congr 1
  simpa [rotate, Real.norm_eq_abs, sq_abs] using key (WithLp.ofLp x)

private lemma nf_rotate_sub (g : SO3) (x y : R3) : rotate g (x - y) = rotate g x - rotate g y := by
  simp [rotate, Matrix.mulVec_sub]

private lemma nf_rotate_add (g : SO3) (x y : R3) : rotate g (x + y) = rotate g x + rotate g y := by
  simp [rotate, Matrix.mulVec_add]

private lemma nf_rotate_inv_rotate (g : SO3) (x : R3) : rotate g⁻¹ (rotate g x) = x := by
  rw [← rotate_mul, inv_mul_cancel, rotate_one]

private lemma nf_rotate_rotate_inv (g : SO3) (x : R3) : rotate g (rotate g⁻¹ x) = x := by
  rw [← rotate_mul, mul_inv_cancel, rotate_one]

/-- If a rotation moves `z` to `y`, then `y` is as close to the rotated `d` as `z` is to `d`. -/
private lemma nf_rotate_dist (g : SO3) (z d : R3) :
    ‖rotate g z - rotate g d‖ = ‖z - d‖ := by
  rw [← nf_rotate_sub, nf_rotate_norm]

private lemma nf_rot_ne (g : SO3) {x : R3} (hx : x ≠ 0) : rotate g x ≠ 0 := by
  rw [← norm_ne_zero_iff, nf_rotate_norm, norm_ne_zero_iff]
  exact hx

/-! ### Elementary geometry of the two balls -/

/-- A point of the unit ball is more than distance `1` from a vector of length more than `2`. -/
private lemma nf_far {y w : R3} (hy : ‖y‖ ≤ 1) (hw : 2 < ‖w‖) : 1 < ‖y - w‖ := by
  have := norm_sub_norm_le w y
  rw [norm_sub_rev] at this
  linarith

/-- A centre different from both `c` and `c'`, which are more than `2` apart, gives two caps whose
heights add up to more than `1`. -/
private lemma nf_heights {e c c' : R3} (hc : 2 < ‖c - c'‖) (he : e ≠ c) (he' : e ≠ c') :
    (1 - min (‖e - c‖ / 2) 1) + (1 - min (‖e - c'‖ / 2) 1) < 1 := by
  have h1 : 0 < ‖e - c‖ := norm_pos_iff.2 (sub_ne_zero.2 he)
  have h2 : 0 < ‖e - c'‖ := norm_pos_iff.2 (sub_ne_zero.2 he')
  have htri : ‖c - c'‖ ≤ ‖e - c‖ + ‖e - c'‖ := by
    calc ‖c - c'‖ = ‖(e - c') - (e - c)‖ := by congr 1; abel
      _ ≤ ‖e - c'‖ + ‖e - c‖ := norm_sub_le _ _
      _ = _ := add_comm _ _
  rcases le_total (‖e - c‖ / 2) 1 with ha | ha <;> rcases le_total (‖e - c'‖ / 2) 1 with hb | hb
  · rw [min_eq_left ha, min_eq_left hb]; linarith
  · rw [min_eq_left ha, min_eq_right hb]; linarith
  · rw [min_eq_right ha, min_eq_left hb]; linarith
  · rw [min_eq_right ha, min_eq_right hb]; linarith

private lemma nf_kappa_le (u : R3) : 1 - min (‖u‖ / 2) 1 ≤ 1 := by
  have : 0 ≤ min (‖u‖ / 2) 1 := le_min (by positivity) zero_le_one
  linarith

/-- The measure-theoretic core: if the unit sphere is covered by the caps inside the unit balls
around the nonzero vectors `u i`, then the heights of the caps leave at least `2` in total. -/
private lemma nf_measure_bound {ι : Type*} [Fintype ι] (u : ι → R3) (hu : ∀ i, u i ≠ 0)
    (h : ∀ y : R3, ‖y‖ = 1 → ∃ i, ‖y - u i‖ ≤ 1) :
    2 ≤ ∑ i, (1 - min (‖u i‖ / 2) 1) := by
  have hcov : nfCone {y : R3 | ‖y‖ = 1} ⊆ ⋃ i, nfCone (nfCap (u i)) := by
    rintro z ⟨hz0, hz1, hz⟩
    obtain ⟨i, hi⟩ := h _ hz
    exact mem_iUnion.2 ⟨i, hz0, hz1, hz, hi⟩
  have hk : ∀ i, 0 ≤ 2 * π / 3 * (1 - min (‖u i‖ / 2) 1) := fun i => by
    have : min (‖u i‖ / 2) 1 ≤ 1 := min_le_right _ _
    have := pi_pos
    positivity
  have hle : ENNReal.ofReal (π * 4 / 3) ≤
      ENNReal.ofReal (∑ i, 2 * π / 3 * (1 - min (‖u i‖ / 2) 1)) := by
    rw [ENNReal.ofReal_sum_of_nonneg fun i _ => hk i]
    calc ENNReal.ofReal (π * 4 / 3) ≤ nfNu {y : R3 | ‖y‖ = 1} := nfNu_sphere
      _ ≤ ∑ i, nfNu (nfCap (u i)) := (measure_mono hcov).trans (measure_iUnion_fintype_le _ _)
      _ ≤ _ := Finset.sum_le_sum fun i _ => nfNu_cap (u i) (hu i)
  rw [ENNReal.ofReal_le_ofReal_iff (Finset.sum_nonneg fun i _ => hk i), ← Finset.mul_sum] at hle
  nlinarith [pi_pos]

/-- Three vectors of `ℝ³` all have non-positive inner product with some unit vector. -/
private lemma nf_three_halfspaces (u₁ u₂ u₃ : R3) :
    ∃ y : R3, ‖y‖ = 1 ∧ inner ℝ y u₁ ≤ 0 ∧ inner ℝ y u₂ ≤ 0 ∧ inner ℝ y u₃ ≤ 0 := by
  set W : Submodule ℝ R3 := Submodule.span ℝ (Set.range ![u₁, u₂]) with hW
  have hWr : Module.finrank ℝ W ≤ 2 := by
    have h := finrank_range_le_card (R := ℝ) ![u₁, u₂]
    rw [Fintype.card_fin] at h
    exact h
  have hsum := W.finrank_add_finrank_orthogonal
  rw [finrank_euclideanSpace_fin] at hsum
  have hne : Wᗮ ≠ ⊥ := by
    intro hbot
    rw [hbot, finrank_bot] at hsum
    omega
  obtain ⟨q, hq, hq0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  have h1 : inner ℝ q u₁ = 0 := by
    rw [real_inner_comm]
    exact Submodule.inner_right_of_mem_orthogonal
      (Submodule.subset_span (R := ℝ) (s := Set.range ![u₁, u₂]) ⟨0, rfl⟩ : u₁ ∈ W) hq
  have h2 : inner ℝ q u₂ = 0 := by
    rw [real_inner_comm]
    exact Submodule.inner_right_of_mem_orthogonal
      (Submodule.subset_span (R := ℝ) (s := Set.range ![u₁, u₂]) ⟨1, rfl⟩ : u₂ ∈ W) hq
  have hqn : 0 < ‖q‖ := norm_pos_iff.2 hq0
  rcases le_total (inner ℝ q u₃) 0 with h3 | h3
  · refine ⟨‖q‖⁻¹ • q, norm_smul_inv_norm hq0, ?_, ?_, ?_⟩ <;>
      rw [real_inner_smul_left]
    · rw [h1, mul_zero]
    · rw [h2, mul_zero]
    · exact mul_nonpos_of_nonneg_of_nonpos (inv_nonneg.2 hqn.le) h3
  · refine ⟨-(‖q‖⁻¹ • q), by rw [norm_neg]; exact norm_smul_inv_norm hq0, ?_, ?_, ?_⟩ <;>
      rw [inner_neg_left, real_inner_smul_left]
    · rw [h1, mul_zero, neg_zero]
    · rw [h2, mul_zero, neg_zero]
    · have := mul_nonneg (inv_nonneg.2 hqn.le) h3
      linarith

private lemma nf_three_others (a : Fin 4) :
    ∃ i₁ i₂ i₃ : Fin 4, ∀ i, i ≠ a → i = i₁ ∨ i = i₂ ∨ i = i₃ := by
  revert a; decide

private lemma nf_fourth_aux (a b n : Fin 4) :
    ∃ m : Fin 4, a = b ∨ n = a ∨ n = b ∨ ∀ i, i = a ∨ i = b ∨ i = n ∨ i = m := by
  revert a b n; decide

private lemma nf_fourth (a b n : Fin 4) (hab : a ≠ b) (hna : n ≠ a) (hnb : n ≠ b) :
    ∃ m : Fin 4, ∀ i, i = a ∨ i = b ∨ i = n ∨ i = m := by
  obtain ⟨m, hm⟩ := nf_fourth_aux a b n
  rcases hm with h | h | h | h
  · exact absurd h hab
  · exact absurd h hna
  · exact absurd h hnb
  · exact ⟨m, h⟩

/-! ### The covering argument

Throughout, `e i` is the point that the `i`-th motion sends to the origin, `g i` its rotation,
and `P i` the `i`-th piece of the ball. The hypothesis `NfCov c` says that every point `c + y` of
the unit ball around `c` lies in the preimage of some piece: it lies within distance `1` of `e i`
and the motion sends it into `P i`. -/

/-- The covering property of the unit ball around `c`. -/
private def NfCov (e : Fin 4 → R3) (g : Fin 4 → SO3) (P : Fin 4 → Set R3) (c : R3) : Prop :=
  ∀ y : R3, ‖y‖ ≤ 1 → ∃ i, ‖y - (e i - c)‖ ≤ 1 ∧ rotate (g i) (y - (e i - c)) ∈ P i

/-- If `a` is centred at `c` and the point `y` of the sphere is not in `P a`, then the rotated
point `g a⁻¹ y` of the sphere around `c` is reached by another piece. -/
private lemma nf_one {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c : R3}
    (H : NfCov e g P c) {a : Fin 4} (ha : e a = c) {y : R3} (hy : ‖y‖ = 1) (hya : y ∉ P a) :
    ∃ i, i ≠ a ∧ ‖rotate (g a)⁻¹ y - (e i - c)‖ ≤ 1 ∧
      rotate (g i) (rotate (g a)⁻¹ y - (e i - c)) ∈ P i := by
  obtain ⟨i, hi1, hi2⟩ := H (rotate (g a)⁻¹ y) (by rw [nf_rotate_norm, hy])
  refine ⟨i, ?_, hi1, hi2⟩
  rintro rfl
  rw [ha, sub_self, sub_zero, nf_rotate_rotate_inv] at hi2
  exact hya hi2

/-- No piece centred at `c`, while some piece is centred at `c'`: the sphere around `c` would be
covered by three caps, each inside an open hemisphere. -/
private lemma nf_case_hemi {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c c' : R3}
    (hc : 2 < ‖c' - c‖) (H : NfCov e g P c) (hnone : ∀ i, e i ≠ c) {a : Fin 4} (ha : e a = c') :
    False := by
  obtain ⟨i₁, i₂, i₃, hi⟩ := nf_three_others a
  obtain ⟨y, hy, h1, h2, h3⟩ := nf_three_halfspaces (e i₁ - c) (e i₂ - c) (e i₃ - c)
  obtain ⟨i, hi1, -⟩ := H y hy.le
  by_cases hia : i = a
  · subst hia
    rw [ha] at hi1
    exact absurd hi1 (not_le.2 (nf_far hy.le hc))
  have hneg : inner ℝ y (e i - c) ≤ 0 := by
    rcases hi i hia with rfl | rfl | rfl
    · exact h1
    · exact h2
    · exact h3
  have hpos : 0 < ‖e i - c‖ := norm_pos_iff.2 (sub_ne_zero.2 (hnone i))
  have hsq : ‖y - (e i - c)‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg (y - (e i - c))]
  rw [norm_sub_sq_real, hy] at hsq
  nlinarith

/-- No piece is centred at either centre: both spheres are covered by the caps of all four
pieces, and the heights are too large. -/
private lemma nf_case_none {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c c' : R3}
    (hc : 2 < ‖c - c'‖) (H : NfCov e g P c) (H' : NfCov e g P c') (h1 : ∀ i, e i ≠ c)
    (h2 : ∀ i, e i ≠ c') : False := by
  have b1 := nf_measure_bound (fun i => e i - c) (fun i => sub_ne_zero.2 (h1 i))
    (fun y hy => (H y hy.le).imp fun _ h => h.1)
  have b2 := nf_measure_bound (fun i => e i - c') (fun i => sub_ne_zero.2 (h2 i))
    (fun y hy => (H' y hy.le).imp fun _ h => h.1)
  simp only [Fin.sum_univ_four] at b1 b2
  have := nf_heights hc (h1 0) (h2 0)
  have := nf_heights hc (h1 1) (h2 1)
  have := nf_heights hc (h1 2) (h2 2)
  have := nf_heights hc (h1 3) (h2 3)
  linarith

/-- Every piece is centred at one of the two centres: the two centres themselves would both come
from the centre of the ball, which lies in only one piece. -/
private lemma nf_case_centres {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c c' : R3}
    (hP : Pairwise fun i j => Disjoint (P i) (P j))
    (hc : 2 < ‖c - c'‖) (H : NfCov e g P c) (H' : NfCov e g P c')
    (hall : ∀ i, e i = c ∨ e i = c') : False := by
  have hcc : c ≠ c' := by
    intro h
    rw [h, sub_self, norm_zero] at hc
    norm_num at hc
  have hc' : 2 < ‖c' - c‖ := by rwa [norm_sub_rev]
  obtain ⟨i, hi1, hi2⟩ := H 0 (by simp)
  obtain ⟨j, hj1, hj2⟩ := H' 0 (by simp)
  have hei : e i = c := by
    rcases hall i with h | h
    · exact h
    · rw [h] at hi1
      exact absurd hi1 (not_le.2 (nf_far (by simp) hc'))
  have hej : e j = c' := by
    rcases hall j with h | h
    · rw [h] at hj1
      exact absurd hj1 (not_le.2 (nf_far (by simp) hc))
    · exact h
  rw [hei, sub_self, sub_zero] at hi2
  rw [hej, sub_self, sub_zero] at hj2
  have h0 : rotate (g i) (0 : R3) = 0 := by simp [rotate]
  have h0' : rotate (g j) (0 : R3) = 0 := by simp [rotate]
  rw [h0] at hi2
  rw [h0'] at hj2
  have hij : i ≠ j := by
    rintro rfl
    exact hcc (hei.symm.trans hej)
  exact Set.disjoint_left.1 (hP hij) hi2 hj2

/-- One piece `a` centred at `c`, one piece `b` centred at `c'`, and two uncentred pieces `m`
and `n`: every point of the sphere lies in one of four caps, whose heights are too large. -/
private lemma nf_case_one_one {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c c' : R3}
    (hP : Pairwise fun i j => Disjoint (P i) (P j))
    (hc : 2 < ‖c - c'‖) (H : NfCov e g P c) (H' : NfCov e g P c')
    {a b m n : Fin 4} (ha : e a = c) (hb : e b = c') (hm : e m ≠ c) (hm' : e m ≠ c')
    (hn : e n ≠ c) (hn' : e n ≠ c') (hall : ∀ i, i = a ∨ i = b ∨ i = n ∨ i = m) : False := by
  have hc' : 2 < ‖c' - c‖ := by rwa [norm_sub_rev]
  have hab : a ≠ b := by
    rintro rfl
    rw [ha] at hb
    rw [hb, sub_self, norm_zero] at hc
    norm_num at hc
  let u : Fin 4 → R3 := ![rotate (g a) (e m - c), rotate (g a) (e n - c),
    rotate (g b) (e m - c'), rotate (g b) (e n - c')]
  have hu : ∀ i, u i ≠ 0 := by
    intro i
    fin_cases i
    exacts [nf_rot_ne _ (sub_ne_zero.2 hm), nf_rot_ne _ (sub_ne_zero.2 hn),
      nf_rot_ne _ (sub_ne_zero.2 hm'), nf_rot_ne _ (sub_ne_zero.2 hn')]
  have hcov : ∀ y : R3, ‖y‖ = 1 → ∃ i, ‖y - u i‖ ≤ 1 := by
    intro y hy
    by_cases hya : y ∈ P a
    · have hyb : y ∉ P b := fun h => Set.disjoint_left.1 (hP hab) hya h
      obtain ⟨i, hib, hi1, -⟩ := nf_one H' hb hy hyb
      have key : ‖y - rotate (g b) (e i - c')‖ ≤ 1 := by
        rw [← nf_rotate_rotate_inv (g b) y, nf_rotate_dist]
        exact hi1
      rcases hall i with rfl | rfl | rfl | rfl
      · rw [ha] at hi1
        exact absurd hi1 (not_le.2 (nf_far (by rw [nf_rotate_norm, hy]) hc))
      · exact absurd rfl hib
      · exact ⟨3, key⟩
      · exact ⟨2, key⟩
    · obtain ⟨i, hia, hi1, -⟩ := nf_one H ha hy hya
      have key : ‖y - rotate (g a) (e i - c)‖ ≤ 1 := by
        rw [← nf_rotate_rotate_inv (g a) y, nf_rotate_dist]
        exact hi1
      rcases hall i with rfl | rfl | rfl | rfl
      · exact absurd rfl hia
      · rw [hb] at hi1
        exact absurd hi1 (not_le.2 (nf_far (by rw [nf_rotate_norm, hy]) hc'))
      · exact ⟨1, key⟩
      · exact ⟨0, key⟩
  have hb := nf_measure_bound u hu hcov
  have n0 : ‖u 0‖ = ‖e m - c‖ := nf_rotate_norm (g a) (e m - c)
  have n1 : ‖u 1‖ = ‖e n - c‖ := nf_rotate_norm (g a) (e n - c)
  have n2 : ‖u 2‖ = ‖e m - c'‖ := nf_rotate_norm (g b) (e m - c')
  have n3 : ‖u 3‖ = ‖e n - c'‖ := nf_rotate_norm (g b) (e n - c')
  rw [Fin.sum_univ_four, n0, n1, n2, n3] at hb
  have := nf_heights hc hm hm'
  have := nf_heights hc hn hn'
  linarith

/-- Two pieces `a` and `m` centred at `c`, one piece `b` centred at `c'`, and one uncentred piece
`n`: every point of the sphere lies in one of three caps, whose heights are too large. -/
private lemma nf_case_two_one {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c c' : R3}
    (hP : Pairwise fun i j => Disjoint (P i) (P j))
    (hc : 2 < ‖c - c'‖) (H : NfCov e g P c) (H' : NfCov e g P c')
    {a b m n : Fin 4} (ha : e a = c) (hb : e b = c') (hm : e m = c)
    (hn : e n ≠ c) (hn' : e n ≠ c') (hall : ∀ i, i = a ∨ i = b ∨ i = n ∨ i = m) : False := by
  have hc' : 2 < ‖c' - c‖ := by rwa [norm_sub_rev]
  have hab : a ≠ b := by
    rintro rfl
    rw [ha] at hb
    rw [hb, sub_self, norm_zero] at hc
    norm_num at hc
  have hmb : m ≠ b := by
    rintro rfl
    rw [hm] at hb
    rw [hb, sub_self, norm_zero] at hc
    norm_num at hc
  -- Points of the sphere outside `P b` lie in the cap of `n` seen from `c'`, rotated by `g b`.
  have hQ : ∀ w : R3, ‖w‖ = 1 → w ∉ P b → ‖w - rotate (g b) (e n - c')‖ ≤ 1 := by
    intro w hw hwb
    obtain ⟨i, hib, hi1, -⟩ := nf_one H' hb hw hwb
    have key : ‖w - rotate (g b) (e i - c')‖ ≤ 1 := by
      rw [← nf_rotate_rotate_inv (g b) w, nf_rotate_dist]
      exact hi1
    rcases hall i with rfl | rfl | rfl | rfl
    · rw [ha] at hi1
      exact absurd hi1 (not_le.2 (nf_far (by rw [nf_rotate_norm, hw]) hc))
    · exact absurd rfl hib
    · exact key
    · rw [hm] at hi1
      exact absurd hi1 (not_le.2 (nf_far (by rw [nf_rotate_norm, hw]) hc))
  let u : Fin 3 → R3 := ![rotate (g a) (e n - c), rotate (g b) (e n - c'),
    rotate (g a) (rotate (g m)⁻¹ (rotate (g b) (e n - c')))]
  have hu : ∀ i, u i ≠ 0 := by
    intro i
    fin_cases i
    exacts [nf_rot_ne _ (sub_ne_zero.2 hn), nf_rot_ne _ (sub_ne_zero.2 hn'),
      nf_rot_ne _ (nf_rot_ne _ (nf_rot_ne _ (sub_ne_zero.2 hn')))]
  have hcov : ∀ y : R3, ‖y‖ = 1 → ∃ i, ‖y - u i‖ ≤ 1 := by
    intro y hy
    by_cases hyb : y ∈ P b
    · have hya : y ∉ P a := fun h => Set.disjoint_left.1 (hP hab) h hyb
      obtain ⟨i, hia, hi1, hi2⟩ := nf_one H ha hy hya
      rcases hall i with rfl | rfl | rfl | rfl
      · exact absurd rfl hia
      · rw [hb] at hi1
        exact absurd hi1 (not_le.2 (nf_far (by rw [nf_rotate_norm, hy]) hc'))
      · refine ⟨0, ?_⟩
        show ‖y - rotate (g a) (e i - c)‖ ≤ 1
        rw [← nf_rotate_rotate_inv (g a) y, nf_rotate_dist]
        exact hi1
      · rw [hm, sub_self, sub_zero] at hi2
        set w := rotate (g i) (rotate (g a)⁻¹ y) with hw
        have hwn : ‖w‖ = 1 := by rw [hw, nf_rotate_norm, nf_rotate_norm, hy]
        have hwb : w ∉ P b := fun h => Set.disjoint_left.1 (hP hmb) hi2 h
        refine ⟨2, ?_⟩
        show ‖y - rotate (g a) (rotate (g i)⁻¹ (rotate (g b) (e n - c')))‖ ≤ 1
        have hy' : y = rotate (g a) (rotate (g i)⁻¹ w) := by
          rw [hw, nf_rotate_inv_rotate, nf_rotate_rotate_inv]
        rw [hy', nf_rotate_dist, ← nf_rotate_sub, nf_rotate_norm]
        exact hQ w hwn hwb
    · exact ⟨1, hQ y hy hyb⟩
  have hb3 := nf_measure_bound u hu hcov
  have n0 : ‖u 0‖ = ‖e n - c‖ := nf_rotate_norm (g a) (e n - c)
  have n1 : ‖u 1‖ = ‖e n - c'‖ := nf_rotate_norm (g b) (e n - c')
  have n2 : ‖u 2‖ = ‖e n - c'‖ := by
    show ‖rotate (g a) (rotate (g m)⁻¹ (rotate (g b) (e n - c')))‖ = _
    rw [nf_rotate_norm, nf_rotate_norm, nf_rotate_norm]
  rw [Fin.sum_univ_three, n0, n1, n2] at hb3
  have := nf_heights hc hn hn'
  have := nf_kappa_le (e n - c')
  linarith

/-- The abstract form of the theorem: four pieces cannot cover the unit balls around two centres
more than `2` apart in the required way. -/
private lemma nf_core {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c₁ c₂ : R3}
    (hP : Pairwise fun i j => Disjoint (P i) (P j))
    (hc : 2 < ‖c₁ - c₂‖) (H₁ : NfCov e g P c₁) (H₂ : NfCov e g P c₂) : False := by
  have hc' : 2 < ‖c₂ - c₁‖ := by rwa [norm_sub_rev]
  by_cases h1 : ∃ a, e a = c₁ <;> by_cases h2 : ∃ b, e b = c₂
  · obtain ⟨a, ha⟩ := h1
    obtain ⟨b, hb⟩ := h2
    by_cases hN : ∃ n, e n ≠ c₁ ∧ e n ≠ c₂
    · obtain ⟨n, hn1, hn2⟩ := hN
      have hab : a ≠ b := by
        rintro rfl
        rw [ha] at hb
        rw [hb, sub_self, norm_zero] at hc
        norm_num at hc
      have hna : n ≠ a := by rintro rfl; exact hn1 ha
      have hnb : n ≠ b := by rintro rfl; exact hn2 hb
      obtain ⟨m, hall⟩ := nf_fourth a b n hab hna hnb
      by_cases hm1 : e m = c₁
      · exact nf_case_two_one hP hc H₁ H₂ ha hb hm1 hn1 hn2 hall
      · by_cases hm2 : e m = c₂
        · refine nf_case_two_one hP hc' H₂ H₁ hb ha hm2 hn2 hn1 ?_
          intro i
          rcases hall i with h | h | h | h
          · exact Or.inr (Or.inl h)
          · exact Or.inl h
          · exact Or.inr (Or.inr (Or.inl h))
          · exact Or.inr (Or.inr (Or.inr h))
        · exact nf_case_one_one hP hc H₁ H₂ ha hb hm1 hm2 hn1 hn2 hall
    · push Not at hN
      refine nf_case_centres hP hc H₁ H₂ fun i => ?_
      by_cases h : e i = c₁
      · exact Or.inl h
      · exact Or.inr (hN i h)
  · push Not at h2
    obtain ⟨a, ha⟩ := h1
    exact nf_case_hemi hc H₂ h2 ha
  · push Not at h1
    obtain ⟨b, hb⟩ := h2
    exact nf_case_hemi hc' H₁ h1 hb
  · push Not at h1 h2
    exact nf_case_none hc H₁ H₂ h1 h2

/-- Halbeisen 7.S.not_four_pieces. The solid unit ball is not equidecomposable, using at most four pieces,
with any figure consisting of two disjoint congruent copies of itself. new (the statement of the item,
rendered through the glossary's `EquidecomposableWith` and `IsTwoDisjointCopies`). -/
theorem closedBall_not_equidecomposableWith_four_two_copies :
    ∀ D : Set R3, IsTwoDisjointCopies (Metric.closedBall (0 : R3) 1) D →
      ¬ EquidecomposableWith 4 (Metric.closedBall (0 : R3) 1) D := by
  intro D hD hE
  obtain ⟨A₁, A₂, hdisj, rfl, ⟨r₁, c₁, hA₁⟩, ⟨r₂, c₂, hA₂⟩⟩ := hD
  obtain ⟨P, P', hP, hPU, -, hP'U, hcong⟩ := hE
  choose g v hgv using hcong
  let e : Fin 4 → R3 := fun i => rotate (g i)⁻¹ (-(v i))
  -- Every point within distance `1` of the centre of a copy lies in that copy.
  have hin : ∀ (r : SO3) (c : R3) (A : Set R3),
      A = (fun x => rotate r x + c) '' closedBall 0 1 → ∀ y : R3, ‖y‖ ≤ 1 → c + y ∈ A := by
    rintro r c A rfl y hy
    refine ⟨rotate r⁻¹ y, ?_, ?_⟩
    · rw [mem_closedBall, dist_zero_right, nf_rotate_norm]
      exact hy
    · simp only [nf_rotate_rotate_inv]
      exact add_comm _ _
  -- Each copy is covered by the preimages of the pieces.
  have hcov : ∀ (r : SO3) (c : R3) (A : Set R3),
      A = (fun x => rotate r x + c) '' closedBall 0 1 → A ⊆ A₁ ∪ A₂ → NfCov e g P c := by
    intro r c A hA hsub y hy
    have hx : c + y ∈ ⋃ i, P' i := by
      rw [hP'U]
      exact hsub (hin r c A hA y hy)
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    have hmem : rotate (g i) (c + y) + v i ∈ P i := by
      rw [hgv i]
      exact ⟨_, hi, rfl⟩
    have hre : rotate (g i) (e i) = -(v i) := nf_rotate_rotate_inv _ _
    have heq : rotate (g i) (c + y) + v i = rotate (g i) (y - (e i - c)) := by
      rw [nf_rotate_sub, nf_rotate_sub, hre, nf_rotate_add]
      abel
    rw [heq] at hmem
    refine ⟨i, ?_, hmem⟩
    have hPB : P i ⊆ closedBall 0 1 := hPU ▸ subset_iUnion P i
    have := hPB hmem
    rwa [mem_closedBall, dist_zero_right, nf_rotate_norm] at this
  -- The two copies are disjoint unit balls, so their centres are more than `2` apart.
  have hdist : 2 < ‖c₁ - c₂‖ := by
    by_contra hle
    push Not at hle
    have h1 : c₁ + (1 / 2 : ℝ) • (c₂ - c₁) ∈ A₁ := hin r₁ c₁ A₁ hA₁ _ (by
      rw [norm_smul, norm_sub_rev]
      norm_num
      linarith)
    have h2 : c₂ + (1 / 2 : ℝ) • (c₁ - c₂) ∈ A₂ := hin r₂ c₂ A₂ hA₂ _ (by
      rw [norm_smul]
      norm_num
      linarith)
    have heq : c₂ + (1 / 2 : ℝ) • (c₁ - c₂) = c₁ + (1 / 2 : ℝ) • (c₂ - c₁) := by module
    rw [heq] at h2
    exact Set.disjoint_left.1 hdisj h1 h2
  exact nf_core hP hdist (hcov r₁ c₁ A₁ hA₁ subset_union_left)
    (hcov r₂ c₂ A₂ hA₂ subset_union_right)

end Halbeisen
