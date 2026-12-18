/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.InnerProductSpace.Completion
public import Mathlib.Analysis.Matrix.Order
public import Mathlib.Analysis.Normed.Module.DoubleDual
public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ReflexiveRepresentability/GNS.lean
section _Consolidated_001

/-!
# The GNS representation of a positive definite function on an abelian group

Let `φ` be a real function on an abelian group `G` such that the kernel `(x, y) ↦ φ (x - y)` is
positive semidefinite. On the finitely supported functions `G →₀ ℝ` the formula
`⟪f, g⟫ = ∑ₓ ∑ᵧ f x * φ (x - y) * g y` is a positive semidefinite inner product; the completion
`GNSSpace φ` is a real Hilbert space. Translation of finitely supported functions preserves the
inner product, and extends to a representation `gnsRep` of `G` by linear isometries of the
completion, with `⟪gnsRep y (gnsVec x), gnsVec x'⟫ = φ (x + y - x')` for the images `gnsVec x` of
the point masses. If `G` is a topological group and `φ` is continuous, the orbit maps are
continuous.

## Main definitions and results

* `PosDefFun`: functions with positive semidefinite translation kernel.
* `GNSSpace`, `gnsVec`, `gnsRep`: the Hilbert space, the point masses and the representation.
* `norm_gnsRep_apply`, `gnsRep_add_apply`, `gnsRep_zero_apply`: an isometric representation.
* `continuous_gnsRep_apply`: continuity of the orbit maps.
* `inclusionInDoubleDual_surjective_of_completeSpace`: real Hilbert spaces are reflexive.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function

namespace TopologyByExample.ReflexiveRepresentability

/-- A real function on an abelian group whose translation kernel `(x, y) ↦ φ (x - y)` is positive
semidefinite. -/
structure PosDefFun (G : Type*) [AddCommGroup G] where
  /-- The function. -/
  toFun : G → ℝ
  posSemidef : (Matrix.of fun x y : G => toFun (x - y)).PosSemidef

namespace PosDefFun

variable {G : Type*} [AddCommGroup G]

instance : CoeFun (PosDefFun G) fun _ => G → ℝ := ⟨PosDefFun.toFun⟩

theorem apply_sub_comm (φ : PosDefFun G) (x y : G) : φ (y - x) = φ (x - y) := by
  have := congrFun (congrFun φ.posSemidef.1 x) y
  simpa only [Matrix.conjTranspose_apply, Matrix.of_apply, star_trivial] using this

/-- The semidefinite inner product `∑ₓ ∑ᵧ f x * φ (x - y) * g y` on `G →₀ ℝ`. -/
noncomputable def inner' (φ : PosDefFun G) (f g : G →₀ ℝ) : ℝ :=
  f.sum fun x a => g.sum fun y b => a * φ (x - y) * b

theorem inner'_comm (φ : PosDefFun G) (f g : G →₀ ℝ) : φ.inner' g f = φ.inner' f g := by
  unfold inner'
  rw [Finsupp.sum_comm]
  refine Finsupp.sum_congr fun x _ => Finsupp.sum_congr fun y _ => ?_
  rw [φ.apply_sub_comm]
  ring

theorem inner'_add_left (φ : PosDefFun G) (f f' g : G →₀ ℝ) :
    φ.inner' (f + f') g = φ.inner' f g + φ.inner' f' g := by
  unfold inner'
  rw [Finsupp.sum_add_index']
  · intro x; simp only [zero_mul, Finsupp.sum_fun_zero]
  · intro x a b
    rw [← Finsupp.sum_add]
    exact Finsupp.sum_congr fun y _ => by ring

theorem inner'_smul_left (φ : PosDefFun G) (r : ℝ) (f g : G →₀ ℝ) :
    φ.inner' (r • f) g = r * φ.inner' f g := by
  unfold inner'
  rw [Finsupp.sum_smul_index' (fun x => by simp), Finsupp.mul_sum]
  refine Finsupp.sum_congr fun x _ => ?_
  rw [Finsupp.mul_sum]
  exact Finsupp.sum_congr fun y _ => by simp only [smul_eq_mul]; ring

theorem inner'_self_nonneg (φ : PosDefFun G) (f : G →₀ ℝ) : 0 ≤ φ.inner' f f := by
  simpa [inner'] using φ.posSemidef.2 f

theorem inner'_mapDomain (φ : PosDefFun G) (y : G) (f g : G →₀ ℝ) :
    φ.inner' (f.mapDomain (· + y)) (g.mapDomain (· + y)) = φ.inner' f g := by
  unfold inner'
  rw [Finsupp.sum_mapDomain_index (fun x => by simp) (fun x a b => by
    rw [← Finsupp.sum_add]; exact Finsupp.sum_congr fun z _ => by ring)]
  refine Finsupp.sum_congr fun x _ => ?_
  rw [Finsupp.sum_mapDomain_index (fun z => by simp) (fun z a b => by ring)]
  refine Finsupp.sum_congr fun z _ => ?_
  rw [add_sub_add_right_eq_sub]

theorem inner'_single (φ : PosDefFun G) (x y : G) :
    φ.inner' (Finsupp.single x 1) (Finsupp.single y 1) = φ (x - y) := by
  simp only [inner', mul_zero, Finsupp.sum_single_index, mul_one, zero_mul, one_mul]

end PosDefFun

variable {G : Type*} [AddCommGroup G]

/-- The finitely supported functions on `G`, with the semidefinite inner product given by `φ`. -/
def GNSPre (_φ : PosDefFun G) : Type _ := G →₀ ℝ

namespace GNSPre

variable (φ : PosDefFun G)

noncomputable instance : AddCommGroup (GNSPre φ) := inferInstanceAs (AddCommGroup (G →₀ ℝ))

noncomputable instance : Module ℝ (GNSPre φ) := inferInstanceAs (Module ℝ (G →₀ ℝ))

/-- The identification of `GNSPre φ` with `G →₀ ℝ`. -/
noncomputable def equiv : (G →₀ ℝ) ≃ₗ[ℝ] GNSPre φ := LinearEquiv.refl ℝ (G →₀ ℝ)

/-- The pre-inner product space structure of `GNSPre φ`. -/
@[instance_reducible]
noncomputable def core : PreInnerProductSpace.Core ℝ (GNSPre φ) where
  inner f g := φ.inner' ((equiv φ).symm f) ((equiv φ).symm g)
  conj_inner_symm f g := by simp only [φ.inner'_comm, conj_trivial]
  re_inner_nonneg f := by simpa only [RCLike.re_to_real] using φ.inner'_self_nonneg _
  add_left f f' g := by simpa only [map_add] using φ.inner'_add_left _ _ _
  smul_left f g r := by simpa only [map_smul, conj_trivial] using φ.inner'_smul_left r _ _

noncomputable instance : SeminormedAddCommGroup (GNSPre φ) :=
  @InnerProductSpace.Core.toSeminormedAddCommGroup ℝ (GNSPre φ) _ _ _ (core φ)

noncomputable instance : InnerProductSpace ℝ (GNSPre φ) := InnerProductSpace.ofCore (core φ)

theorem inner_def (f g : GNSPre φ) :
    inner ℝ f g = φ.inner' ((equiv φ).symm f) ((equiv φ).symm g) := rfl

/-- Translation by `y` on `GNSPre φ`. -/
noncomputable def shift (y : G) : GNSPre φ →ₗ[ℝ] GNSPre φ :=
  (equiv φ).toLinearMap ∘ₗ Finsupp.lmapDomain ℝ ℝ (· + y) ∘ₗ (equiv φ).symm.toLinearMap

theorem inner_shift (y : G) (f g : GNSPre φ) :
    inner ℝ (shift φ y f) (shift φ y g) = inner ℝ f g := by
  simp only [inner_def, shift, LinearMap.coe_comp, comp_apply, LinearEquiv.coe_toLinearMap,
    LinearEquiv.symm_apply_apply, Finsupp.lmapDomain_apply]
  exact φ.inner'_mapDomain y _ _

theorem norm_shift (y : G) (f : GNSPre φ) : ‖shift φ y f‖ = ‖f‖ := by
  rw [norm_eq_sqrt_re_inner (𝕜 := ℝ), norm_eq_sqrt_re_inner (𝕜 := ℝ), inner_shift]

/-- Translation by `y`, as a continuous linear map. -/
noncomputable def shiftL (y : G) : GNSPre φ →L[ℝ] GNSPre φ :=
  (shift φ y).mkContinuous 1 fun f => by simp only [norm_shift, one_mul, Std.le_refl]

theorem shift_add (x y : G) (f : GNSPre φ) : shift φ (x + y) f = shift φ x (shift φ y f) := by
  simp only [shift, LinearMap.coe_comp, comp_apply, LinearEquiv.coe_toLinearMap,
    LinearEquiv.symm_apply_apply, Finsupp.lmapDomain_apply]
  rw [← Finsupp.mapDomain_comp]
  congr 2
  ext z
  simp only [add_comm x y, comp_apply, add_assoc]

theorem shift_zero (f : GNSPre φ) : shift φ 0 f = f := by
  simp only [shift, add_zero, LinearMap.coe_comp, LinearEquiv.coe_toLinearMap, comp_apply,
      Finsupp.lmapDomain_apply, Finsupp.mapDomain_fun_id, LinearEquiv.apply_symm_apply]

/-- The point mass at `x`. -/
noncomputable def single (x : G) : GNSPre φ := equiv φ (Finsupp.single x 1)

theorem shift_single (x y : G) : shift φ y (single φ x) = single φ (x + y) := by
  simp only [shift, single, LinearMap.coe_comp, LinearEquiv.coe_toLinearMap, comp_apply,
      LinearEquiv.symm_apply_apply, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]

theorem inner_single (x y : G) : inner ℝ (single φ x) (single φ y) = φ (x - y) := by
  simp only [single, inner_def, LinearEquiv.symm_apply_apply, φ.inner'_single]

end GNSPre

open UniformSpace

/-- The Hilbert space of the GNS construction: the completion of `GNSPre φ`. -/
abbrev GNSSpace (φ : PosDefFun G) : Type _ := Completion (GNSPre φ)

variable (φ : PosDefFun G)

/-- The image of the point mass at `x` in `GNSSpace φ`. -/
noncomputable def gnsVec (x : G) : GNSSpace φ := (GNSPre.single φ x : GNSPre φ)

/-- The translation representation of `G` on `GNSSpace φ`. -/
noncomputable def gnsRep (y : G) : GNSSpace φ →L[ℝ] GNSSpace φ := (GNSPre.shiftL φ y).completion

theorem gnsRep_coe (y : G) (f : GNSPre φ) :
    gnsRep φ y (f : GNSSpace φ) = ((GNSPre.shift φ y f : GNSPre φ) : GNSSpace φ) := by
  rw [gnsRep, ContinuousLinearMap.completion_apply_coe]
  rfl

theorem norm_gnsRep_apply (y : G) (v : GNSSpace φ) : ‖gnsRep φ y v‖ = ‖v‖ := by
  induction v using Completion.induction_on with
  | hp => exact isClosed_eq (gnsRep φ y).continuous.norm continuous_norm
  | ih f => rw [gnsRep_coe, Completion.norm_coe, Completion.norm_coe, GNSPre.norm_shift]

theorem gnsRep_add_apply (x y : G) (v : GNSSpace φ) :
    gnsRep φ (x + y) v = gnsRep φ x (gnsRep φ y v) := by
  induction v using Completion.induction_on with
  | hp =>
    exact isClosed_eq (gnsRep φ _).continuous
      ((gnsRep φ x).continuous.comp (gnsRep φ y).continuous)
  | ih f => rw [gnsRep_coe, gnsRep_coe, gnsRep_coe, GNSPre.shift_add]

theorem gnsRep_zero_apply (v : GNSSpace φ) : gnsRep φ 0 v = v := by
  induction v using Completion.induction_on with
  | hp => exact isClosed_eq (gnsRep φ _).continuous continuous_id
  | ih f => rw [gnsRep_coe, GNSPre.shift_zero]

theorem gnsRep_gnsVec (x y : G) : gnsRep φ y (gnsVec φ x) = gnsVec φ (x + y) := by
  rw [gnsVec, gnsRep_coe, GNSPre.shift_single, gnsVec]

theorem inner_gnsVec (x y : G) : inner ℝ (gnsVec φ x) (gnsVec φ y) = φ (x - y) := by
  rw [gnsVec, gnsVec, Completion.inner_coe, GNSPre.inner_single]

theorem norm_gnsVec_sub_sq (x y : G) :
    ‖gnsVec φ x - gnsVec φ y‖ ^ 2 = 2 * (φ 0 - φ (x - y)) := by
  rw [@norm_sub_sq_real, ← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq,
    inner_gnsVec, inner_gnsVec, inner_gnsVec, sub_self, sub_self]
  ring

theorem norm_gnsVec_sub (x y : G) :
    ‖gnsVec φ x - gnsVec φ y‖ = √(2 * (φ 0 - φ (x - y))) := by
  rw [← norm_gnsVec_sub_sq, Real.sqrt_sq (norm_nonneg _)]

section Continuity

variable [TopologicalSpace G] [IsTopologicalAddGroup G]

theorem continuous_gnsVec_add (hφ : Continuous φ.toFun) (x : G) :
    Continuous fun y => gnsVec φ (x + y) := by
  rw [continuous_iff_continuousAt]
  intro y₀
  rw [ContinuousAt, tendsto_iff_norm_sub_tendsto_zero]
  simp_rw [norm_gnsVec_sub, add_sub_add_left_eq_sub]
  have hc : Continuous fun y => √(2 * (φ.toFun 0 - φ.toFun (y - y₀))) :=
    (continuous_const.mul (continuous_const.sub (hφ.comp (continuous_sub_right y₀)))).sqrt
  simpa only [Nat.ofNat_nonneg, Real.sqrt_mul, sub_self, mul_zero,
      Real.sqrt_zero] using hc.tendsto y₀

/-- The orbit maps of the GNS representation of a continuous positive definite function are
continuous. -/
theorem continuous_gnsRep_apply (hφ : Continuous φ.toFun) (v : GNSSpace φ) :
    Continuous fun y => gnsRep φ y v := by
  induction v using Completion.induction_on with
  | hp =>
    refine isClosed_of_closure_subset fun v hv => ?_
    refine continuous_of_uniform_approx_of_continuous fun u hu => ?_
    obtain ⟨ε, hε, hεu⟩ := Metric.mem_uniformity_dist.1 hu
    obtain ⟨w, hw, hvw⟩ := Metric.mem_closure_iff.1 hv ε hε
    refine ⟨fun y => gnsRep φ y w, hw, fun y => hεu ?_⟩
    rw [dist_eq_norm, ← map_sub, norm_gnsRep_apply, ← dist_eq_norm]
    exact hvw
  | ih f =>
    simp_rw [gnsRep_coe]
    obtain ⟨g, rfl⟩ := (GNSPre.equiv φ).surjective f
    induction g using Finsupp.induction_linear with
    | zero => simpa only [map_zero, Completion.coe_zero] using continuous_const
    | add g g' hg hg' =>
      simp_rw [map_add, Completion.coe_add]
      exact hg.add hg'
    | single x a =>
      have : ∀ y, ((GNSPre.shift φ y (GNSPre.equiv φ (Finsupp.single x a)) : GNSPre φ) :
          GNSSpace φ) = a • gnsVec φ (x + y) := fun y => by
        rw [show Finsupp.single x a = a • Finsupp.single x 1 by simp, map_smul, map_smul,
          Completion.coe_smul]
        change a • ((GNSPre.shift φ y (GNSPre.single φ x) : GNSPre φ) : GNSSpace φ) = _
        rw [GNSPre.shift_single]
        rfl
      simp_rw [this]
      exact (continuous_gnsVec_add φ hφ x).const_smul a

end Continuity

/-- A real Hilbert space is reflexive. -/
theorem inclusionInDoubleDual_surjective_of_completeSpace {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] :
    Surjective (NormedSpace.inclusionInDoubleDual ℝ E) := by
  intro Φ
  set T := InnerProductSpace.toDual ℝ E
  let ψ : StrongDual ℝ E := LinearMap.mkContinuous
    { toFun := fun w => Φ (T w)
      map_add' := fun w w' => by simp only [map_add]
      map_smul' := fun c w => by simp } ‖Φ‖ fun w => by
        simpa only [LinearMap.coe_mk, AddHom.coe_mk, Real.norm_eq_abs,
            norm_map] using Φ.le_opNorm (T w)
  refine ⟨T.symm ψ, ?_⟩
  ext φ
  rw [NormedSpace.dual_def]
  obtain ⟨w, rfl⟩ := T.surjective φ
  rw [InnerProductSpace.toDual_apply_apply, real_inner_comm, InnerProductSpace.toDual_symm_apply]
  rfl

end TopologyByExample.ReflexiveRepresentability

end
end _Consolidated_001

-- Source: ReflexiveRepresentability/PositiveDefinite.lean
section _Consolidated_002

/-!
# The kernel `exp (-‖x - y‖₁)` is positive semidefinite

We show that the kernel `(a, b) ↦ exp (-|a - b|)` on `ℝ` is positive semidefinite, and deduce
with the Schur product theorem that `(x, y) ↦ exp (-∑ₜ |x t - y t|)` is positive semidefinite on
finitely supported real functions `S →₀ ℝ`. This is a case of Schoenberg's theorem on negative
definite kernels.

For the one-dimensional kernel we use the representation
`exp (-|a - b|) = 2 ∫ gₐ gᵦ`, where `gₐ t = exp (t - a)` for `t ≤ a` and `0` otherwise, so that
every quadratic form of the kernel is twice the integral of a square.

## Main results

* `posSemidef_exp_neg_abs_sub`: the kernel `exp (-|a - b|)` on `ℝ`.
* `posSemidef_exp_neg_sum_abs_sub`: the kernel `exp (-∑ₜ |x t - y t|)` on `S →₀ ℝ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open MeasureTheory Set Real

namespace TopologyByExample.ReflexiveRepresentability

/-- The function `t ↦ exp (t - a)` on `(-∞, a]`, extended by zero. -/
noncomputable def expIic (a : ℝ) : ℝ → ℝ := (Iic a).indicator fun t => exp (t - a)

theorem expIic_mul_expIic (a b t : ℝ) :
    expIic a t * expIic b t =
      (Iic (min a b)).indicator (fun t => exp (-a - b) * exp (2 * t)) t := by
  simp only [expIic, indicator]
  by_cases ha : t ≤ a <;> by_cases hb : t ≤ b <;>
    simp [ha, hb, ← exp_add, mem_Iic, le_min_iff]
  ring_nf

theorem integrable_expIic_mul_expIic (a b : ℝ) :
    Integrable fun t => expIic a t * expIic b t := by
  simp_rw [expIic_mul_expIic]
  exact IntegrableOn.integrable_indicator
    ((integrableOn_exp_mul_Iic two_pos (min a b)).const_mul _) measurableSet_Iic

theorem integral_expIic_mul_expIic (a b : ℝ) :
    ∫ t, expIic a t * expIic b t = exp (-|a - b|) / 2 := by
  simp_rw [expIic_mul_expIic]
  rw [integral_indicator measurableSet_Iic, integral_const_mul, integral_exp_mul_Iic two_pos,
    mul_div_assoc', ← exp_add]
  congr 2
  rcases le_total a b with h | h
  · rw [min_eq_left h, abs_of_nonpos (by linarith)]; ring
  · rw [min_eq_right h, abs_of_nonneg (by linarith)]; ring

/-- The kernel `exp (-|a - b|)` on `ℝ` is positive semidefinite. -/
theorem posSemidef_exp_neg_abs_sub :
    (Matrix.of fun a b : ℝ => exp (-|a - b|)).PosSemidef := by
  refine ⟨?_, fun x => ?_⟩
  · ext a b
    simp only [Matrix.conjTranspose_apply, Matrix.of_apply, abs_sub_comm, star_trivial]
  · have key : ∀ a b : ℝ, exp (-|a - b|) = 2 * ∫ t, expIic a t * expIic b t := fun a b => by
      rw [integral_expIic_mul_expIic]; ring
    have hint : ∀ (a b : ℝ) (c d : ℝ),
        Integrable fun t => c * expIic a t * (d * expIic b t) := fun a b c d => by
      have := (integrable_expIic_mul_expIic a b).const_mul (c * d)
      refine this.congr (Filter.Eventually.of_forall fun t => ?_)
      ring
    have : (x.sum fun a xa => x.sum fun b xb => star xa * (Matrix.of fun a b : ℝ =>
        exp (-|a - b|)) a b * xb) =
        2 * ∫ t, (x.sum fun a xa => xa * expIic a t) ^ 2 := by
      simp only [Matrix.of_apply, star_trivial, key, Finsupp.sum, sq, Finset.sum_mul_sum]
      rw [integral_finsetSum _ fun a _ => integrable_finsetSum _ fun b _ => hint a b _ _]
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [integral_finsetSum _ fun b _ => hint a b _ _, Finset.mul_sum]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [show (fun t => x a * expIic a t * (x b * expIic b t)) =
        fun t => (x a * x b) * (expIic a t * expIic b t) by ext t; ring, integral_const_mul]
      ring
    rw [this]
    exact mul_nonneg zero_le_two (integral_nonneg fun t => sq_nonneg _)

/-- The kernel `exp (-∑ₜ |x t - y t|)` on finitely supported functions `S →₀ ℝ` is positive
semidefinite. -/
theorem posSemidef_exp_neg_sum_abs_sub (S : Type*) :
    (Matrix.of fun x y : S →₀ ℝ => exp (-((x - y).sum fun _ a => |a|))).PosSemidef := by
  classical
  -- products of the one-dimensional kernels over finite sets of coordinates
  have hprod : ∀ F : Finset S, (Matrix.of fun x y : S →₀ ℝ =>
      ∏ t ∈ F, exp (-|x t - y t|)).PosSemidef := by
    intro F
    induction F using Finset.induction_on with
    | empty =>
      have h1 := (Matrix.PosSemidef.one (n := Unit) (R := ℝ)).submatrix
        (fun _ : S →₀ ℝ => ())
      convert h1 using 1
      ext x y
      simp only [Finset.prod_empty, Matrix.of_apply, Matrix.submatrix_apply, Matrix.one_apply_eq]
    | insert t F htF ih =>
      have ht := posSemidef_exp_neg_abs_sub.submatrix fun x : S →₀ ℝ => x t
      convert ht.hadamard ih using 1
      ext x y
      simp only [Finset.prod_insert htF, Matrix.of_apply, Matrix.hadamard_apply,
          Matrix.submatrix_apply]
  rw [Matrix.posSemidef_iff_submatrix_finset]
  intro s
  convert (hprod (s.biUnion fun x => x.support)).submatrix ((↑) : s → S →₀ ℝ) using 1
  ext x y
  simp only [Matrix.submatrix_apply, Matrix.of_apply]
  rw [← exp_sum, Finset.sum_neg_distrib]
  congr 2
  rw [Finsupp.sum_of_support_subset _ (s := s.biUnion fun x => x.support)]
  · simp only [Finsupp.coe_sub, Pi.sub_apply]
  · intro t ht
    rw [Finsupp.mem_support_iff, Finsupp.sub_apply] at ht
    rw [Finset.mem_biUnion]
    by_cases hx : (x : S →₀ ℝ) t = 0
    · exact ⟨y, y.property, by rw [Finsupp.mem_support_iff]; intro hy; exact ht (by simp [hx, hy])⟩
    · exact ⟨x, x.property, Finsupp.mem_support_iff.2 hx⟩
  · simp only [Finset.mem_biUnion, Finsupp.mem_support_iff, ne_eq, abs_zero, implies_true]

end TopologyByExample.ReflexiveRepresentability

end
end _Consolidated_002

-- Source: ReflexiveRepresentability/WeakLimits.lean
section _Consolidated_003

/-!
# Weak limits along ultrafilters in reflexive Banach spaces

Let `V` be a real normed space for which the canonical map `V → V**` is surjective (a reflexive
space). Along an ultrafilter, every bounded family in `V` has a weak limit in `V`, and every
bounded family of operators has a limit in the weak operator topology. We record these facts in
a concrete form, through the scalar limits `φ (u i) → φ w`, and two consequences used in the
study of isometric representations on reflexive spaces:

* weak operator limits, along one ultrafilter, of two mutually commuting families of operators
  commute with each other;
* given a word of operator sequences converging in the weak operator topology along a filter
  finer than the cofinite filter, increasing index lists can be chosen so that finitely many
  matrix coefficients of the product of the word are as close as required to those of the
  product of the limits.

## Main results

* `exists_forall_tendsto_dual`: weak limits of bounded families along ultrafilters.
* `exists_forall_tendsto_dual_apply`: weak operator limits of bounded operator families.
* `commute_of_forall_tendsto_dual_apply`: limits of commuting families commute.
* `exists_list_forall_abs_sub_lt`: the choice of increasing index lists.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function NormedSpace

namespace TopologyByExample.ReflexiveRepresentability

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- In a reflexive space, a bounded family has a weak limit along any ultrafilter: there is a
vector `w`, with the same norm bound, such that `φ (u i) → φ w` for every continuous linear
functional `φ`. -/
theorem exists_forall_tendsto_dual (hV : Surjective (inclusionInDoubleDual ℝ V))
    {ι : Type*} (𝒰 : Ultrafilter ι) (u : ι → V) {C : ℝ} (hu : ∀ i, ‖u i‖ ≤ C) :
    ∃ w : V, ‖w‖ ≤ C ∧ ∀ φ : StrongDual ℝ V, Tendsto (fun i => φ (u i)) 𝒰 (𝓝 (φ w)) := by
  have hC : 0 ≤ C := by
    obtain ⟨i⟩ : Nonempty ι := ⟨(𝒰.nonempty_of_mem univ_mem).some⟩
    exact (norm_nonneg _).trans (hu i)
  have hlim : ∀ φ : StrongDual ℝ V, ∃ L : ℝ,
      Tendsto (fun i => φ (u i)) 𝒰 (𝓝 L) ∧ ‖L‖ ≤ C * ‖φ‖ := by
    intro φ
    have hK : IsCompact (Metric.closedBall (0 : ℝ) (C * ‖φ‖)) := isCompact_closedBall _ _
    have hmem : ↑(𝒰.map fun i => φ (u i)) ≤ 𝓟 (Metric.closedBall (0 : ℝ) (C * ‖φ‖)) := by
      rw [le_principal_iff, Ultrafilter.coe_map, Filter.mem_map]
      refine Filter.univ_mem' fun i => ?_
      rw [Set.mem_preimage, mem_closedBall_zero_iff]
      calc ‖φ (u i)‖ ≤ ‖φ‖ * ‖u i‖ := φ.le_opNorm _
        _ ≤ ‖φ‖ * C := by gcongr; exact hu i
        _ = C * ‖φ‖ := mul_comm _ _
    obtain ⟨L, hL, hle⟩ := hK.ultrafilter_le_nhds _ hmem
    exact ⟨L, hle, mem_closedBall_zero_iff.1 hL⟩
  choose L hL hLb using hlim
  have hadd : ∀ φ ψ : StrongDual ℝ V, L (φ + ψ) = L φ + L ψ := fun φ ψ =>
    tendsto_nhds_unique (hL (φ + ψ)) (by simpa using (hL φ).add (hL ψ))
  have hsmul : ∀ (c : ℝ) (φ : StrongDual ℝ V), L (c • φ) = c * L φ := fun c φ =>
    tendsto_nhds_unique (hL (c • φ)) (by simpa using (hL φ).const_mul c)
  let Φ : StrongDual ℝ V →ₗ[ℝ] ℝ :=
    { toFun := L
      map_add' := hadd
      map_smul' := hsmul }
  obtain ⟨w, hw⟩ := hV (Φ.mkContinuous C hLb)
  have hφw : ∀ φ : StrongDual ℝ V, φ w = L φ := fun φ => by
    have := congrArg (fun F : StrongDual ℝ (StrongDual ℝ V) => F φ) hw
    simpa only [dual_def, LinearMap.mkContinuous_apply, LinearMap.coe_mk, AddHom.coe_mk,
        Φ] using this
  refine ⟨w, norm_le_dual_bound ℝ w hC fun φ => ?_, fun φ => by simpa [hφw] using hL φ⟩
  rw [hφw]
  exact hLb φ

/-- In a reflexive space, a family of operators of norm at most one has a limit in the weak
operator topology along any ultrafilter. -/
theorem exists_forall_tendsto_dual_apply (hV : Surjective (inclusionInDoubleDual ℝ V))
    {ι : Type*} (𝒰 : Ultrafilter ι) (T : ι → V →L[ℝ] V) (hT : ∀ i, ‖T i‖ ≤ 1) :
    ∃ E : V →L[ℝ] V, ∀ (φ : StrongDual ℝ V) (x : V),
      Tendsto (fun i => φ (T i x)) 𝒰 (𝓝 (φ (E x))) := by
  have h : ∀ x : V, ∃ w : V, ‖w‖ ≤ 1 * ‖x‖ ∧
      ∀ φ : StrongDual ℝ V, Tendsto (fun i => φ (T i x)) 𝒰 (𝓝 (φ w)) := fun x =>
    exists_forall_tendsto_dual hV 𝒰 (fun i => T i x) fun i =>
      ((T i).le_opNorm x).trans (by gcongr; exact hT i)
  choose E hEn hE using h
  have hadd : ∀ x y : V, E (x + y) = E x + E y := fun x y =>
    (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).2 fun φ =>
      tendsto_nhds_unique (hE (x + y) φ) (by simpa using (hE x φ).add (hE y φ))
  have hsmul : ∀ (c : ℝ) (x : V), E (c • x) = c • E x := fun c x =>
    (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).2 fun φ =>
      tendsto_nhds_unique (hE (c • x) φ) (by simpa using (hE x φ).const_mul c)
  let Elin : V →ₗ[ℝ] V :=
    { toFun := E
      map_add' := hadd
      map_smul' := hsmul }
  exact ⟨Elin.mkContinuous 1 hEn, fun φ x => hE x φ⟩

/-- Limits in the weak operator topology, along the same filter, of two families of operators
that commute with each other, commute. -/
theorem commute_of_forall_tendsto_dual_apply {ι : Type*} {F : Filter ι} [F.NeBot]
    {T S : ι → V →L[ℝ] V} {P Q : V →L[ℝ] V}
    (hP : ∀ (φ : StrongDual ℝ V) (x : V), Tendsto (fun i => φ (T i x)) F (𝓝 (φ (P x))))
    (hQ : ∀ (φ : StrongDual ℝ V) (x : V), Tendsto (fun i => φ (S i x)) F (𝓝 (φ (Q x))))
    (hTS : ∀ i j, T i * S j = S j * T i) : P * Q = Q * P := by
  ext x
  refine (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).2 fun φ => ?_
  have hSP : ∀ j, φ (S j (P x)) = φ (P (S j x)) := fun j => by
    refine tendsto_nhds_unique (hP (φ.comp (S j)) x) ?_
    have := hP φ (S j x)
    refine this.congr fun i => ?_
    have h := congrArg (fun A : V →L[ℝ] V => φ (A x)) (hTS i j)
    simpa only [ContinuousLinearMap.comp_apply, mul_apply_eq_comp] using h
  have h1 := hQ φ (P x)
  simp_rw [hSP] at h1
  change φ (P (Q x)) = φ (Q (P x))
  exact tendsto_nhds_unique (hQ (φ.comp P) x) h1

/-- The product `s₁ n₁ * s₂ n₂ * ⋯` of a word `[s₁, s₂, …]` of sequences in a monoid, evaluated at
an index list `[n₁, n₂, …]`. -/
def wordProd {M : Type*} [Monoid M] (w : List (ℕ → M)) (ns : List ℕ) : M :=
  (List.zipWith (fun s n => s n) w ns).prod

@[simp] theorem wordProd_nil {M : Type*} [Monoid M] (ns : List ℕ) :
    wordProd ([] : List (ℕ → M)) ns = 1 := by
  simp only [wordProd, List.zipWith_nil_left, List.prod_nil]

@[simp] theorem wordProd_cons_cons {M : Type*} [Monoid M] (s : ℕ → M) (w : List (ℕ → M))
    (n : ℕ) (ns : List ℕ) : wordProd (s :: w) (n :: ns) = s n * wordProd w ns := by
  simp only [wordProd, List.zipWith_cons_cons, List.prod_cons]

theorem map_wordProd {M M' : Type*} [Monoid M] [Monoid M'] (f : M →* M') (w : List (ℕ → M))
    (ns : List ℕ) : f (wordProd w ns) = wordProd (w.map (f ∘ ·)) ns := by
  induction w generalizing ns with
  | nil => simp only [wordProd_nil, map_one, List.map_nil]
  | cons s w ih =>
    cases ns with
    | nil => simp only [wordProd, List.zipWith_nil_right, List.prod_nil, map_one, List.map_cons]
    | cons n ns => simp only [wordProd_cons_cons, map_mul, ih, List.map_cons, comp_apply]

/-- Choice of increasing index lists: given a word of operator sequences, each converging in the
weak operator topology along a filter finer than the cofinite filter, there are increasing index
lists, beyond any given bound, for which finitely many matrix coefficients of the product of the
word (preceded by a fixed operator `C`) are within prescribed tolerances of those of the product
of the limits. -/
theorem exists_list_forall_abs_sub_lt {F : Filter ℕ} [F.NeBot] (hF : ∀ N, ∀ᶠ n in F, N < n)
    (w : List ((ℕ → V →L[ℝ] V) × (V →L[ℝ] V)))
    (hw : ∀ p ∈ w, ∀ (φ : StrongDual ℝ V) (x : V),
      Tendsto (fun n => φ (p.1 n x)) F (𝓝 (φ (p.2 x))))
    {ι : Type*} [Finite ι] (φ : ι → StrongDual ℝ V) (u : ι → V) (η : ι → ℝ)
    (hη : ∀ i, 0 < η i) (C : V →L[ℝ] V) (N : ℕ) :
    ∃ ns : List ℕ, ns.length = w.length ∧ (∀ n ∈ ns, N < n) ∧ ns.Pairwise (· < ·) ∧
      ∀ i, |φ i (C (wordProd (w.map Prod.fst) ns (u i))) -
        φ i (C ((w.map Prod.snd).prod (u i)))| < η i := by
  induction w generalizing C N η with
  | nil => exact ⟨[], rfl, by simp, List.Pairwise.nil, fun i => by simpa [wordProd] using hη i⟩
  | cons p w ih =>
    set R := (w.map Prod.snd).prod with hR
    have hev : ∀ᶠ n in F, N < n ∧ ∀ i, |φ i (C (p.1 n (R (u i)))) - φ i (C (p.2 (R (u i))))|
        < η i / 2 := by
      refine (hF N).and (eventually_all.2 fun i => ?_)
      have ht := hw p (by simp) ((φ i).comp C) (R (u i))
      have := (Metric.tendsto_nhds.1 ht) (η i / 2) (half_pos (hη i))
      simpa only [ContinuousLinearMap.comp_apply, Real.dist_eq] using this
    obtain ⟨n₀, hn₀N, hn₀⟩ := hev.exists
    obtain ⟨ns, hlen, hgt, hpw, hest⟩ := ih (fun q hq => hw q (by simp [hq])) (fun i => η i / 2)
      (fun i => half_pos (hη i)) (C * p.1 n₀) n₀
    refine ⟨n₀ :: ns, by simp [hlen], ?_, ?_, fun i => ?_⟩
    · intro n hn
      rcases List.mem_cons.1 hn with rfl | hn
      · exact hn₀N
      · exact hn₀N.trans (hgt n hn)
    · exact List.pairwise_cons.2 ⟨hgt, hpw⟩
    · have e1 : wordProd ((p :: w).map Prod.fst) (n₀ :: ns) =
          p.1 n₀ * wordProd (w.map Prod.fst) ns := by
        simp only [List.map_cons, wordProd_cons_cons]
      have e2 : ((p :: w).map Prod.snd).prod = p.2 * R := by simp only [List.map_cons,
          List.prod_cons, hR]
      rw [e1, e2]
      have h1 := hest i
      have h2 := hn₀ i
      simp only [mul_apply_eq_comp] at h1 h2 ⊢
      calc |φ i (C (p.1 n₀ (wordProd (w.map Prod.fst) ns (u i)))) - φ i (C (p.2 (R (u i))))|
          ≤ |φ i (C (p.1 n₀ (wordProd (w.map Prod.fst) ns (u i)))) - φ i (C (p.1 n₀ (R (u i))))| +
            |φ i (C (p.1 n₀ (R (u i)))) - φ i (C (p.2 (R (u i))))| := abs_sub_le _ _ _
        _ < η i / 2 + η i / 2 := add_lt_add h1 h2
        _ = η i := add_halves _

end TopologyByExample.ReflexiveRepresentability

end
end _Consolidated_003

-- Source: ReflexiveRepresentability/Fragmentability.lean
section _Consolidated_004

/-!
# Small weakly open pieces of countable bounded sets in reflexive spaces

In a reflexive Banach space, bounded sets are *fragmented* by the norm in the weak topology:
every nonempty bounded set has nonempty relatively weakly open subsets of arbitrarily small norm
diameter. We prove the case of a countable bounded set `B`, in the following concrete form: for
every `ε > 0` there are a point `b₀ ∈ B` and finitely many strict linear inequalities
`c < φ x`, all satisfied at `b₀`, such that every point of `B` satisfying them lies within `ε`
of `b₀`.

The proof is the classical binary tree argument. If the conclusion fails, each finite system of
strict inequalities satisfied at a point of `B` is also satisfied at a point of `B` farther than
`ε` away, and a functional of norm at most one separates the two points. Splitting along such a
functional, one builds a binary tree of points of `B` and of growing systems of inequalities. Weak
limits along the branches (which exist by reflexivity) are pairwise more than `2ε/3` apart, and
they all lie in the closed linear span of `B`, which is separable. A separable metric space has
no uncountable family of points that far apart, while there are uncountably many branches.

## Main result

* `exists_forall_norm_sub_le_of_countable`: the small weakly open piece.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function NormedSpace Set

namespace TopologyByExample.ReflexiveRepresentability

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- A node of the binary tree: a point of `B` and a finite system of strict linear inequalities
`c < φ x` satisfied at it. -/
private structure Node (B : Set V) where
  /-- The point of the node. -/
  pt : V
  mem : pt ∈ B
  /-- The inequalities `c.2 < c.1 x` attached to the node. -/
  cons : List (StrongDual ℝ V × ℝ)
  sat : ∀ c ∈ cons, c.2 < c.1 pt

private theorem not_countable_nat_bool : ¬ Countable (ℕ → Bool) := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hf fun n => !f n n
  have := congrFun hn n
  cases h : f n n <;> simp_all

/-- **Fragmentability of countable bounded sets in reflexive spaces.** For a countable bounded
nonempty set `B` in a reflexive space and `ε > 0`, there are `b₀ ∈ B` and finitely many strict
linear inequalities `c < φ x`, satisfied at `b₀`, such that every point of `B` satisfying them is
within `ε` of `b₀`. -/
theorem exists_forall_norm_sub_le_of_countable (hV : Surjective (inclusionInDoubleDual ℝ V))
    {B : Set V} (hBc : B.Countable) (hBb : Bornology.IsBounded B) (hBne : B.Nonempty)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ b₀ ∈ B, ∃ K : List (StrongDual ℝ V × ℝ), (∀ c ∈ K, c.2 < c.1 b₀) ∧
      ∀ b ∈ B, (∀ c ∈ K, c.2 < c.1 b) → ‖b - b₀‖ ≤ ε := by
  by_contra hcon
  push Not at hcon
  -- the splitting step
  have step : ∀ x : Node B, ∃ (y : V) (ψ : StrongDual ℝ V), y ∈ B ∧
      (∀ c ∈ x.cons, c.2 < c.1 y) ∧ ‖ψ‖ ≤ 1 ∧ ε < ψ y - ψ x.pt := by
    intro x
    obtain ⟨y, hyB, hyK, hyd⟩ := hcon x.pt x.mem x.cons x.sat
    obtain ⟨ψ, hψ, hψy⟩ := exists_dual_vector'' ℝ (y - x.pt)
    refine ⟨y, ψ, hyB, hyK, hψ, ?_⟩
    rw [← map_sub, hψy]
    exact hyd
  choose y ψ hyB hyK hψ hgap using step
  let child : Node B → Bool → Node B := fun x b =>
    match b with
    | true =>
      ⟨y x, hyB x, x.cons ++ [(ψ x, ψ x (y x) - ε / 6)], by
        intro c hc
        rcases List.mem_append.1 hc with hc | hc
        · exact hyK x c hc
        · rw [List.mem_singleton.1 hc]; simp only; linarith⟩
    | false =>
      ⟨x.pt, x.mem, x.cons ++ [(-ψ x, -(ψ x x.pt + ε / 6))], by
        intro c hc
        rcases List.mem_append.1 hc with hc | hc
        · exact x.sat c hc
        · rw [List.mem_singleton.1 hc]
          simp only [neg_apply, neg_lt_neg_iff]
          linarith⟩
  let root : Node B := ⟨hBne.some, hBne.some_mem, [], by simp⟩
  let node : (ℕ → Bool) → ℕ → Node B := fun σ n =>
    Nat.rec (motive := fun _ => Node B) root (fun k x => child x (σ k)) n
  have node_succ : ∀ σ n, node σ (n + 1) = child (node σ n) (σ n) := fun _ _ => rfl
  have child_cons : ∀ x b, ∃ c, (child x b).cons = x.cons ++ [c] := by
    intro x b; cases b <;> exact ⟨_, rfl⟩
  -- the inequalities only grow along a branch
  have prefix_cons : ∀ σ n m, n ≤ m → (node σ n).cons <+: (node σ m).cons := by
    intro σ n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact List.prefix_refl _
    | succ m _ ih =>
      obtain ⟨c, hc⟩ := child_cons (node σ m) (σ m)
      rw [node_succ, hc]
      exact ih.trans (List.prefix_append _ _)
  have sat_later : ∀ σ n, ∀ c ∈ (node σ n).cons, ∀ m, n ≤ m → c.2 < c.1 (node σ m).pt :=
    fun σ n c hc m hnm => (node σ m).sat c ((prefix_cons σ n m hnm).subset hc)
  -- branches that agree up to `n` have the same node at level `n`
  have node_agree : ∀ σ τ n, (∀ k < n, σ k = τ k) → node σ n = node τ n := by
    intro σ τ n
    induction n with
    | zero => intro _; rfl
    | succ n ih =>
      intro h
      rw [node_succ, node_succ, ih fun k hk => h k (hk.trans (Nat.lt_succ_self n)),
        h n (Nat.lt_succ_self n)]
  -- weak limits along the branches
  obtain ⟨R, hR⟩ := hBb.subset_closedBall 0
  have hbound : ∀ σ m, ‖(node σ m).pt‖ ≤ R := fun σ m => by
    simpa only [Metric.mem_closedBall, dist_zero_right] using hR (node σ m).mem
  choose p _ hp using fun σ =>
    exists_forall_tendsto_dual hV (hyperfilter ℕ) (fun m => (node σ m).pt) (hbound σ)
  have hev : ∀ n, ∀ᶠ m in (hyperfilter ℕ : Filter ℕ), n ≤ m := fun n =>
    hyperfilter_le_cofinite (by rw [Nat.cofinite_eq_atTop]; exact eventually_ge_atTop n)
  have lim_sat : ∀ σ n, ∀ c ∈ (node σ n).cons, c.2 ≤ c.1 (p σ) := fun σ n c hc =>
    ge_of_tendsto (hp σ c.1) ((hev n).mono fun m hm => (sat_later σ n c hc m hm).le)
  -- separation of distinct branches
  have sep_aux : ∀ σ τ n, (∀ k < n, σ k = τ k) → σ n = true → τ n = false →
      2 * ε / 3 < ‖p σ - p τ‖ := by
    intro σ τ n hagree hσ hτ
    set x := node σ n with hx
    have hxτ : node τ n = x := (node_agree σ τ n hagree).symm
    have h1 : ψ x (y x) - ε / 6 ≤ ψ x (p σ) := by
      have hmem : (ψ x, ψ x (y x) - ε / 6) ∈ (node σ (n + 1)).cons := by
        rw [node_succ, hσ]; simp only [← hx, List.mem_append, List.mem_cons, List.not_mem_nil,
            or_false, or_true, child]
      exact lim_sat σ (n + 1) _ hmem
    have h2 : -(ψ x x.pt + ε / 6) ≤ -ψ x (p τ) := by
      have hmem : (-ψ x, -(ψ x x.pt + ε / 6)) ∈ (node τ (n + 1)).cons := by
        rw [node_succ, hτ, hxτ]; simp only [neg_add_rev, List.mem_append, List.mem_cons,
            List.not_mem_nil, or_false, or_true, child]
      simpa only [neg_add_rev, add_neg_le_iff_le_add, le_neg_add_iff_add_le, ge_iff_le,
          neg_apply] using lim_sat τ (n + 1) _ hmem
    have h3 := hgap x
    have h4 : ψ x (p σ - p τ) ≤ ‖p σ - p τ‖ :=
      ((ψ x).le_opNorm _).trans' (le_abs_self _) |>.trans
        (mul_le_of_le_one_left (norm_nonneg _) (hψ x))
    rw [map_sub] at h4
    linarith
  have sep : ∀ σ τ, σ ≠ τ → 2 * ε / 3 < ‖p σ - p τ‖ := by
    intro σ τ hne
    have hex : ∃ n, σ n ≠ τ n := by
      by_contra h; push Not at h; exact hne (funext h)
    have hagree : ∀ k < Nat.find hex, σ k = τ k := fun k hk => by
      simpa only [ne_eq, Decidable.not_not] using Nat.find_min hex hk
    have hdiff := Nat.find_spec hex
    cases hσ : σ (Nat.find hex)
    · have hτ : τ (Nat.find hex) = true := by simpa only [ne_eq, hσ,
        Bool.not_eq_false] using hdiff.symm
      rw [norm_sub_rev]
      exact sep_aux τ σ _ (fun k hk => (hagree k hk).symm) hτ hσ
    · have hτ : τ (Nat.find hex) = false := by simpa only [ne_eq, hσ,
        Bool.not_eq_true] using hdiff.symm
      exact sep_aux σ τ _ hagree hσ hτ
  -- all the branch limits lie in the closed linear span of `B`
  set Y := closure (Submodule.span ℝ B : Set V) with hY
  have hBY : B ⊆ Y := Submodule.subset_span.trans subset_closure
  have pY : ∀ σ, p σ ∈ Y := by
    intro σ
    by_contra hpY
    obtain ⟨f, u, hfu, hfY⟩ := geometric_hahn_banach_point_closed
      (Submodule.span ℝ B).convex.closure isClosed_closure hpY
    have : u ≤ f (p σ) := ge_of_tendsto (hp σ f)
      (Eventually.of_forall fun m => (hfY _ (hBY (node σ m).mem)).le)
    linarith
  -- separability of `Y` gives the contradiction
  obtain ⟨D, hDc, hD⟩ : TopologicalSpace.IsSeparable Y :=
    hBc.isSeparable.span.closure
  have hclose : ∀ σ, ∃ d ∈ D, dist (p σ) d < ε / 3 := fun σ =>
    Metric.mem_closure_iff.1 (hD (pY σ)) _ (by positivity)
  choose d hdD hd using hclose
  have hinj : Injective fun σ => (⟨d σ, hdD σ⟩ : D) := by
    intro σ τ hστ
    by_contra hne
    have hdστ : d σ = d τ := congrArg Subtype.val hστ
    have := sep σ τ hne
    have h1 := hd σ
    have h2 := hd τ
    rw [hdστ] at h1
    have : ‖p σ - p τ‖ < 2 * ε / 3 := by
      rw [← dist_eq_norm]
      calc dist (p σ) (p τ) ≤ dist (p σ) (d τ) + dist (p τ) (d τ) := dist_triangle_right _ _ _
        _ < ε / 3 + ε / 3 := add_lt_add h1 h2
        _ = 2 * ε / 3 := by ring
    linarith
  have : Countable D := hDc.to_subtype
  exact not_countable_nat_bool hinj.countable

end TopologyByExample.ReflexiveRepresentability

end
end _Consolidated_004

-- Source: ReflexiveRepresentability/Shuffle.lean
section _Consolidated_005

/-!
# A shuffle property of groups of isometries of reflexive spaces

Let `ρ` be a representation of a topological group `G` by linear isometries of a reflexive Banach
space `V`, whose orbit maps are continuous and which is a topological embedding for the strong
operator topology. We prove a shuffle property, after the double-limit argument of Ferri and
Galindo for weakly almost periodic functions: for commuting sequences `a`, `b` in `G` and a
neighbourhood `U` of `1`, there is a neighbourhood `N` of `1` such that, if every alternating
product `b n₁ * a n₂ * b n₃ * a n₄ * ⋯` (`k` pairs, `n₁ < n₂ < ⋯`) lies in `N`, then some block
product `b m₁ * ⋯ * b mₖ * a mₖ₊₁ * ⋯ * a m₂ₖ` (`m₁ < ⋯ < m₂ₖ`) lies in `U`.

The proof works with limits in the weak operator topology instead of the weakly almost periodic
compactification. Let `P` and `Q` be such limits of `ρ (a n)` and `ρ (b n)` along a free
ultrafilter; they commute, so `(Q P)ᵏ = Qᵏ Pᵏ`. Increasing index lists approximate matrix
coefficients of these two operators by those of alternating and of block products. The step from
matrix coefficients back to the strong operator topology uses the fragmentability of countable
bounded sets in reflexive spaces, on the orbit of the countable submonoid generated by the two
sequences.

## Main results

* `exists_forall_norm_sub_le_of_mem_submonoid`: on a countable submonoid, finitely many matrix
  coefficients control the displacement `‖ρ g v - v‖`.
* `exists_mem_nhds_shuffle`: the shuffle property.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function NormedSpace Set

namespace TopologyByExample.ReflexiveRepresentability

/-! ### Alternating and block words -/

section Words

variable {α : Type*}

/-- The alternating word `[x, y, x, y, …]` with `k` copies of the pair `[x, y]`. -/
def altWord (x y : α) : ℕ → List α
  | 0 => []
  | k + 1 => x :: y :: altWord x y k

/-- The block word `[x, …, x, y, …, y]` with `k` copies of each letter. -/
def blockWord (x y : α) (k : ℕ) : List α :=
  List.replicate k x ++ List.replicate k y

@[simp] theorem length_altWord (x y : α) (k : ℕ) : (altWord x y k).length = 2 * k := by
  induction k with
  | zero => rfl
  | succ k ih => simp [altWord, ih]; ring

@[simp] theorem length_blockWord (x y : α) (k : ℕ) : (blockWord x y k).length = 2 * k := by
  simp [blockWord]; ring

theorem mem_altWord {x y z : α} {k : ℕ} (h : z ∈ altWord x y k) : z = x ∨ z = y := by
  induction k with
  | zero => simp only [altWord, List.not_mem_nil] at h
  | succ k ih =>
    simp only [altWord, List.mem_cons] at h
    rcases h with h | h | h
    · exact Or.inl h
    · exact Or.inr h
    · exact ih h

theorem mem_blockWord {x y z : α} {k : ℕ} (h : z ∈ blockWord x y k) : z = x ∨ z = y := by
  simp only [blockWord, List.mem_append, List.mem_replicate] at h
  rcases h with h | h
  · exact Or.inl h.2
  · exact Or.inr h.2

theorem map_altWord {β : Type*} (f : α → β) (x y : α) (k : ℕ) :
    (altWord x y k).map f = altWord (f x) (f y) k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [altWord, List.map_cons, ih]

theorem map_blockWord {β : Type*} (f : α → β) (x y : α) (k : ℕ) :
    (blockWord x y k).map f = blockWord (f x) (f y) k := by
  simp only [blockWord, List.map_append, List.map_replicate]

theorem prod_altWord {M : Type*} [Monoid M] (x y : M) (k : ℕ) :
    (altWord x y k).prod = (x * y) ^ k := by
  induction k with
  | zero => simp only [altWord, List.prod_nil, pow_zero]
  | succ k ih => simp only [altWord, List.prod_cons, ih, pow_succ', mul_assoc]

theorem prod_blockWord {M : Type*} [Monoid M] (x y : M) (k : ℕ) :
    (blockWord x y k).prod = x ^ k * y ^ k := by
  simp only [blockWord, List.prod_append, List.prod_replicate]

end Words

theorem wordProd_mem_submonoid {M : Type*} [Monoid M] (H : Submonoid M) (w : List (ℕ → M))
    (hw : ∀ s ∈ w, ∀ n, s n ∈ H) (ns : List ℕ) : wordProd w ns ∈ H := by
  induction w generalizing ns with
  | nil => simp only [wordProd_nil, one_mem]
  | cons s w ih =>
    cases ns with
    | nil => simp only [wordProd, List.zipWith_nil_right, List.prod_nil, one_mem]
    | cons n ns =>
      rw [wordProd_cons_cons]
      exact H.mul_mem (hw s (by simp) n) (ih (fun t ht => hw t (by simp [ht])) ns)

theorem countable_coe_submonoidClosure {M : Type*} [Monoid M] {s : Set M} (hs : s.Countable) :
    (Submonoid.closure s : Set M).Countable := by
  have : Countable s := hs.to_subtype
  have : Countable (FreeMonoid s) := (FreeMonoid.toListEquiv (α := s)).injective.countable
  rw [Submonoid.closure_eq_mrange, MonoidHom.coe_mrange]
  exact Set.countable_range _

/-! ### Representations by isometries -/

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
variable {G : Type*} [Monoid G]

/-- On a countable submonoid `H`, finitely many matrix coefficients control the displacement of
a vector under an isometric representation on a reflexive space: there are finitely many strict
inequalities `c < φ v`, all satisfied by `v`, such that `‖ρ g v - v‖ ≤ ε` whenever `g ∈ H` and
`ρ g v` satisfies them. -/
theorem exists_forall_norm_sub_le_of_mem_submonoid (hV : Surjective (inclusionInDoubleDual ℝ V))
    (ρ : G →* (V →L[ℝ] V)) (hiso : ∀ g x, ‖ρ g x‖ = ‖x‖) (H : Submonoid G)
    (hH : (H : Set G).Countable) (v : V) {ε : ℝ} (hε : 0 < ε) :
    ∃ K : List (StrongDual ℝ V × ℝ), (∀ c ∈ K, c.2 < c.1 v) ∧
      ∀ g ∈ H, (∀ c ∈ K, c.2 < c.1 (ρ g v)) → ‖ρ g v - v‖ ≤ ε := by
  set B := (fun g => ρ g v) '' (H : Set G) with hB
  have hBc : B.Countable := hH.image _
  have hBb : Bornology.IsBounded B := by
    refine (Metric.isBounded_closedBall (x := (0 : V)) (r := ‖v‖)).subset ?_
    rintro _ ⟨g, -, rfl⟩
    simp only [Metric.mem_closedBall, dist_zero_right, hiso, Std.le_refl]
  have hBne : B.Nonempty := ⟨_, 1, H.one_mem, rfl⟩
  obtain ⟨b₀, ⟨x₀, hx₀, rfl⟩, K, hK, hsmall⟩ :=
    exists_forall_norm_sub_le_of_countable hV hBc hBb hBne hε
  refine ⟨K.map fun c => ((c.1).comp (ρ x₀), c.2), ?_, ?_⟩
  · simp only [List.mem_map]
    rintro _ ⟨c, hc, rfl⟩
    exact hK c hc
  · intro g hg hcond
    have hmem : ρ x₀ (ρ g v) ∈ B := ⟨x₀ * g, H.mul_mem hx₀ hg, by simp⟩
    have h := hsmall _ hmem fun c hc => by
      simpa using hcond _ (List.mem_map.2 ⟨c, hc, rfl⟩)
    rwa [← map_sub, hiso] at h

/-- **Shuffle property of groups of isometries of reflexive spaces.** Let `ρ` be a
representation of a topological group `G` by linear isometries of a reflexive space, with
continuous orbit maps, which is an embedding for the strong operator topology. For commuting
sequences `a i`, `b i` (countably many pairs) and a neighbourhood `U` of `1`, there is a
neighbourhood `N` of `1` such that: if all the alternating products `b n₁ * a n₂ * ⋯` with `k`
pairs over increasing indices lie in `N`, then some block product `b m₁ * ⋯ * b mₖ * a mₖ₊₁ * ⋯`
over increasing indices lies in `U`. -/
theorem exists_mem_nhds_shuffle {G : Type*} [Group G] [TopologicalSpace G]
    (hV : Surjective (inclusionInDoubleDual ℝ V)) (ρ : G →* (V →L[ℝ] V))
    (hiso : ∀ g x, ‖ρ g x‖ = ‖x‖) (hcont : ∀ x, Continuous fun g => ρ g x)
    (hemb : ∀ U ∈ 𝓝 (1 : G), ∃ F : Finset V, ∃ η > 0, ∀ g, (∀ v ∈ F, ‖ρ g v - v‖ < η) → g ∈ U)
    {κ : Type*} [Countable κ] (a b : κ → ℕ → G) (hab : ∀ i n m, Commute (a i n) (b i m))
    {U : Set G} (hU : U ∈ 𝓝 1) :
    ∃ N ∈ 𝓝 (1 : G), ∀ i k, (∀ ns : List ℕ, ns.length = 2 * k → ns.Pairwise (· < ·) →
      wordProd (altWord (b i) (a i) k) ns ∈ N) →
      ∃ ns : List ℕ, ns.length = 2 * k ∧ ns.Pairwise (· < ·) ∧
        wordProd (blockWord (b i) (a i) k) ns ∈ U := by
  obtain ⟨F, η, hη, hFU⟩ := hemb U hU
  -- the countable submonoid generated by the sequences
  set H := Submonoid.closure (⋃ i, range (a i) ∪ range (b i)) with hHdef
  have hHc : (H : Set G).Countable := countable_coe_submonoidClosure
    (countable_iUnion fun i => (countable_range _).union (countable_range _))
  have haH : ∀ i n, a i n ∈ H := fun i n =>
    Submonoid.subset_closure (mem_iUnion.2 ⟨i, Or.inl ⟨n, rfl⟩⟩)
  have hbH : ∀ i n, b i n ∈ H := fun i n =>
    Submonoid.subset_closure (mem_iUnion.2 ⟨i, Or.inr ⟨n, rfl⟩⟩)
  -- matrix coefficients controlling the displacement of each vector of `F`
  choose K hK hKsmall using fun v : V =>
    exists_forall_norm_sub_le_of_mem_submonoid hV ρ hiso H hHc v (half_pos hη)
  -- the finitely many tests
  let ι := Σ v : F, Fin (K v).length
  let c : ι → StrongDual ℝ V × ℝ := fun t => (K t.1).get t.2
  let u : ι → V := fun t => t.1
  let m : ι → ℝ := fun t => (c t).1 (u t) - (c t).2
  have hm : ∀ t, 0 < m t := fun t => sub_pos.2 (hK _ _ (List.get_mem _ _))
  refine ⟨{g | ∀ t, |(c t).1 (ρ g (u t)) - (c t).1 (u t)| < m t / 2}, ?_, ?_⟩
  · refine eventually_all.2 fun t => ?_
    have hc : Continuous fun g => (c t).1 (ρ g (u t)) := (c t).1.continuous.comp (hcont _)
    have ht := hc.tendsto 1
    simp only [map_one, one_apply_eq_self] at ht
    have := (Metric.tendsto_nhds.1 ht) (m t / 2) (half_pos (hm t))
    simpa only [Real.dist_eq] using this
  intro i k hN
  -- weak operator limits of the two sequences
  have hnorm : ∀ g, ‖ρ g‖ ≤ 1 := fun g =>
    ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun x => by simp only [hiso, one_mul,
        Std.le_refl]
  obtain ⟨P, hP⟩ := exists_forall_tendsto_dual_apply hV (hyperfilter ℕ) (fun n => ρ (a i n))
    fun n => hnorm _
  obtain ⟨Q, hQ⟩ := exists_forall_tendsto_dual_apply hV (hyperfilter ℕ) (fun n => ρ (b i n))
    fun n => hnorm _
  have hPQ : P * Q = Q * P := commute_of_forall_tendsto_dual_apply hP hQ fun n m => by
    rw [← map_mul, ← map_mul, (hab i n m).eq]
  have hF : ∀ N, ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), N < n := fun N =>
    hyperfilter_le_cofinite (by rw [Nat.cofinite_eq_atTop]; exact eventually_gt_atTop N)
  let pb : (ℕ → V →L[ℝ] V) × (V →L[ℝ] V) := (fun n => ρ (b i n), Q)
  let pa : (ℕ → V →L[ℝ] V) × (V →L[ℝ] V) := (fun n => ρ (a i n), P)
  have hpair : ∀ p, p = pb ∨ p = pa → ∀ (φ : StrongDual ℝ V) (x : V),
      Tendsto (fun n => φ (p.1 n x)) (hyperfilter ℕ) (𝓝 (φ (p.2 x))) := by
    rintro p (rfl | rfl)
    · exact hQ
    · exact hP
  have hm4 : ∀ t, 0 < m t / 4 := fun t => by linarith [hm t]
  -- the alternating products approximate `(Q P) ^ k`
  obtain ⟨ns, hlen, -, hpw, hest⟩ := exists_list_forall_abs_sub_lt hF (altWord pb pa k)
    (fun p hp => hpair p (mem_altWord hp)) (fun t => (c t).1) u (fun t => m t / 4) hm4 1 0
  simp only [map_altWord, prod_altWord] at hest
  rw [length_altWord] at hlen
  have hNalt := hN ns hlen hpw
  have hρalt : wordProd (altWord pb.1 pa.1 k) ns = ρ (wordProd (altWord (b i) (a i) k) ns) := by
    rw [map_wordProd, map_altWord]; rfl
  -- the block products approximate `Q ^ k * P ^ k`
  obtain ⟨ms, hlen', -, hpw', hest'⟩ := exists_list_forall_abs_sub_lt hF (blockWord pb pa k)
    (fun p hp => hpair p (mem_blockWord hp)) (fun t => (c t).1) u (fun t => m t / 4) hm4 1 0
  simp only [map_blockWord, prod_blockWord] at hest'
  rw [length_blockWord] at hlen'
  have hρblock : wordProd (blockWord pb.1 pa.1 k) ms =
      ρ (wordProd (blockWord (b i) (a i) k) ms) := by
    rw [map_wordProd, map_blockWord]; rfl
  have hpow : (pb.2 * pa.2) ^ k = pb.2 ^ k * pa.2 ^ k := (Commute.mul_pow hPQ.symm k)
  refine ⟨ms, hlen', hpw', ?_⟩
  set g := wordProd (blockWord (b i) (a i) k) ms with hg
  have hgH : g ∈ H := wordProd_mem_submonoid H _ (fun s hs n => by
    rcases mem_blockWord hs with rfl | rfl
    · exact hbH i n
    · exact haH i n) ms
  -- every test is passed by the block product
  have htest : ∀ t, (c t).2 < (c t).1 (ρ g (u t)) := by
    intro t
    have e1 := hest t
    have e2 := hest' t
    have e3 := hNalt t
    simp only [one_apply_eq_self, hρalt, hρblock, hpow] at e1 e2 e3
    have := abs_sub_lt_iff.1 e1
    have := abs_sub_lt_iff.1 e2
    have := abs_sub_lt_iff.1 e3
    simp only [m] at *
    linarith
  refine hFU g fun v hv => ?_
  refine lt_of_le_of_lt (hKsmall v g hgH fun cc hcc => ?_) (half_lt_self hη)
  obtain ⟨j, rfl⟩ := List.mem_iff_get.1 hcc
  exact htest ⟨⟨v, hv⟩, j⟩

end TopologyByExample.ReflexiveRepresentability

end
end _Consolidated_005
