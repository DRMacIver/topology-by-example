/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# The unitary group of a complex inner product space with the strong operator topology

For a complex inner product space `V`, `UnitarySOT V` is the group `V ≃ₗᵢ[ℂ] V` of surjective
`ℂ`-linear isometries (unitary operators) of `V`, with the topology of pointwise convergence
(the strong operator topology), induced by the coercion to `V → V`. We show that it is a
topological group: evaluation `(T, y) ↦ T y` is jointly continuous because every isometry is
`1`-Lipschitz, which gives continuity of composition, and continuity of inversion follows from
the identity
`‖T⁻¹ x - T₀⁻¹ x‖ = ‖T₀ y - T y‖` with `y = T₀⁻¹ x`. These are standard facts.

We also identify `UnitarySOT V` with the space `UnitaryOp V` of the open-problem modules
(`unitarySOTHomeomorph`), compatibly with the group structure. This file adapts
`TopologyByExample.OpenProblems.Solutions.TbeOp2409.IsoGroup`, which treats real isometries.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.IsometryGroups

variable (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V]

/-- The unitary group of `V` with the strong operator topology. -/
def UnitarySOT : Type _ := V ≃ₗᵢ[ℂ] V

namespace UnitarySOT

/-- The group structure: composition of isometries. -/
instance : Group (UnitarySOT V) := inferInstanceAs (Group (V ≃ₗᵢ[ℂ] V))

/-- Elements of `UnitarySOT V` act as bijections of `V`. -/
instance : EquivLike (UnitarySOT V) V V := inferInstanceAs (EquivLike (V ≃ₗᵢ[ℂ] V) V V)

/-- The strong operator topology: the topology of pointwise convergence. -/
instance : TopologicalSpace (UnitarySOT V) :=
  TopologicalSpace.induced (fun T : UnitarySOT V => (T : V → V)) inferInstance

variable {V}

/-- An element of `UnitarySOT V` as a linear isometry equivalence. -/
def toLIE (T : UnitarySOT V) : V ≃ₗᵢ[ℂ] V := T

/-- `toLIE` does not change the underlying map. -/
@[simp] theorem coe_toLIE (T : UnitarySOT V) : ⇑(toLIE T) = ⇑T := rfl

/-- Multiplication is composition. -/
theorem mul_apply (S T : UnitarySOT V) (x : V) : (S * T) x = S (T x) := rfl

/-- The identity element is the identity map. -/
theorem one_apply (x : V) : (1 : UnitarySOT V) x = x := rfl

/-- The inverse undoes the isometry. -/
theorem inv_apply_self (T : UnitarySOT V) (x : V) : T⁻¹ (T x) = x := by
  rw [← mul_apply, inv_mul_cancel, one_apply]

/-- The isometry undoes its inverse. -/
theorem apply_inv_self (T : UnitarySOT V) (x : V) : T (T⁻¹ x) = x := by
  rw [← mul_apply, mul_inv_cancel, one_apply]

/-- Elements of `UnitarySOT V` preserve distances. -/
theorem dist_apply (T : UnitarySOT V) (x y : V) : dist (T x) (T y) = dist x y :=
  (toLIE T).dist_map x y

/-- Elements of `UnitarySOT V` preserve norms. -/
theorem norm_apply (T : UnitarySOT V) (x : V) : ‖T x‖ = ‖x‖ := (toLIE T).norm_map x

/-- The coercion to `V → V` is continuous. -/
theorem continuous_coe : Continuous (fun T : UnitarySOT V => (T : V → V)) :=
  continuous_induced_dom

/-- Evaluation at a point is continuous. -/
theorem continuous_eval_const (x : V) : Continuous (fun T : UnitarySOT V => T x) :=
  (continuous_apply x).comp continuous_coe

/-- A map into `UnitarySOT V` is continuous as soon as all its evaluations are. -/
theorem continuous_of_eval {X : Type*} [TopologicalSpace X] {g : X → UnitarySOT V}
    (h : ∀ x : V, Continuous fun a => g a x) : Continuous g :=
  continuous_induced_rng.2 (continuous_pi h)

/-- Evaluation is jointly continuous for the strong operator topology on isometries. -/
theorem continuous_eval : Continuous (fun p : UnitarySOT V × V => p.1 p.2) := by
  refine continuous_iff_continuousAt.2 fun ⟨T₀, y₀⟩ => ?_
  refine tendsto_iff_dist_tendsto_zero.2 ?_
  have h₁ : Tendsto (fun p : UnitarySOT V × V => dist p.2 y₀) (𝓝 (T₀, y₀)) (𝓝 0) := by
    simpa using (continuous_snd.dist
      (continuous_const : Continuous fun _ : UnitarySOT V × V => y₀)).tendsto (T₀, y₀)
  have h₂ : Tendsto (fun p : UnitarySOT V × V => dist (p.1 y₀) (T₀ y₀)) (𝓝 (T₀, y₀)) (𝓝 0) := by
    simpa using (((continuous_eval_const y₀).comp continuous_fst).dist
      (continuous_const : Continuous fun _ : UnitarySOT V × V => T₀ y₀)).tendsto (T₀, y₀)
  refine squeeze_zero (fun _ => dist_nonneg) (fun p => ?_) (by simpa using h₁.add h₂)
  calc dist (p.1 p.2) (T₀ y₀) ≤ dist (p.1 p.2) (p.1 y₀) + dist (p.1 y₀) (T₀ y₀) :=
        dist_triangle _ _ _
    _ = dist p.2 y₀ + dist (p.1 y₀) (T₀ y₀) := by rw [dist_apply]

/-- Composition is jointly continuous for the strong operator topology. -/
instance : ContinuousMul (UnitarySOT V) where
  continuous_mul := continuous_of_eval fun _ =>
    continuous_eval.comp (continuous_fst.prodMk
      (continuous_eval.comp (continuous_snd.prodMk continuous_const)))

/-- Inversion is continuous for the strong operator topology. -/
instance : ContinuousInv (UnitarySOT V) where
  continuous_inv := by
    refine continuous_of_eval fun x => continuous_iff_continuousAt.2 fun T₀ => ?_
    refine tendsto_iff_dist_tendsto_zero.2 ?_
    have h : Tendsto (fun T : UnitarySOT V => dist (T₀ (T₀⁻¹ x)) (T (T₀⁻¹ x))) (𝓝 T₀) (𝓝 0) := by
      simpa using ((continuous_const : Continuous fun _ : UnitarySOT V => T₀ (T₀⁻¹ x)).dist
        (continuous_eval_const (T₀⁻¹ x))).tendsto T₀
    refine h.congr fun T => ?_
    change dist (T₀ (T₀⁻¹ x)) (T (T₀⁻¹ x)) = dist (T⁻¹ x) (T₀⁻¹ x)
    rw [apply_inv_self, ← dist_apply T (T⁻¹ x) (T₀⁻¹ x), apply_inv_self]

/-- The unitary group with the strong operator topology is a topological group. -/
instance : IsTopologicalGroup (UnitarySOT V) where

/-- An element of `UnitarySOT V` as an element of `UnitaryOp V`. -/
def toUnitaryOp (T : UnitarySOT V) : UnitaryOp V :=
  ⟨T, fun x y => map_add (toLIE T) x y, fun c x => map_smul (toLIE T) c x,
    EquivLike.bijective T, norm_apply T⟩

/-- An element of `UnitaryOp V` as an element of `UnitarySOT V`. -/
noncomputable def ofUnitaryOp (T : UnitaryOp V) : UnitarySOT V :=
  show V ≃ₗᵢ[ℂ] V from
  { toLinearEquiv := LinearEquiv.ofBijective
      { toFun := T.val, map_add' := T.property.1, map_smul' := T.property.2.1 }
      T.property.2.2.1
    norm_map' := T.property.2.2.2 }

variable (V) in
/-- The strong operator topology on `UnitarySOT V` agrees with that of `UnitaryOp V`. -/
noncomputable def unitarySOTHomeomorph : UnitarySOT V ≃ₜ UnitaryOp V where
  toFun := toUnitaryOp
  invFun := ofUnitaryOp
  left_inv _ := DFunLike.ext _ _ fun _ => rfl
  right_inv _ := rfl
  continuous_toFun := continuous_coe.subtype_mk _
  continuous_invFun := continuous_induced_rng.2 continuous_subtypeVal

/-- The identification with `UnitaryOp V` does not change the underlying map. -/
@[simp] theorem unitarySOTHomeomorph_apply_val (T : UnitarySOT V) :
    (unitarySOTHomeomorph V T).val = ⇑T := rfl

end UnitarySOT

end TopologyByExample.OpenProblems.Solutions.IsometryGroups
