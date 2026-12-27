/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.BoundedAction
public import TopologyByExample.Theorems.Banach.Rosenthal.Semidirect

/-!
# Affine groups from uniformly bounded actions

The affine semidirect product carries the product topology. The
translation component of a left difference is the difference of
the two vectors, acted on by an inverse transformation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open SemidirectProduct TopologicalSpace
open scoped TopologyByExample.Banach.Semidirect

namespace TopologyByExample.Banach.UniformlyBoundedAction

variable {G K : Type*} [Group G] [NormedAddCommGroup K] [NormedSpace ℝ K]
  (π : UniformlyBoundedAction G K)

/-- The underlying action by group automorphisms. -/
def toMulAut : G →* MulAut (Multiplicative K) where
  toFun g :=
    { toFun x := .ofAdd (π.act g x.toAdd)
      invFun x := .ofAdd ((π.act g).symm x.toAdd)
      left_inv x := congrArg Multiplicative.ofAdd ((π.act g).symm_apply_apply x.toAdd)
      right_inv x := congrArg Multiplicative.ofAdd ((π.act g).apply_symm_apply x.toAdd)
      map_mul' x y := congrArg Multiplicative.ofAdd (map_add (π.act g) x.toAdd y.toAdd) }
  map_one' := by
    apply MulEquiv.ext
    intro x
    change Multiplicative.ofAdd (π.act 1 x.toAdd) = _
    rw [map_one, one_apply_eq_self]
    rfl
  map_mul' g h := by
    apply MulEquiv.ext
    intro x
    change Multiplicative.ofAdd (π.act (g * h) x.toAdd) = _
    rw [map_mul, mul_apply_eq_comp]
    rfl

/-- The affine group attached to an action. -/
abbrev AffineGroup := Multiplicative K ⋊[π.toMulAut] G

/-- Inclusion of the normal subgroup of translations. -/
def translation (x : K) : π.AffineGroup := inl (.ofAdd x)

theorem translation_add (x y : K) :
    π.translation (x + y) = π.translation x * π.translation y :=
  map_mul (inl : Multiplicative K →* π.AffineGroup) (.ofAdd x) (.ofAdd y)

theorem inr_translation (g : G) (x : K) :
    inr g * π.translation x = π.translation (π.act g x) * inr g := by
  change inr g * π.translation x =
    (inl (π.toMulAut g (.ofAdd x)) : π.AffineGroup) * inr g
  rw [inl_aut, map_inv, mul_assoc, inv_mul_cancel, mul_one]
  rfl

theorem left_inv_mul (x y : π.AffineGroup) :
    (x⁻¹ * y).left.toAdd = π.act x.right⁻¹ (y.left.toAdd - x.left.toAdd) := by
  change π.act x.right⁻¹ (-x.left.toAdd) + π.act x.right⁻¹ y.left.toAdd = _
  rw [← map_add, neg_add_eq_sub]

variable [TopologicalSpace G]

theorem continuous_translation : Continuous π.translation :=
  Semidirect.continuous_inl (ρ := π.toMulAut)

theorem continuous_left : Continuous fun x : π.AffineGroup ↦ x.left.toAdd :=
  continuous_fst.comp (Semidirect.coordinates (ρ := π.toMulAut)).continuous

theorem continuous_right : Continuous fun x : π.AffineGroup ↦ x.right :=
  continuous_snd.comp Semidirect.coordinates.continuous

/-- Joint continuity of the action makes the affine group topological. -/
theorem isTopologicalGroup_affineGroup [IsTopologicalGroup G]
    (h : Continuous fun a : G × K ↦ π.act a.1 a.2) : IsTopologicalGroup π.AffineGroup :=
  Semidirect.isTopologicalGroup h

/-- The product topology is metrizable if the acting group is. -/
theorem metrizableSpace_affineGroup [MetrizableSpace G] : MetrizableSpace π.AffineGroup :=
  Semidirect.coordinates.isEmbedding.metrizableSpace

end TopologyByExample.Banach.UniformlyBoundedAction
