/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeControl
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# Projections which are small on disjoint functions have finite rank

Let P be a bounded projection on the space of continuous real functions on a compact space which
tends to 0 on bounded sequences with pairwise disjoint supports. By the control by finitely many
points there are a positive functional Λ and a constant C with ‖f‖² ≤ C Λ(f²) for all f in the range
of P. If f₁, …, fₙ in the range are orthonormal with respect to Λ, then f₁(x)² + ⋯ + fₙ(x)² ≤ C for
every point x, and an application of Λ gives n ≤ C Λ(1). So the range has finite dimension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {K : Type} [TopologicalSpace K] [CompactSpace K] {T : C(K, ℝ) →L[ℝ] C(K, ℝ)}

/-- On the range of the projection the norm is bounded by a positive quadratic form. -/
theorem SmallOnDisjoint.exists_functional (hT : SmallOnDisjoint T) (hTT : ∀ f, T (T f) = T f) :
    ∃ Λ : C(K, ℝ) →ₗ[ℝ] ℝ, ∃ c > 0, (∀ f : C(K, ℝ), (∀ x, 0 ≤ f x) → 0 ≤ Λ f) ∧
      ∀ f x, c * T f x ^ 2 ≤ Λ (T f * T f) := by
  obtain ⟨Q, δ, hδ, hQ⟩ := hT.exists_control
  let Λ : C(K, ℝ) →ₗ[ℝ] ℝ := ∑ x ∈ Q, absLin (ev T x)
  have hΛ (f : C(K, ℝ)) : Λ f = ∑ x ∈ Q, absLin (ev T x) f := LinearMap.sum_apply _ _ _
  have hΛ0 (f : C(K, ℝ)) (hf : ∀ x, 0 ≤ f x) : 0 ≤ Λ f := by
    rw [hΛ]
    exact Finset.sum_nonneg fun x _ => absLin_nonneg hf
  have hΛm (f g : C(K, ℝ)) (h : ∀ x, f x ≤ g x) : Λ f ≤ Λ g := by
    have := hΛ0 (g - f) fun x => sub_nonneg.mpr (h x)
    rwa [map_sub, sub_nonneg] at this
  have h1 (f : C(K, ℝ)) (hf : T f = f) : δ * ‖f‖ ≤ Λ |f| := by
    rcases eq_or_ne f 0 with rfl | hf0
    · simp
    have hn : 0 < ‖f‖ := norm_pos_iff.mpr hf0
    let u : C(K, ℝ) := ‖f‖⁻¹ • f
    have hu : ‖u‖ = 1 := by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']
    have hTu : T u = u := by rw [map_smul, hf]
    have hu0 (x : K) : 0 ≤ |u| x := abs_nonneg (u x)
    obtain ⟨x, hx, hx'⟩ : ∃ x ∈ Q, δ < absVal (ev T x) |u| := by
      by_contra! h
      have h2 := hQ |u| hu0 (fun x => hu ▸ u.norm_coe_le_norm x) h
      have h3 : ‖u‖ ≤ 1 / 2 := (ContinuousMap.norm_le _ (by norm_num)).mpr fun x => by
        have := (abs_le_absVal (φ := ev T x) (h := u) (f := |u|) fun _ => le_rfl).trans (h2 x)
        rwa [ev_apply, hTu] at this
      rw [hu] at h3
      norm_num at h3
    have h2 : δ ≤ Λ |u| := by
      rw [hΛ]
      refine (hx'.le.trans_eq (absLin_eq hu0).symm).trans
        (Finset.single_le_sum (f := fun x => absLin (ev T x) |u|) (fun y _ => absLin_nonneg hu0) hx)
    have h3 : |f| = ‖f‖ • |u| := by
      ext y
      simp only [ContinuousMap.abs_apply, ContinuousMap.smul_apply, smul_eq_mul, u, abs_mul,
        abs_inv, abs_norm]
      rw [mul_inv_cancel_left₀ hn.ne']
    rw [h3, map_smul, smul_eq_mul, mul_comm]
    exact mul_le_mul_of_nonneg_left h2 hn.le
  have hL : 0 ≤ Λ 1 := hΛ0 1 fun _ => zero_le_one
  refine ⟨Λ, δ ^ 2 / (Λ 1 + 1), by positivity, hΛ0, fun f x => ?_⟩
  set g := T f with hg
  have hgx : |g x| ≤ ‖g‖ := g.norm_coe_le_norm x
  have h2 : δ ^ 2 / (Λ 1 + 1) * ‖g‖ ^ 2 ≤ Λ (g * g) := by
    rcases eq_or_ne g 0 with hg0 | hg0
    · simp [hg0]
    have hn : 0 < ‖g‖ := norm_pos_iff.mpr hg0
    let a := δ * ‖g‖ / (Λ 1 + 1)
    have ha : 0 < a := by positivity
    have h3 : Λ |g| ≤ (2 * a)⁻¹ * Λ (g * g) + a / 2 * Λ 1 := by
      rw [← smul_eq_mul, ← smul_eq_mul (a := a / 2), ← map_smul, ← map_smul, ← map_add]
      refine hΛm _ _ fun y => ?_
      change |g y| ≤ (2 * a)⁻¹ * (g y * g y) + a / 2 * 1
      rw [← abs_mul_abs_self (g y), inv_mul_eq_div, ← sub_le_iff_le_add,
        le_div_iff₀ (by positivity)]
      nlinarith [sq_nonneg (|g y| - a)]
    have h4 := (h1 g (hTT f)).trans h3
    have h5 : a * (Λ 1 + 1) = δ * ‖g‖ := div_mul_cancel₀ _ (by positivity)
    have h6 : a / 2 * Λ 1 ≤ δ * ‖g‖ / 2 := by nlinarith
    have h7 : δ * ‖g‖ / 2 ≤ (2 * a)⁻¹ * Λ (g * g) := by linarith
    rw [le_inv_mul_iff₀ (by positivity)] at h7
    refine le_trans (le_of_eq ?_) h7
    simp only [a]
    field_simp
  refine le_trans (mul_le_mul_of_nonneg_left ?_ (by positivity)) h2
  rw [← sq_abs]
  exact pow_le_pow_left₀ (abs_nonneg _) hgx 2

/-- A projection which is small on disjoint functions has a range of finite dimension. -/
theorem SmallOnDisjoint.finite (hT : SmallOnDisjoint T) (hTT : ∀ f, T (T f) = T f) :
    Module.Finite ℝ (LinearMap.range (T : C(K, ℝ) →ₗ[ℝ] C(K, ℝ))) := by
  obtain ⟨Λ, c, hc, hΛ0, hΛ⟩ := hT.exists_functional hTT
  set R := LinearMap.range (T : C(K, ℝ) →ₗ[ℝ] C(K, ℝ)) with hR
  have hΛ' (f : R) (x : K) : c * f.val x ^ 2 ≤ Λ (f.val * f.val) := by
    obtain ⟨_, g, rfl⟩ := f
    exact hΛ g x
  obtain ⟨N, hN⟩ := exists_nat_ge (Λ 1 / c)
  suffices h : Module.rank ℝ R ≤ N by
    rw [← Module.rank_lt_aleph0_iff]
    exact h.trans_lt (Cardinal.natCast_lt_aleph0)
  refine rank_le fun s hs => ?_
  let V : Submodule ℝ R := Submodule.span ℝ (s : Set R)
  have hV : Module.finrank ℝ V = s.card := finrank_span_finset_eq_card hs
  let B : LinearMap.BilinForm ℝ V := LinearMap.mk₂ ℝ
    (fun u v => Λ (u.val.val * v.val.val)) (fun u u' v => by simp [add_mul])
    (fun a u v => by simp) (fun u v v' => by simp [mul_add]) (fun a u v => by simp)
  have hB (u v : V) : B u v = Λ (u.val.val * v.val.val) := rfl
  have hBs : B.IsSymm := ⟨fun u v => by simp only [hB, mul_comm, RingHom.id_apply]⟩
  have : Invertible (2 : ℝ) := invertibleOfNonzero two_ne_zero
  obtain ⟨v, hv⟩ := LinearMap.BilinForm.exists_orthogonal_basis hBs
  have hv' (i j : Fin (Module.finrank ℝ V)) (hij : i ≠ j) : B (v i) (v j) = 0 := hv hij
  have hpos (i : Fin (Module.finrank ℝ V)) : 0 < B (v i) (v i) := by
    have h1 : (v i).val.val ≠ 0 := fun h => v.ne_zero i (Subtype.ext (Subtype.ext h))
    obtain ⟨x, hx⟩ : ∃ x, (v i).val.val x ≠ 0 := by
      by_contra! h
      exact h1 (ContinuousMap.ext h)
    exact (mul_pos hc (pow_pos (abs_pos.mpr hx) 2 |>.trans_eq (sq_abs _))).trans_le
      (hΛ' (v i).val x)
  rw [← hV]
  have key (x : K) : c * ∑ i, (v i).val.val x ^ 2 / B (v i) (v i) ≤ 1 := by
    set S := ∑ i, (v i).val.val x ^ 2 / B (v i) (v i) with hS
    have hS0 : 0 ≤ S := Finset.sum_nonneg fun i _ => div_nonneg (sq_nonneg _) (hpos i).le
    let a : Fin (Module.finrank ℝ V) → ℝ := fun i => (v i).val.val x / B (v i) (v i)
    let f : V := ∑ i, a i • v i
    have h1 : f.val.val x = S := by
      simp only [f, a, hS, Submodule.coe_sum, ContinuousMap.sum_apply, Submodule.coe_smul,
        ContinuousMap.smul_apply, smul_eq_mul]
      exact Finset.sum_congr rfl fun i _ => by ring
    have h2 : B f f = S := by
      simp only [f, map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul]
      rw [hS]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.sum_eq_single i]
      · simp only [a]
        field_simp [(hpos i).ne']
      · intro j _ hj
        rw [hv' _ _ hj]
        ring
      · simp
    have h3 := hΛ' f.val x
    rw [h1, ← hB, h2] at h3
    rcases hS0.eq_or_lt with h4 | h4
    · rw [← h4]
      norm_num
    · nlinarith
  have h1 : c * (Module.finrank ℝ V : ℝ) ≤ Λ 1 := by
    have h2 : c * (Module.finrank ℝ V : ℝ) =
        Λ (c • ∑ i, (B (v i) (v i))⁻¹ • ((v i).val.val * (v i).val.val)) := by
      rw [map_smul, map_sum, smul_eq_mul]
      congr 1
      rw [Finset.sum_congr rfl fun i _ => ?_, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
        nsmul_eq_mul, mul_one]
      rw [map_smul, smul_eq_mul, ← hB, inv_mul_cancel₀ (hpos i).ne']
    rw [h2]
    have h3 := hΛ0 (1 - c • ∑ i, (B (v i) (v i))⁻¹ • ((v i).val.val * (v i).val.val)) fun x => by
      have := key x
      simp only [ContinuousMap.sub_apply, ContinuousMap.one_apply, ContinuousMap.smul_apply,
        ContinuousMap.sum_apply, ContinuousMap.mul_apply, smul_eq_mul, sub_nonneg]
      refine le_trans (le_of_eq ?_) this
      congr 1
      exact Finset.sum_congr rfl fun i _ => by ring
    rwa [map_sub, sub_nonneg] at h3
  have h2 : (Module.finrank ℝ V : ℝ) ≤ N := ((le_div_iff₀' hc).mpr h1).trans hN
  exact_mod_cast h2

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
