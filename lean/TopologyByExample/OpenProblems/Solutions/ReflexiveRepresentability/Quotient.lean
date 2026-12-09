/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.GNSRep
public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.PositiveDefinite

/-!
# Every normed space is a quotient of a reflexively representable group

For a set `S`, let `ExpL1Group S` be the group of finitely supported functions `S →₀ ℝ` with the
invariant metric `d (x, y) = √(2 (1 - exp (-‖x - y‖₁)))`. This metric is the distance between the
images of `x` and `y` in the GNS space of the positive definite function `exp (-‖·‖₁)`, so the
group is reflexively representable; its topology is that of the `ℓ₁` norm.

For a real normed space `E` and `S` its unit sphere, the homomorphism
`x ↦ ∑ₛ x s • s : ExpL1Group S → E` is continuous, open and surjective. Hence every real normed
space, as an additive topological group, is a quotient of a reflexively representable group. With
the theorem of Ferri and Galindo that `c₀` is not reflexively representable, this shows that
quotients of reflexively representable groups need not be reflexively representable, as Ferri and
Galindo observed (using `ℓ₁` and Schoenberg's theorem that `exp (-‖·‖)` is positive definite on
`ℓ₁`). We use a dense subgroup of `ℓ₁(S)` instead of `ℓ₁` and prove the positive definiteness
needed directly.

## Main results

* `isReflexivelyRep_expL1Group`: `ExpL1Group S` is reflexively representable.
* `sphereSum`: the homomorphism onto `E`, with `continuous_sphereSum`, `isOpenMap_sphereSum` and
  `surjective_sphereSum`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function Real
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.ReflexiveRepresentability

/-- The finitely supported real functions on `S`, with the metric
`√(2 (1 - exp (-‖x - y‖₁)))` (defined below). -/
def ExpL1Group (S : Type*) : Type _ := S →₀ ℝ

namespace ExpL1Group

variable {S : Type*}

noncomputable instance : AddCommGroup (ExpL1Group S) := inferInstanceAs (AddCommGroup (S →₀ ℝ))

noncomputable instance : Module ℝ (ExpL1Group S) := inferInstanceAs (Module ℝ (S →₀ ℝ))

/-- The identification of `ExpL1Group S` with `S →₀ ℝ`. -/
noncomputable def equiv : (S →₀ ℝ) ≃ₗ[ℝ] ExpL1Group S := LinearEquiv.refl ℝ (S →₀ ℝ)

/-- The `ℓ₁` norm. -/
noncomputable def l1 (x : ExpL1Group S) : ℝ := ((equiv.symm x : S →₀ ℝ).sum fun _ a => |a|)

theorem l1_nonneg (x : ExpL1Group S) : 0 ≤ l1 x :=
  Finsupp.sum_nonneg fun _ _ => abs_nonneg _

@[simp] theorem l1_zero : l1 (0 : ExpL1Group S) = 0 := by simp [l1]

theorem l1_eq_zero {x : ExpL1Group S} (hx : l1 x = 0) : x = 0 := by
  rw [l1, Finsupp.sum, Finset.sum_eq_zero_iff_of_nonneg fun _ _ => abs_nonneg _] at hx
  apply equiv.symm.injective
  ext s
  by_contra h
  exact (Finsupp.mem_support_iff.1 (Finsupp.mem_support_iff.2 h)) (abs_eq_zero.1 (hx s
    (Finsupp.mem_support_iff.2 h)))

theorem l1_single (s : S) (a : ℝ) : l1 (equiv (Finsupp.single s a)) = |a| := by
  simp [l1]

/-- The positive definite function `exp (-‖x‖₁)`. -/
noncomputable def expL1 (S : Type*) : PosDefFun (ExpL1Group S) :=
  ⟨fun x => exp (-l1 x), by
    have := posSemidef_exp_neg_sum_abs_sub S
    exact this⟩

theorem expL1_apply (x : ExpL1Group S) : expL1 S x = exp (-l1 x) := rfl

/-- The invariant norm `√(2 (1 - exp (-‖x‖₁)))`. -/
noncomputable def normFun (x : ExpL1Group S) : ℝ := √(2 * (1 - exp (-l1 x)))

theorem norm_gnsVec_sub_eq (x y : ExpL1Group S) :
    ‖gnsVec (expL1 S) x - gnsVec (expL1 S) y‖ = normFun (x - y) := by
  rw [norm_gnsVec_sub, normFun, expL1_apply, expL1_apply, l1_zero, neg_zero, exp_zero]

theorem normFun_eq (x : ExpL1Group S) :
    normFun x = ‖gnsVec (expL1 S) x - gnsVec (expL1 S) 0‖ := by
  rw [norm_gnsVec_sub_eq, sub_zero]

/-- The invariant norm of `ExpL1Group S`, as an additive group norm. -/
noncomputable def addGroupNorm : AddGroupNorm (ExpL1Group S) where
  toFun := normFun
  map_zero' := by simp [normFun]
  add_le' x y := by
    rw [normFun_eq, normFun_eq, normFun_eq]
    calc ‖gnsVec (expL1 S) (x + y) - gnsVec (expL1 S) 0‖
        ≤ ‖gnsVec (expL1 S) (x + y) - gnsVec (expL1 S) y‖ +
          ‖gnsVec (expL1 S) y - gnsVec (expL1 S) 0‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
      _ = _ := by rw [norm_gnsVec_sub_eq, add_sub_cancel_right, normFun_eq]
  neg' x := by
    have h1 := norm_gnsVec_sub_eq (S := S) 0 x
    rw [norm_sub_rev, norm_gnsVec_sub_eq, sub_zero, zero_sub] at h1
    exact h1.symm
  eq_zero_of_map_eq_zero' x hx := by
    apply l1_eq_zero
    have h : 2 * (1 - exp (-l1 x)) = 0 := by
      have := Real.sqrt_eq_zero'.1 hx
      have h2 : 0 ≤ 2 * (1 - exp (-l1 x)) := by
        have := exp_le_one_iff.2 (neg_nonpos.2 (l1_nonneg x))
        linarith
      linarith
    have : exp (-l1 x) = 1 := by linarith
    have := exp_eq_one_iff _ |>.1 this
    linarith

noncomputable instance : NormedAddCommGroup (ExpL1Group S) := addGroupNorm.toNormedAddCommGroup

theorem norm_eq (x : ExpL1Group S) : ‖x‖ = √(2 * (1 - exp (-l1 x))) := rfl

theorem norm_sq (x : ExpL1Group S) : ‖x‖ ^ 2 = 2 * (1 - exp (-l1 x)) := by
  rw [norm_eq, sq_sqrt]
  have := exp_le_one_iff.2 (neg_nonpos.2 (l1_nonneg x))
  linarith

theorem norm_lt_of_l1_lt {x : ExpL1Group S} {ε : ℝ} (hε : 0 < ε) (hx : l1 x < ε ^ 2 / 2) :
    ‖x‖ < ε := by
  refine (sq_lt_sq₀ (norm_nonneg x) hε.le).1 ?_
  rw [norm_sq]
  have := add_one_le_exp (-l1 x)
  linarith

theorem l1_lt_of_norm_lt {x : ExpL1Group S} {ε : ℝ}
    (hx : ‖x‖ < √(2 * (1 - exp (-ε)))) : l1 x < ε := by
  have h := (sq_lt_sq' (by linarith [norm_nonneg x, sqrt_nonneg (2 * (1 - exp (-ε)))]) hx)
  rw [norm_sq, sq_sqrt] at h
  · have : exp (-ε) < exp (-l1 x) := by linarith
    have := exp_lt_exp.1 this
    linarith
  · by_contra h'
    have := sqrt_eq_zero'.2 (le_of_lt (not_le.1 h'))
    rw [this] at hx
    exact absurd hx (not_lt.2 (norm_nonneg x))

theorem isometry_gnsVec : Isometry (gnsVec (expL1 S)) :=
  Isometry.of_dist_eq fun x y => by
    rw [dist_eq_norm, dist_eq_norm, norm_gnsVec_sub_eq]
    rfl

theorem continuous_expL1 : Continuous (expL1 S).toFun := by
  have : (expL1 S).toFun = fun x => 1 - ‖x‖ ^ 2 / 2 := by
    ext x
    rw [norm_sq]
    change exp (-l1 x) = _
    ring
  rw [this]
  fun_prop

/-- `ExpL1Group S` is reflexively representable. -/
theorem isReflexivelyRep_expL1Group (S : Type) : IsReflexivelyRep (Multiplicative (ExpL1Group S)) :=
  isReflexivelyRep_of_posDefFun (expL1 S) continuous_expL1
    isometry_gnsVec.isUniformInducing.isInducing

end ExpL1Group

open ExpL1Group

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The homomorphism `x ↦ ∑ₛ x s • s` from `ExpL1Group` of the unit sphere of `E` onto `E`. -/
noncomputable def sphereSum : ExpL1Group (Metric.sphere (0 : E) 1) →+ E :=
  (Finsupp.linearCombination ℝ fun s : Metric.sphere (0 : E) 1 => (s : E)).toAddMonoidHom.comp
    (ExpL1Group.equiv.symm : ExpL1Group _ ≃ₗ[ℝ] _).toLinearMap.toAddMonoidHom

variable {E}

theorem norm_sphereSum_le (x : ExpL1Group (Metric.sphere (0 : E) 1)) :
    ‖sphereSum E x‖ ≤ l1 x := by
  simp only [sphereSum, AddMonoidHom.coe_comp, comp_apply, LinearMap.toAddMonoidHom_coe,
    LinearEquiv.coe_toLinearMap, Finsupp.linearCombination_apply, l1]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun s _ => ?_)
  rw [norm_smul, norm_eq_of_mem_sphere s, mul_one, Real.norm_eq_abs]

theorem exists_sphereSum_eq (q : E) :
    ∃ x : ExpL1Group (Metric.sphere (0 : E) 1), sphereSum E x = q ∧ l1 x ≤ ‖q‖ := by
  rcases eq_or_ne q 0 with rfl | hq
  · exact ⟨0, map_zero _, by simp⟩
  · have hq' : ‖q‖ ≠ 0 := norm_ne_zero_iff.2 hq
    refine ⟨ExpL1Group.equiv (Finsupp.single ⟨‖q‖⁻¹ • q, by
      simp [norm_smul, hq']⟩ ‖q‖), ?_, by rw [l1_single, abs_norm]⟩
    simp [sphereSum, smul_smul, hq']

theorem surjective_sphereSum : Surjective (sphereSum E) :=
  fun q => (exists_sphereSum_eq q).imp fun _ h => h.1

theorem continuous_sphereSum : Continuous (sphereSum E) := by
  refine continuous_of_continuousAt_zero _ ?_
  rw [ContinuousAt, map_zero, Metric.tendsto_nhds_nhds]
  intro ε hε
  refine ⟨√(2 * (1 - exp (-ε))), sqrt_pos.2 ?_, fun x hx => ?_⟩
  · have := exp_lt_one_iff.2 (neg_lt_zero.2 hε)
    linarith
  · rw [dist_zero_right] at hx ⊢
    exact (norm_sphereSum_le x).trans_lt (l1_lt_of_norm_lt hx)

theorem isOpenMap_sphereSum : IsOpenMap (sphereSum E) := by
  rw [isOpenMap_iff_nhds_le]
  intro x U hU
  obtain ⟨ε, hε, hεU⟩ := Metric.mem_nhds_iff.1 (Filter.mem_map.1 hU)
  refine Metric.mem_nhds_iff.2 ⟨ε ^ 2 / 2, by positivity, fun q hq => ?_⟩
  obtain ⟨y, hy, hyl⟩ := exists_sphereSum_eq (q - sphereSum E x)
  have hxy : x + y ∈ Metric.ball x ε := by
    rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left]
    refine norm_lt_of_l1_lt hε (hyl.trans_lt ?_)
    rwa [Metric.mem_ball, dist_eq_norm] at hq
  have := hεU hxy
  rwa [Set.mem_preimage, map_add, hy, add_sub_cancel] at this

end TopologyByExample.ReflexiveRepresentability
