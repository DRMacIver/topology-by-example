/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Overlap
import Mathlib.Analysis.InnerProductSpace.StarOrder
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic

/-!
# From a small point stabilizer to small compressions

A relative rotation of a finite-dimensional subspace and an orthogonal copy, obtained
from a countable cover, gives access to a ball of operator compressions. The dilation
of a contraction uses a factorization of the positive defect operator. Unitaries with
equal compressions belong to the same double coset of the pointwise stabilizer.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

variable {H V : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]

private theorem match_maps {M : Type} [AddCommGroup M] [Module ℂ M] [FiniteDimensional ℂ M]
    (f g : M →ₗ[ℂ] H) (h : ∀ x, ‖f x‖ = ‖g x‖) :
    ∃ w : UnitarySOT H, ∀ x, w (f x) = g x := by
  obtain ⟨r, hr⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  have he (x : LinearMap.range f) : f (r x) = x :=
    congrArg Subtype.val (LinearMap.congr_fun hr x)
  let u : LinearMap.range f →ₗᵢ[ℂ] H :=
    ⟨g.comp r, fun x => (h (r x)).symm.trans (congrArg norm (he x))⟩
  obtain ⟨w, hw⟩ := match_frames (LinearMap.range f).subtypeₗᵢ u
  refine ⟨w, fun x => (hw (f.rangeRestrict x)).trans ?_⟩
  change g (r (f.rangeRestrict x)) = g x
  rw [← sub_eq_zero, ← map_sub, ← norm_eq_zero, ← h, map_sub, he]
  simp

private theorem match_pair (e j f k : V →ₗᵢ[ℂ] H)
    (h : ∀ x y, inner ℂ (e x) (j y) = inner ℂ (f x) (k y)) :
    ∃ w : UnitarySOT H, (∀ x, w (e x) = f x) ∧ ∀ x, w (j x) = k x := by
  let A := e.toLinearMap.coprod j.toLinearMap
  let B := f.toLinearMap.coprod k.toLinearMap
  have he : ∀ x, ‖A x‖ = ‖B x‖ := by
    rintro ⟨x, y⟩
    change ‖e x + j y‖ = ‖f x + k y‖
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    simp only [norm_add_sq (𝕜 := ℂ), LinearIsometry.norm_map, h]
  obtain ⟨w, hw⟩ := match_maps A B he
  exact ⟨w, fun x => by simpa [A, B] using hw (x, 0),
    fun y => by simpa [A, B] using hw (0, y)⟩

private theorem defect (T : V →L[ℂ] V) (ht : ∀ x, ‖T x‖ ≤ ‖x‖) :
    ∃ S : V →L[ℂ] V, ∀ x, ‖T x‖ ^ 2 + ‖S x‖ ^ 2 = ‖x‖ ^ 2 := by
  have : CompleteSpace V := FiniteDimensional.completeSpace ℂ V
  let P := 1 - star T * T
  have hp (x : V) : inner ℂ (P x) x = ((‖x‖ ^ 2 - ‖T x‖ ^ 2 : ℝ) : ℂ) := by
    simp [P, inner_sub_left, ContinuousLinearMap.star_eq_adjoint,
      ContinuousLinearMap.adjoint_inner_left, inner_self_eq_norm_sq_to_K]
  have hP : 0 ≤ P := by
    rw [ContinuousLinearMap.nonneg_iff_isPositive, ContinuousLinearMap.isPositive_iff_complex]
    intro x
    rw [hp]
    have h := sub_nonneg.mpr (pow_le_pow_left₀ (norm_nonneg _) (ht x) 2)
    simpa only [RCLike.re_to_complex, Complex.ofReal_re, true_and] using And.intro
      (rfl : ((‖x‖ ^ 2 - ‖T x‖ ^ 2 : ℝ) : ℂ) = _) h
  obtain ⟨S, hs⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hP
  refine ⟨S, fun x => ?_⟩
  have h := congrArg Complex.re (hp x)
  rw [hs, mul_apply_eq_comp, ContinuousLinearMap.star_eq_adjoint,
    ContinuousLinearMap.adjoint_inner_left, Complex.ofReal_re] at h
  change RCLike.re (inner ℂ (S x) (S x)) = _ at h
  rw [inner_self_eq_norm_sq] at h
  linarith

private theorem rotation (e j : V →ₗᵢ[ℂ] H) (he : ∀ x y, inner ℂ (e x) (j y) = 0)
    (a b : ℝ) (hab : a ^ 2 + b ^ 2 = 1) :
    ∃ w : UnitarySOT H, (∀ x, w (e x) = (a : ℂ) • e x + (b : ℂ) • j x) ∧
      ∀ x, w (j x) = (b : ℂ) • e x + (-a : ℂ) • j x := by
  have hf (c d : ℝ) (hcd : c ^ 2 + d ^ 2 = 1) (x : V) :
      ‖(c : ℂ) • e x + (d : ℂ) • j x‖ = ‖x‖ := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [norm_add_sq (𝕜 := ℂ), inner_smul_left, inner_smul_right, he]
    simp only [mul_zero, map_zero, add_zero, norm_smul, LinearIsometry.norm_map,
      Complex.norm_real, Real.norm_eq_abs, mul_pow, sq_abs, ← add_mul, hcd, one_mul]
  let f : V →ₗᵢ[ℂ] H :=
    ⟨(a : ℂ) • e.toLinearMap + (b : ℂ) • j.toLinearMap, hf a b hab⟩
  let k : V →ₗᵢ[ℂ] H :=
    ⟨(b : ℂ) • e.toLinearMap + (-a : ℂ) • j.toLinearMap, fun x => by
      change ‖(b : ℂ) • e x + (-a : ℂ) • j x‖ = ‖x‖
      simpa only [Complex.ofReal_neg] using hf b (-a) (by nlinarith) x⟩
  apply match_pair e j f k
  intro x y
  change inner ℂ (e x) (j y) =
    inner ℂ ((a : ℂ) • e x + (b : ℂ) • j x) ((b : ℂ) • e y + (-a : ℂ) • j y)
  simp only [he, inner_add_left, inner_add_right, inner_smul_left, inner_smul_right,
    inner_eq_zero_symm.mp (he y x), LinearIsometry.inner_map_map, Complex.conj_ofReal]
  ring

private theorem small_rotation (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε)
    (e j : V →ₗᵢ[ℂ] H) (he : ∀ x y, inner ℂ (e x) (j y) = 0) :
    ∃ (w : UnitarySOT H) (c s : ℝ), L.len w ≤ ε ∧ s ≠ 0 ∧
      ∀ x, w (e x) = (c : ℂ) • e x + (s : ℂ) • j x := by
  choose P hp hp' using fun t => rotation e j he _ _ (Real.cos_sq_add_sin_sq (Real.arctan t))
  obtain ⟨f, hf⟩ := L.cover ε hε
  have h : ¬Function.Injective (f ∘ P) := fun h' => not_countable h'.countable
  unfold Function.Injective at h
  push Not at h
  obtain ⟨u, v, huv, hne⟩ := h
  let a := Real.arctan u
  let b := Real.arctan v
  refine ⟨(P u)⁻¹ * P v, Real.cos (a - b), Real.sin (a - b), hf _ _ huv, ?_, fun x => ?_⟩
  · have hl := Real.arctan_mem_Ioo u
    have hr := Real.arctan_mem_Ioo v
    change -_ < a ∧ a < _ at hl
    change -_ < b ∧ b < _ at hr
    rw [Ne, Real.sin_eq_zero_iff_of_lt_of_lt (by linarith) (by linarith), sub_eq_zero]
    exact fun h' => hne (Real.arctan_injective h')
  · rw [UnitarySOT.mul_apply]
    have h₁ : (Real.cos b : ℂ) = (Real.cos a : ℂ) * (Real.cos (a-b) : ℂ) +
        (Real.sin a : ℂ) * (Real.sin (a-b) : ℂ) := by
      norm_cast
      rw [← Real.cos_sub, sub_sub_cancel]
    have h₂ : (Real.sin b : ℂ) = (Real.sin a : ℂ) * (Real.cos (a-b) : ℂ) -
        (Real.cos a : ℂ) * (Real.sin (a-b) : ℂ) := by
      norm_cast
      rw [← Real.sin_sub, sub_sub_cancel]
    have h₃ : P v (e x) = P u ((Real.cos (a-b) : ℂ) • e x + (Real.sin (a-b) : ℂ) • j x) := by
      change P v (e x) = toLIE (P u) _
      rw [map_add, map_smul, map_smul, coe_toLIE, hp, hp, hp']
      unfold a b at *
      rw [h₁, h₂]
      module
    rw [h₃, inv_apply_self]

private theorem dilate (e j k : V →ₗᵢ[ℂ] H)
    (hej : ∀ x y, inner ℂ (e x) (j y) = 0) (hek : ∀ x y, inner ℂ (e x) (k y) = 0)
    (hjk : ∀ x y, inner ℂ (j x) (k y) = 0)
    (T : V →L[ℂ] V) (ht : ∀ x, ‖T x‖ ≤ ‖x‖) :
    ∃ u : UnitarySOT H, (∀ x, u (e x) = e x) ∧
      (∀ x y, inner ℂ (e x) (u (j y)) = 0) ∧
      ∀ x y, inner ℂ (j x) (u (j y)) = inner ℂ x (T y) := by
  obtain ⟨S, hs⟩ := defect T ht
  let f := j.toLinearMap.comp T.toLinearMap + k.toLinearMap.comp S.toLinearMap
  have hn (x : V) : ‖f x‖ = ‖x‖ := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    change ‖j (T x) + k (S x)‖ ^ 2 = _
    simp only [norm_add_sq (𝕜 := ℂ), hjk, map_zero, mul_zero, add_zero,
      LinearIsometry.norm_map, hs]
  let w : V →ₗᵢ[ℂ] H := ⟨f, hn⟩
  have hw (x y : V) : inner ℂ (e x) (w y) = 0 := by
    change inner ℂ (e x) (j (T y) + k (S y)) = 0
    rw [inner_add_right, hej, hek, add_zero]
  obtain ⟨u, hu, hu'⟩ := match_pair e j e w fun x y => (hej x y).trans (hw x y).symm
  refine ⟨u, hu, fun x y => by rw [hu', hw], fun x y => ?_⟩
  rw [hu']
  change inner ℂ (j x) (j (T y) + k (S y)) = _
  rw [inner_add_right, hjk, add_zero, j.inner_map_map]

private theorem realize (L : Displacement (UnitarySOT H)) (ε : ℝ)
    (e j k : V →ₗᵢ[ℂ] H)
    (hej : ∀ x y, inner ℂ (e x) (j y) = 0) (hek : ∀ x y, inner ℂ (e x) (k y) = 0)
    (hjk : ∀ x y, inner ℂ (j x) (k y) = 0)
    (h : ∀ u : UnitarySOT H, (∀ x, u (e x) = e x) → L.len u ≤ ε)
    (w : UnitarySOT H) (c s : ℝ) (hl : L.len w ≤ ε)
    (hw : ∀ x, w (e x) = (c : ℂ) • e x + (s : ℂ) • j x)
    (T : V →L[ℂ] V) (ht : ∀ x, ‖T x‖ ≤ ‖x‖) :
    ∃ v : UnitarySOT H, L.len v ≤ 3 * ε ∧ ∀ x y,
      inner ℂ (e x) (v (e y)) =
      (c : ℂ) ^ 2 * inner ℂ x y + (s : ℂ) ^ 2 * inner ℂ x (T y) := by
  obtain ⟨u, hu, h₁, h₂⟩ := dilate e j k hej hek hjk T ht
  refine ⟨w⁻¹ * u * w, ?_, fun x y => ?_⟩
  · linarith [L.inv w, h u hu, L.mul w⁻¹ u, L.mul (w⁻¹ * u) w]
  · simp only [UnitarySOT.mul_apply]
    rw [← (toLIE w).inner_map_map, coe_toLIE, apply_inv_self, hw, hw]
    change inner ℂ _ (toLIE u _) = _
    rw [map_add, map_smul, map_smul, coe_toLIE, hu]
    simp only [inner_add_left, inner_add_right, inner_smul_left, inner_smul_right,
      Complex.conj_ofReal, h₁, h₂, inner_eq_zero_symm.mp (hej y x), e.inner_map_map]
    ring

private theorem match_compression (L : Displacement (UnitarySOT H)) (ε : ℝ)
    (e : V →ₗᵢ[ℂ] H) (h : ∀ u : UnitarySOT H, (∀ x, u (e x) = e x) → L.len u ≤ ε)
    (v g : UnitarySOT H) (hg : ∀ x y, inner ℂ (e x) (v (e y)) = inner ℂ (e x) (g (e y))) :
    L.len g ≤ L.len v + 2 * ε := by
  obtain ⟨u, hu, hu'⟩ := match_pair e ((toLIE v).toLinearIsometry.comp e) e
    ((toLIE g).toLinearIsometry.comp e) hg
  have hfix : ∀ x, ((u * v)⁻¹ * g) (e x) = e x := by
    intro x
    have he : (u * v) (e x) = g (e x) := hu' x
    rw [UnitarySOT.mul_apply, ← he, inv_apply_self]
  have ht := L.mul (u * v) ((u * v)⁻¹ * g)
  rw [mul_inv_cancel_left] at ht
  linarith [h u hu, h _ hfix, L.mul u v]

private theorem unit_ball (E : Submodule ℂ H) [FiniteDimensional ℂ E]
    {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ g : UnitarySOT H in 𝓝 1, ∀ x : E, ‖g x - x‖ ≤ δ * ‖x‖ := by
  let := FiniteDimensional.proper ℂ E
  let U := {p : UnitarySOT H × E | ‖p.1 p.2 - p.2‖ < δ}
  have hc : Continuous (fun p : UnitarySOT H × E => (p.2 : H)) :=
    continuous_subtypeVal.comp continuous_snd
  have hu : IsOpen U := isOpen_lt
    ((UnitarySOT.continuous_eval.comp (continuous_fst.prodMk hc)).sub hc).norm continuous_const
  let S := Metric.sphere (0 : E) 1
  have ha : {1} ×ˢ S ⊆ U := by
    rintro ⟨g, x⟩ ⟨hg, _⟩
    change g = 1 at hg
    simp [U, hg, UnitarySOT.one_apply, hδ]
  obtain ⟨u, v, h₁, _, h₂, h₃, h₄⟩ :=
    generalized_tube_lemma isCompact_singleton (isCompact_sphere _ _) hu ha
  filter_upwards [h₁.mem_nhds (h₂ (mem_singleton (1 : UnitarySOT H)))] with g hg
  intro x
  by_cases hx : x = 0
  · subst x
    simp [show g 0 = 0 from map_zero (toLIE g)]
  have hn := norm_pos_iff.mpr hx
  let a := (‖x‖ : ℂ)⁻¹
  have he : ‖a‖ = ‖x‖⁻¹ := by simp [a]
  have hy : a • x ∈ S := by
    rw [Metric.mem_sphere, dist_zero_right, norm_smul, he, inv_mul_cancel₀ hn.ne']
  have hb : ‖toLIE g (a • (x : H)) - a • (x : H)‖ < δ :=
    h₄ (a := (g, a • x)) ⟨hg, h₃ hy⟩
  rw [map_smul, ← smul_sub, norm_smul, he, inv_mul_eq_div, div_lt_iff₀ hn] at hb
  exact hb.le

variable [CompleteSpace H] [TopologicalSpace.SeparableSpace H]

private theorem spare (hi : ¬FiniteDimensional ℂ H) (E : Submodule ℂ H)
    [FiniteDimensional ℂ E] (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] : ∃ j : V →ₗᵢ[ℂ] H, ∀ x, j x ∈ Eᗮ := by
  have h : ¬FiniteDimensional ℂ Eᗮ := by
    intro hf
    apply hi
    apply FiniteDimensional.of_surjective (E ⊔ Eᗮ).subtype
    intro x
    exact ⟨⟨x, by rw [Submodule.sup_orthogonal_of_hasOrthogonalProjection]; trivial⟩, rfl⟩
  obtain ⟨b⟩ := countable_basis h
  obtain ⟨j⟩ := embed_finite b.orthonormal V
  exact ⟨Eᗮ.subtypeₗᵢ.comp j, fun x => (j x).property⟩

omit [CompleteSpace H] [TopologicalSpace.SeparableSpace H] in
private theorem compress_delta (E : Submodule ℂ H) [FiniteDimensional ℂ E]
    (v g : UnitarySOT H) (s : ℝ) (hs : s ≠ 0)
    (hg : ∀ x : E, ‖g x - x‖ ≤ s ^ 2 * ‖x‖) :
    ∃ T : E →L[ℂ] E, (∀ x, ‖T x‖ ≤ ‖x‖) ∧ ∀ x y : E,
      (s : ℂ) ^ 2 * inner ℂ x (T y) =
        inner ℂ (x : H) (v (g y)) - inner ℂ (x : H) (v y) := by
  let e := E.subtypeL
  let f := (toLIE v).toContinuousLinearEquiv.toContinuousLinearMap
  let h := (toLIE g).toContinuousLinearEquiv.toContinuousLinearMap
  let T := E.orthogonalProjectionOnto.comp ((f.comp (h.comp e)) - (f.comp e))
  have he (x : E) : T x = E.orthogonalProjectionOnto (v (g x) - v x) := rfl
  refine ⟨((s : ℂ) ^ 2)⁻¹ • T, fun x => ?_, fun x y => ?_⟩
  · rw [smul_apply, norm_smul, norm_inv, norm_pow, Complex.norm_real,
      Real.norm_eq_abs, sq_abs, inv_mul_le_iff₀ (sq_pos_of_ne_zero hs), he]
    refine (E.orthogonalProjectionOnto.le_of_opNorm_le
      E.orthogonalProjectionOnto_norm_le _).trans ?_
    rw [one_mul, ← dist_eq_norm, dist_apply, dist_eq_norm]
    exact hg x
  · rw [smul_apply, inner_smul_right, ← mul_assoc,
      mul_inv_cancel₀ (by exact pow_ne_zero 2 (Complex.ofReal_ne_zero.mpr hs)), one_mul, he,
      Submodule.inner_orthogonalProjectionOnto_eq_of_mem_left, inner_sub_right]

/-- A displacement bound on a finite frame stabilizer gives a bound on a strong
neighborhood of the identity. -/
theorem small_neighborhood (hi : ¬FiniteDimensional ℂ H)
    (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε)
    (E : Submodule ℂ H) [FiniteDimensional ℂ E]
    (h : ∀ u : UnitarySOT H, (∀ x ∈ E, u x = x) → L.len u ≤ ε) :
    ∀ᶠ g : UnitarySOT H in 𝓝 1, L.len g ≤ 8 * ε := by
  let e := E.subtypeₗᵢ
  obtain ⟨j, hj⟩ := spare hi E E
  obtain ⟨k, hk⟩ := spare hi (E ⊔ LinearMap.range j.toLinearMap) E
  have hej (x y : E) : inner ℂ (e x) (j y) = 0 := hj y _ x.property
  have hek (x y : E) : inner ℂ (e x) (k y) = 0 := hk y _ (Submodule.mem_sup_left x.property)
  have hjk (x y : E) : inner ℂ (j x) (k y) = 0 :=
    hk y _ (Submodule.mem_sup_right ⟨x, rfl⟩)
  have h' (u : UnitarySOT H) (hu : ∀ x, u (e x) = e x) : L.len u ≤ ε :=
    h _ fun x hx => hu ⟨x, hx⟩
  obtain ⟨w, c, s, hl, hs, hw⟩ := small_rotation L hε e j hej
  have liftT := realize L ε e j k hej hek hjk h' w c s hl hw
  obtain ⟨v, hv, hv'⟩ := liftT 0 (by simp)
  filter_upwards [unit_ball E (sq_pos_of_ne_zero hs)] with g hg
  obtain ⟨T, ht, ht'⟩ := compress_delta E v g s hs hg
  obtain ⟨u, hu, hu'⟩ := liftT T ht
  have hc (x y : E) : inner ℂ (e x) (u (e y)) = inner ℂ (e x) ((v * g) (e y)) := by
    rw [hu', ht']
    have h₀ := hv' x y
    simp only [zero_apply, inner_zero_right, mul_zero, add_zero] at h₀
    rw [← h₀]
    exact add_sub_cancel _ _
  have hm := match_compression L ε e h' u (v * g) hc
  have hp := L.mul v⁻¹ (v * g)
  rw [inv_mul_cancel_left, L.inv] at hp
  linarith

end TopologyByExample.OpenProblems.Solutions.PestovUnitary
