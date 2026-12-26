/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Convex.GaugeRescale
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
import Mathlib.Tactic

/-!
# Pushing large sets into small sets of a cube

Let `e` and `q` be points of the boundary of a finite-dimensional cube, let `P` be a closed
set which does not contain `e`, and let `O` be a neighbourhood of `q`. We show that some
homeomorphism of the cube maps `P` into `O`. The cube is homeomorphic to a Euclidean ball. For
a unit vector `e` the projective maps `x ↦ ((s - τ) e + √(1 - τ²) (x - s e)) / (1 - τ s)`,
where `s` is the inner product of `x` and `e`, are homeomorphisms of the ball, and they move
all points outside a neighbourhood of `e` close to `- e` if `τ` is close to `1`. A reflection
moves `- e` to any other unit vector.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Metric Topology Filter
open scoped InnerProductSpace

namespace TopologyByExample.OpenProblems.Resolved.BallPush

section Boost

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The projective map which moves the points of the ball away from `e`. -/
private noncomputable def boost (e : E) (τ : ℝ) (x : E) : E :=
  ((⟪x, e⟫_ℝ - τ) / (1 - τ * ⟪x, e⟫_ℝ)) • e +
    (√(1 - τ ^ 2) / (1 - τ * ⟪x, e⟫_ℝ)) • (x - ⟪x, e⟫_ℝ • e)

variable {e : E} {τ : ℝ}

private theorem abs_inner_le (he : ‖e‖ = 1) {x : E} (hx : ‖x‖ ≤ 1) : |⟪x, e⟫_ℝ| ≤ 1 :=
  (abs_real_inner_le_norm x e).trans (by rw [he, mul_one]; exact hx)

private theorem denom_pos (he : ‖e‖ = 1) (hτ : |τ| < 1) {x : E} (hx : ‖x‖ ≤ 1) :
    0 < 1 - τ * ⟪x, e⟫_ℝ := by
  have h1 : |τ * ⟪x, e⟫_ℝ| < 1 := by
    rw [abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) (abs_inner_le he hx)).trans_lt hτ
  linarith [(abs_lt.1 h1).2]

private theorem inner_self_one (he : ‖e‖ = 1) : ⟪e, e⟫_ℝ = 1 := by
  rw [real_inner_self_eq_norm_sq, he, one_pow]

private theorem inner_rest (he : ‖e‖ = 1) (x : E) : ⟪x - ⟪x, e⟫_ℝ • e, e⟫_ℝ = 0 := by
  rw [inner_sub_left, inner_smul_left, inner_self_one he]
  simp

private theorem inner_boost (he : ‖e‖ = 1) (x : E) :
    ⟪boost e τ x, e⟫_ℝ = (⟪x, e⟫_ℝ - τ) / (1 - τ * ⟪x, e⟫_ℝ) := by
  rw [boost, inner_add_left, inner_smul_left, inner_smul_left, inner_rest he, inner_self_one he]
  simp

private theorem norm_sq_combination (he : ‖e‖ = 1) (a b : ℝ) (x : E) :
    ‖a • e + b • (x - ⟪x, e⟫_ℝ • e)‖ ^ 2 = a ^ 2 + b ^ 2 * (‖x‖ ^ 2 - ⟪x, e⟫_ℝ ^ 2) := by
  have h1 : ⟪e, x - ⟪x, e⟫_ℝ • e⟫_ℝ = 0 := by rw [real_inner_comm, inner_rest he]
  have h2 : ‖x - ⟪x, e⟫_ℝ • e‖ ^ 2 = ‖x‖ ^ 2 - ⟪x, e⟫_ℝ ^ 2 := by
    rw [norm_sub_sq_real, inner_smul_right, norm_smul, he, Real.norm_eq_abs, mul_one, sq_abs]
    ring
  rw [norm_add_sq_real, inner_smul_left, inner_smul_right, h1, norm_smul, norm_smul, he, mul_pow,
    mul_pow, h2, Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, sq_abs]
  simp

private theorem norm_boost_le (he : ‖e‖ = 1) (hτ : |τ| < 1) {x : E} (hx : ‖x‖ ≤ 1) :
    ‖boost e τ x‖ ≤ 1 := by
  have hD := denom_pos he hτ hx
  have hτ2 : 0 < 1 - τ ^ 2 := by
    have := (sq_lt_one_iff_abs_lt_one τ).2 hτ
    linarith
  have h1 : ‖boost e τ x‖ ^ 2 ≤ 1 := by
    rw [boost, norm_sq_combination he, div_pow, div_pow, Real.sq_sqrt hτ2.le, div_mul_eq_mul_div,
      ← add_div, div_le_one (by positivity)]
    have h2 : ‖x‖ ^ 2 ≤ 1 := pow_le_one₀ (norm_nonneg _) hx
    nlinarith [mul_nonneg hτ2.le (sub_nonneg.2 h2)]
  exact (sq_le_one_iff₀ (norm_nonneg _)).1 h1

private theorem scalar_inverse {s τ : ℝ} (h : 1 - τ * s ≠ 0) (h' : 1 - τ ^ 2 ≠ 0) :
    ((s - τ) / (1 - τ * s) - -τ) / ((1 - τ ^ 2) / (1 - τ * s)) = s := by
  rw [sub_neg_eq_add, div_add' _ _ _ h, div_div_div_cancel_right₀ h, div_eq_iff h']
  ring

private theorem scalar_add_one {s τ : ℝ} (h : 1 - τ * s ≠ 0) :
    (s - τ) / (1 - τ * s) + 1 = (1 - τ) * (1 + s) / (1 - τ * s) := by
  rw [div_add_one h]
  congr 1
  ring

private theorem boost_neg_boost (he : ‖e‖ = 1) (hτ : |τ| < 1) {x : E} (hx : ‖x‖ ≤ 1) :
    boost e (-τ) (boost e τ x) = x := by
  have hD := denom_pos he hτ hx
  have hτ2 : 0 < 1 - τ ^ 2 := by
    have := (sq_lt_one_iff_abs_lt_one τ).2 hτ
    linarith
  set s := ⟪x, e⟫_ℝ with hs
  have hD' : 1 - τ * s ≠ 0 := hD.ne'
  have hτ3 : 1 - τ ^ 2 ≠ 0 := hτ2.ne'
  have h1 : boost e τ x - ((s - τ) / (1 - τ * s)) • e =
      (√(1 - τ ^ 2) / (1 - τ * s)) • (x - s • e) := by
    rw [boost, ← hs, add_sub_cancel_left]
  have h2 : 1 - -τ * ((s - τ) / (1 - τ * s)) = (1 - τ ^ 2) / (1 - τ * s) := by
    field_simp
    ring
  rw [boost, inner_boost he, ← hs, h1, h2, smul_smul]
  have h3 := scalar_inverse hD' hτ3
  have h4 : √(1 - (-τ) ^ 2) / ((1 - τ ^ 2) / (1 - τ * s)) * (√(1 - τ ^ 2) / (1 - τ * s)) = 1 := by
    rw [neg_sq]
    have h5 := Real.mul_self_sqrt hτ2.le
    field_simp
    linarith [h5]
  rw [h3, h4, one_smul, add_sub_cancel]

private theorem continuousOn_boost (he : ‖e‖ = 1) (hτ : |τ| < 1) :
    ContinuousOn (boost e τ) (closedBall 0 1) := by
  have h1 : Continuous fun x : E ↦ ⟪x, e⟫_ℝ := continuous_id.inner continuous_const
  have h2 : ∀ x ∈ closedBall (0 : E) 1, 1 - τ * ⟪x, e⟫_ℝ ≠ 0 := fun x hx ↦
    (denom_pos he hτ (mem_closedBall_zero_iff.1 hx)).ne'
  have h3 : Continuous fun x : E ↦ 1 - τ * ⟪x, e⟫_ℝ :=
    continuous_const.sub (continuous_const.mul h1)
  exact (((h1.sub continuous_const).continuousOn.div h3.continuousOn h2).smul
    continuousOn_const).add ((continuousOn_const.div h3.continuousOn h2).smul
      (continuous_id.sub (h1.smul continuous_const)).continuousOn)

/-- The projective map as a homeomorphism of the ball. -/
private noncomputable def boostHomeo (he : ‖e‖ = 1) (hτ : |τ| < 1) :
    closedBall (0 : E) 1 ≃ₜ closedBall (0 : E) 1 where
  toFun x := ⟨boost e τ x, mem_closedBall_zero_iff.2
    (norm_boost_le he hτ (mem_closedBall_zero_iff.1 x.property))⟩
  invFun x := ⟨boost e (-τ) x, mem_closedBall_zero_iff.2
    (norm_boost_le he (by rwa [abs_neg]) (mem_closedBall_zero_iff.1 x.property))⟩
  left_inv x := Subtype.ext (boost_neg_boost he hτ (mem_closedBall_zero_iff.1 x.property))
  right_inv x := Subtype.ext (by
    have := boost_neg_boost he (τ := -τ) (by rwa [abs_neg]) (mem_closedBall_zero_iff.1 x.property)
    rwa [neg_neg] at this)
  continuous_toFun := (continuousOn_iff_continuous_domRestrict.1
    (continuousOn_boost he hτ)).subtype_mk _
  continuous_invFun := (continuousOn_iff_continuous_domRestrict.1
    (continuousOn_boost he (by rwa [abs_neg]))).subtype_mk _

private theorem norm_boost_add_le (he : ‖e‖ = 1) (h0 : 0 ≤ τ) (hτ : τ < 1) {c : ℝ} (hc0 : 0 ≤ c)
    (hc : c < 1) {x : E} (hx : ‖x‖ ≤ 1) (hxc : ⟪x, e⟫_ℝ ≤ c) :
    ‖boost e τ x + e‖ ^ 2 ≤ (2 * (1 - τ) / (1 - c)) ^ 2 + (1 - τ ^ 2) / (1 - c) ^ 2 := by
  have hτ' : |τ| < 1 := by rwa [abs_of_nonneg h0]
  have hD := denom_pos he hτ' hx
  set s := ⟪x, e⟫_ℝ with hs
  have hs1 := abs_le.1 (abs_inner_le he hx)
  have hDc : 1 - c ≤ 1 - τ * s := by nlinarith
  have hc1 : 0 < 1 - c := by linarith
  have h1 : boost e τ x + e = ((s - τ) / (1 - τ * s) + 1) • e +
      (√(1 - τ ^ 2) / (1 - τ * s)) • (x - s • e) := by
    rw [boost, ← hs, add_smul, one_smul]
    abel
  have hτ2 : 0 ≤ 1 - τ ^ 2 := by nlinarith
  rw [h1, hs, norm_sq_combination he, ← hs, div_pow _ (1 - τ * s), Real.sq_sqrt hτ2]
  have hD' : 1 - τ * s ≠ 0 := hD.ne'
  have h2 := scalar_add_one hD'
  have h3 : 0 ≤ (s - τ) / (1 - τ * s) + 1 := by
    rw [h2]
    exact div_nonneg (mul_nonneg (by linarith) (by linarith [hs1.1])) hD.le
  have h4 : (s - τ) / (1 - τ * s) + 1 ≤ 2 * (1 - τ) / (1 - c) := by
    rw [h2]
    exact div_le_div₀ (by nlinarith) (by nlinarith [hs1.2]) hc1 hDc
  have h5 : (1 - τ ^ 2) / (1 - τ * s) ^ 2 * (‖x‖ ^ 2 - s ^ 2) ≤ (1 - τ ^ 2) / (1 - c) ^ 2 := by
    have h6 : ‖x‖ ^ 2 - s ^ 2 ≤ 1 := by nlinarith [pow_le_one₀ (n := 2) (norm_nonneg x) hx]
    refine (mul_le_of_le_one_right (by positivity) h6).trans ?_
    exact div_le_div_of_nonneg_left hτ2 (by positivity) (pow_le_pow_left₀ hc1.le hDc 2)
  exact add_le_add (pow_le_pow_left₀ h3 h4 2) h5

/-- A homeomorphism of the ball which maps a closed set which misses a boundary point close to
another boundary point. -/
private theorem exists_ball_push [ProperSpace E] {e q : E} (he : ‖e‖ = 1) (hq : ‖q‖ = 1)
    {P : Set (closedBall (0 : E) 1)} (hP : IsClosed P) (heP : ∀ x ∈ P, x.val ≠ e)
    {O : Set (closedBall (0 : E) 1)} (hO : IsOpen O) (hqO : ∀ x : closedBall (0 : E) 1,
      x.val = q → x ∈ O) :
    ∃ g : closedBall (0 : E) 1 ≃ₜ closedBall (0 : E) 1, ∀ x ∈ P, g x ∈ O := by
  have : CompactSpace (closedBall (0 : E) 1) :=
    isCompact_iff_compactSpace.1 (isCompact_closedBall 0 1)
  have hn (x : closedBall (0 : E) 1) : ‖x.val‖ ≤ 1 := mem_closedBall_zero_iff.1 x.property
  -- the inner products with `e` are bounded away from `1`
  obtain ⟨c, hc0, hc1, hc⟩ : ∃ c : ℝ, 0 ≤ c ∧ c < 1 ∧ ∀ x ∈ P, ⟪x.val, e⟫_ℝ ≤ c := by
    rcases P.eq_empty_or_nonempty with rfl | hne
    · exact ⟨0, le_rfl, one_pos, by simp⟩
    · obtain ⟨x, hx, hmax⟩ := hP.isCompact.exists_isMaxOn hne
        (f := fun x : closedBall (0 : E) 1 ↦ ⟪x.val, e⟫_ℝ)
          (continuous_subtypeVal.inner continuous_const).continuousOn
      refine ⟨max 0 ⟪x.val, e⟫_ℝ, le_max_left _ _, max_lt one_pos ?_, fun y hy ↦
        (hmax hy).trans (le_max_right _ _)⟩
      refine lt_of_le_of_ne ((le_abs_self _).trans (abs_inner_le he (hn x))) fun h ↦ heP x hx ?_
      have h1 : ‖x.val - e‖ ^ 2 ≤ 0 := by
        rw [norm_sub_sq_real, h, he]
        nlinarith [pow_le_one₀ (n := 2) (norm_nonneg x.val) (hn x)]
      have h2 : ‖x.val - e‖ = 0 :=
        (pow_eq_zero_iff two_ne_zero).1 (le_antisymm h1 (sq_nonneg _))
      exact sub_eq_zero.1 (norm_eq_zero.1 h2)
  -- a reflection maps `- e` to `q`
  let T : E ≃ₗᵢ[ℝ] E := Submodule.reflection (Submodule.span ℝ {-e - q})ᗮ
  have hT : T (-e) = q := Submodule.reflection_sub (by rw [norm_neg, he, hq])
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hO
  have hqV : q ∈ V := hqO ⟨q, mem_closedBall_zero_iff.2 hq.le⟩ rfl
  obtain ⟨ε, hε, hεV⟩ := Metric.isOpen_iff.1 hV q hqV
  obtain ⟨τ, h0, h1, hτ⟩ : ∃ τ : ℝ, 0 ≤ τ ∧ τ < 1 ∧
      (2 * (1 - τ) / (1 - c)) ^ 2 + (1 - τ ^ 2) / (1 - c) ^ 2 < ε ^ 2 := by
    have hcont : Continuous fun τ : ℝ ↦
        (2 * (1 - τ) / (1 - c)) ^ 2 + (1 - τ ^ 2) / (1 - c) ^ 2 := by fun_prop
    have h1 : ∀ᶠ τ : ℝ in 𝓝 1,
        (2 * (1 - τ) / (1 - c)) ^ 2 + (1 - τ ^ 2) / (1 - c) ^ 2 < ε ^ 2 :=
      hcont.continuousAt.eventually_lt_const (by simpa using by positivity)
    have h2 := (h1.filter_mono nhdsWithin_le_nhds).and
      (Ico_mem_nhdsLT (show (0 : ℝ) < 1 by norm_num))
    obtain ⟨τ, hτ, hτ1⟩ := h2.exists
    exact ⟨τ, hτ1.1, hτ1.2, hτ⟩
  let T' : closedBall (0 : E) 1 ≃ₜ closedBall (0 : E) 1 := T.toHomeomorph.subtype fun x ↦ by
    simp only [mem_closedBall_zero_iff]
    exact (T.norm_map x).symm ▸ Iff.rfl
  refine ⟨(boostHomeo he (by rwa [abs_of_nonneg h0])).trans T', fun x hx ↦ hεV ?_⟩
  change T (boost e τ x) ∈ ball q ε
  rw [mem_ball, dist_eq_norm, ← hT, ← T.map_sub, T.norm_map, sub_neg_eq_add]
  exact lt_of_pow_lt_pow_left₀ 2 hε.le
    ((norm_boost_add_le he h0 h1 hc0 hc1 (hn x) (hc x hx)).trans_lt hτ)

end Boost

/-- A homeomorphism of a finite-dimensional cube which maps a closed set which misses a point of the
boundary into a neighbourhood of another point of the boundary. -/
theorem exists_cube_push {ι : Type} [Finite ι] {e q : ι → unitInterval} {i j : ι}
    (he : e i = 0 ∨ e i = 1) (hq : q j = 0 ∨ q j = 1) {P : Set (ι → unitInterval)}
    (hP : IsClosed P) (heP : e ∉ P) {O : Set (ι → unitInterval)} (hO : IsOpen O) (hqO : q ∈ O) :
    ∃ g : (ι → unitInterval) ≃ₜ (ι → unitInterval), ∀ x ∈ P, g x ∈ O := by
  have := Fintype.ofFinite ι
  let E := EuclideanSpace ℝ ι
  let s : Set E := {x | ∀ i, x i ∈ Icc (0 : ℝ) 1}
  let co : E ≃ₜ (ι → ℝ) := (EuclideanSpace.equiv ι ℝ).toHomeomorph
  have hso : s = co ⁻¹' Set.pi univ fun _ ↦ Icc 0 1 := by
    ext x
    exact ⟨fun h i _ ↦ h i, fun h i ↦ h i (mem_univ i)⟩
  have hsc : IsClosed s := by
    rw [hso]
    exact (isClosed_set_pi fun _ _ ↦ isClosed_Icc).preimage co.continuous
  have hint : interior s = co ⁻¹' Set.pi univ fun _ ↦ Ioo 0 1 := by
    rw [hso, ← co.preimage_interior, interior_pi_set finite_univ]
    simp
  have hconv : Convex ℝ s := by
    intro x hx y hy a b ha hb hab i
    exact (convex_Icc (0 : ℝ) 1) (hx i) (hy i) ha hb hab
  have hbd : Bornology.IsBounded s := by
    have : IsCompact s := by
      rw [hso, co.isCompact_preimage]
      exact isCompact_univ_pi fun _ ↦ isCompact_Icc
    exact this.isBounded
  have hne : (interior s).Nonempty := by
    rw [hint]
    refine ⟨co.symm fun _ ↦ 1 / 2, ?_⟩
    rw [mem_preimage, co.apply_symm_apply]
    intro i _
    norm_num
  obtain ⟨h, -, h2, h3⟩ :=
    exists_homeomorph_image_interior_closure_frontier_eq_unitBall hconv hne hbd
  rw [hsc.closure_eq] at h2
  let k : (ι → unitInterval) ≃ₜ s :=
    { toFun := fun x ↦ ⟨co.symm fun i ↦ x i, fun i ↦ (x i).property⟩
      invFun := fun x i ↦ ⟨x.val i, x.property i⟩
      left_inv := fun x ↦ rfl
      right_inv := fun x ↦ rfl
      continuous_toFun := (co.symm.continuous.comp (continuous_pi fun i ↦
        continuous_subtypeVal.comp (continuous_apply i))).subtype_mk _
      continuous_invFun := continuous_pi fun i ↦ ((continuous_apply i).comp
        (co.continuous.comp continuous_subtypeVal)).subtype_mk _ }
  let Θ : (ι → unitInterval) ≃ₜ closedBall (0 : E) 1 :=
    k.trans ((h.image s).trans (Homeomorph.setCongr h2))
  have hbdry {x : ι → unitInterval} {i : ι} (hx : x i = 0 ∨ x i = 1) : ‖(Θ x).val‖ = 1 := by
    have h4 : (k x).val ∈ frontier s := by
      refine ⟨subset_closure (k x).property, fun hi ↦ ?_⟩
      rw [hint] at hi
      have h5 : ((x i : unitInterval) : ℝ) ∈ Ioo (0 : ℝ) 1 := hi i (mem_univ i)
      rcases hx with hx | hx <;> rw [hx] at h5
      · exact lt_irrefl _ h5.1
      · exact lt_irrefl _ h5.2
    have h5 : h (k x).val ∈ sphere (0 : E) 1 := h3 ▸ mem_image_of_mem h h4
    exact mem_sphere_zero_iff_norm.1 h5
  obtain ⟨g, hg⟩ := exists_ball_push (hbdry he) (hbdry hq) (hP.preimage Θ.symm.continuous)
    (fun x hx hxe ↦ heP (by
      have h4 : x = Θ e := Subtype.ext hxe
      rwa [mem_preimage, h4, Θ.symm_apply_apply] at hx))
    (hO.preimage Θ.symm.continuous) (fun x hx ↦ by
      have h4 : x = Θ q := Subtype.ext hx
      rwa [mem_preimage, h4, Θ.symm_apply_apply])
  refine ⟨Θ.trans (g.trans Θ.symm), fun x hx ↦ hg (Θ x) ?_⟩
  rwa [mem_preimage, Θ.symm_apply_apply]

end TopologyByExample.OpenProblems.Resolved.BallPush

end
