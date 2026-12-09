/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.InnerProductSpace.Completion
public import Mathlib.Analysis.InnerProductSpace.Dual
public import Mathlib.Analysis.Matrix.Order
public import Mathlib.Analysis.Normed.Module.DoubleDual
public import Mathlib.Topology.Algebra.LinearMapCompletion
public import Mathlib.Topology.UniformSpace.UniformApproximation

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
  simpa [Matrix.conjTranspose_apply] using this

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
  · intro x; simp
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
  simp [inner']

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
  conj_inner_symm f g := by simp [φ.inner'_comm]
  re_inner_nonneg f := by simpa using φ.inner'_self_nonneg _
  add_left f f' g := by simpa using φ.inner'_add_left _ _ _
  smul_left f g r := by simpa using φ.inner'_smul_left r _ _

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
  (shift φ y).mkContinuous 1 fun f => by simp [norm_shift]

theorem shift_add (x y : G) (f : GNSPre φ) : shift φ (x + y) f = shift φ x (shift φ y f) := by
  simp only [shift, LinearMap.coe_comp, comp_apply, LinearEquiv.coe_toLinearMap,
    LinearEquiv.symm_apply_apply, Finsupp.lmapDomain_apply]
  rw [← Finsupp.mapDomain_comp]
  congr 2
  ext z
  simp [add_comm x y, add_assoc]

theorem shift_zero (f : GNSPre φ) : shift φ 0 f = f := by
  simp [shift]

/-- The point mass at `x`. -/
noncomputable def single (x : G) : GNSPre φ := equiv φ (Finsupp.single x 1)

theorem shift_single (x y : G) : shift φ y (single φ x) = single φ (x + y) := by
  simp [shift, single]

theorem inner_single (x y : G) : inner ℝ (single φ x) (single φ y) = φ (x - y) := by
  simp [inner_def, single, φ.inner'_single]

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
  simpa using hc.tendsto y₀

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
    | zero => simpa using continuous_const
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
      map_add' := fun w w' => by simp
      map_smul' := fun c w => by simp } ‖Φ‖ fun w => by
        simpa using Φ.le_opNorm (T w)
  refine ⟨T.symm ψ, ?_⟩
  ext φ
  rw [NormedSpace.dual_def]
  obtain ⟨w, rfl⟩ := T.surjective φ
  rw [InnerProductSpace.toDual_apply_apply, real_inner_comm, InnerProductSpace.toDual_symm_apply]
  rfl

end TopologyByExample.ReflexiveRepresentability
