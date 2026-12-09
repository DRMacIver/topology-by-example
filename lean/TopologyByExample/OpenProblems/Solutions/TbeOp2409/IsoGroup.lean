/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# The isometry group of a normed space with the strong operator topology

For a real normed space `V`, `IsoSOT V` is the group `V ≃ₗᵢ[ℝ] V` of surjective linear
isometries of `V`, with the topology of pointwise convergence (the strong operator topology),
induced by the coercion to `V → V`. We show that it is a topological group: evaluation
`(T, y) ↦ T y` is jointly continuous because every isometry is `1`-Lipschitz, which gives
continuity of composition, and continuity of inversion follows from the identity
`‖T⁻¹ x - T₀⁻¹ x‖ = ‖T₀ y - T y‖` with `y = T₀⁻¹ x`. These are standard facts.

We also identify `IsoSOT V` with the space `LinIsoOp V` of the open-problem modules
(`isoSOTHomeomorph`), compatibly with the group structure.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2409

variable (V : Type*) [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The group of surjective linear isometries of `V` with the strong operator topology. -/
def IsoSOT : Type _ := V ≃ₗᵢ[ℝ] V

namespace IsoSOT

/-- The group structure: composition of isometries. -/
instance : Group (IsoSOT V) := inferInstanceAs (Group (V ≃ₗᵢ[ℝ] V))

/-- Elements of `IsoSOT V` act as bijections of `V`. -/
instance : EquivLike (IsoSOT V) V V := inferInstanceAs (EquivLike (V ≃ₗᵢ[ℝ] V) V V)

/-- The strong operator topology: the topology of pointwise convergence. -/
instance : TopologicalSpace (IsoSOT V) :=
  TopologicalSpace.induced (fun T : IsoSOT V => (T : V → V)) inferInstance

variable {V}

/-- An element of `IsoSOT V` as a linear isometry equivalence. -/
def toLIE (T : IsoSOT V) : V ≃ₗᵢ[ℝ] V := T

/-- `toLIE` does not change the underlying map. -/
@[simp] theorem coe_toLIE (T : IsoSOT V) : ⇑(toLIE T) = ⇑T := rfl

/-- Multiplication is composition. -/
theorem mul_apply (S T : IsoSOT V) (x : V) : (S * T) x = S (T x) := rfl

/-- The identity element is the identity map. -/
theorem one_apply (x : V) : (1 : IsoSOT V) x = x := rfl

/-- The inverse undoes the isometry. -/
theorem inv_apply_self (T : IsoSOT V) (x : V) : T⁻¹ (T x) = x := by
  rw [← mul_apply, inv_mul_cancel, one_apply]

/-- The isometry undoes its inverse. -/
theorem apply_inv_self (T : IsoSOT V) (x : V) : T (T⁻¹ x) = x := by
  rw [← mul_apply, mul_inv_cancel, one_apply]

/-- Elements of `IsoSOT V` preserve distances. -/
theorem dist_apply (T : IsoSOT V) (x y : V) : dist (T x) (T y) = dist x y :=
  (toLIE T).dist_map x y

/-- Elements of `IsoSOT V` preserve norms. -/
theorem norm_apply (T : IsoSOT V) (x : V) : ‖T x‖ = ‖x‖ := (toLIE T).norm_map x

/-- The coercion to `V → V` is continuous. -/
theorem continuous_coe : Continuous (fun T : IsoSOT V => (T : V → V)) :=
  continuous_induced_dom

/-- Evaluation at a point is continuous. -/
theorem continuous_eval_const (x : V) : Continuous (fun T : IsoSOT V => T x) :=
  (continuous_apply x).comp continuous_coe

/-- A map into `IsoSOT V` is continuous as soon as all its evaluations are. -/
theorem continuous_of_eval {X : Type*} [TopologicalSpace X] {g : X → IsoSOT V}
    (h : ∀ x : V, Continuous fun a => g a x) : Continuous g :=
  continuous_induced_rng.2 (continuous_pi h)

/-- Evaluation is jointly continuous for the strong operator topology on isometries. -/
theorem continuous_eval : Continuous (fun p : IsoSOT V × V => p.1 p.2) := by
  refine continuous_iff_continuousAt.2 fun ⟨T₀, y₀⟩ => ?_
  refine tendsto_iff_dist_tendsto_zero.2 ?_
  have h₁ : Tendsto (fun p : IsoSOT V × V => dist p.2 y₀) (𝓝 (T₀, y₀)) (𝓝 0) := by
    simpa using (continuous_snd.dist
      (continuous_const : Continuous fun _ : IsoSOT V × V => y₀)).tendsto (T₀, y₀)
  have h₂ : Tendsto (fun p : IsoSOT V × V => dist (p.1 y₀) (T₀ y₀)) (𝓝 (T₀, y₀)) (𝓝 0) := by
    simpa using (((continuous_eval_const y₀).comp continuous_fst).dist
      (continuous_const : Continuous fun _ : IsoSOT V × V => T₀ y₀)).tendsto (T₀, y₀)
  refine squeeze_zero (fun _ => dist_nonneg) (fun p => ?_) (by simpa using h₁.add h₂)
  calc dist (p.1 p.2) (T₀ y₀) ≤ dist (p.1 p.2) (p.1 y₀) + dist (p.1 y₀) (T₀ y₀) :=
        dist_triangle _ _ _
    _ = dist p.2 y₀ + dist (p.1 y₀) (T₀ y₀) := by rw [dist_apply]

/-- Composition is jointly continuous for the strong operator topology. -/
instance : ContinuousMul (IsoSOT V) where
  continuous_mul := continuous_of_eval fun _ =>
    continuous_eval.comp (continuous_fst.prodMk
      (continuous_eval.comp (continuous_snd.prodMk continuous_const)))

/-- Inversion is continuous for the strong operator topology. -/
instance : ContinuousInv (IsoSOT V) where
  continuous_inv := by
    refine continuous_of_eval fun x => continuous_iff_continuousAt.2 fun T₀ => ?_
    refine tendsto_iff_dist_tendsto_zero.2 ?_
    have h : Tendsto (fun T : IsoSOT V => dist (T₀ (T₀⁻¹ x)) (T (T₀⁻¹ x))) (𝓝 T₀) (𝓝 0) := by
      simpa using ((continuous_const : Continuous fun _ : IsoSOT V => T₀ (T₀⁻¹ x)).dist
        (continuous_eval_const (T₀⁻¹ x))).tendsto T₀
    refine h.congr fun T => ?_
    change dist (T₀ (T₀⁻¹ x)) (T (T₀⁻¹ x)) = dist (T⁻¹ x) (T₀⁻¹ x)
    rw [apply_inv_self, ← dist_apply T (T⁻¹ x) (T₀⁻¹ x), apply_inv_self]

/-- The isometry group with the strong operator topology is a topological group. -/
instance : IsTopologicalGroup (IsoSOT V) where

/-- An element of `IsoSOT V` as an element of `LinIsoOp V`. -/
def toLinIsoOp (T : IsoSOT V) : LinIsoOp V :=
  ⟨T, fun x y => map_add (toLIE T) x y, fun c x => map_smul (toLIE T) c x,
    EquivLike.bijective T, norm_apply T⟩

/-- An element of `LinIsoOp V` as an element of `IsoSOT V`. -/
noncomputable def ofLinIsoOp (T : LinIsoOp V) : IsoSOT V :=
  show V ≃ₗᵢ[ℝ] V from
  { toLinearEquiv := LinearEquiv.ofBijective
      { toFun := T.val, map_add' := T.property.1, map_smul' := T.property.2.1 }
      T.property.2.2.1
    norm_map' := T.property.2.2.2 }

variable (V) in
/-- The strong operator topology on `IsoSOT V` agrees with that of `LinIsoOp V`. -/
noncomputable def isoSOTHomeomorph : IsoSOT V ≃ₜ LinIsoOp V where
  toFun := toLinIsoOp
  invFun := ofLinIsoOp
  left_inv _ := DFunLike.ext _ _ fun _ => rfl
  right_inv _ := rfl
  continuous_toFun := continuous_coe.subtype_mk _
  continuous_invFun := continuous_induced_rng.2 continuous_subtypeVal

/-- The identification with `LinIsoOp V` does not change the underlying map. -/
@[simp] theorem isoSOTHomeomorph_apply_val (T : IsoSOT V) :
    (isoSOTHomeomorph V T).val = ⇑T := rfl

end IsoSOT

end TopologyByExample.OpenProblems.Solutions.TbeOp2409
