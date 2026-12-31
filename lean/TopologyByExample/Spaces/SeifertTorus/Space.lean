/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Cover
public import TopologyByExample.Spaces.SeifertTorus.Monodromy
public import TopologyByExample.Spaces.SeifertOrder.Manifold
public import TopologyByExample.Theorems.CWTorsion
public import Mathlib.Algebra.Group.Equiv.Opposite

/-!
# A six-torus bundle over the eighty-vertex order complex

The group of the base acts by permuting seven coordinates. Quotient the
product of the universal cover of the base with the real zero-sum
hyperplane by this action and the integer zero-sum translations.
The contractible covering product identifies the fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SeifertTorus

open FinitePoset.SmallOrders CWComplexes TwistedTorus

/-- A basepoint of the eighty-vertex order complex. -/
def base : Seifert.Space := Classical.choice Seifert.pathConnected.nonempty

/-- The opposite group acts on based paths by prepending loops. -/
abbrev BaseGroup := (FundamentalGroup Seifert.Space base)ᵐᵒᵖ

/-- The presentation in the convention for left deck actions. -/
def presentation : BaseGroup ≃* Seifert.braid.Group :=
  (MulEquiv.inv' _).symm.trans (Seifert.fundamentalGroup base)

/-- Monodromy on the seven coordinates. -/
def action : BaseGroup →* Equiv.Perm (Fin 7) := monodromy.comp presentation.toMonoidHom

theorem action_cycle (i : Fin 7) : action (presentation.symm Seifert.a) i = i + 1 := by
  change monodromy (presentation _) i = _
  rw [MulEquiv.apply_symm_apply, monodromy_a]
  rfl

/-- A deck transformation interchanging the two distinguished coordinates. -/
def interchange : BaseGroup := presentation.symm (Seifert.a ^ 2 * Seifert.b)

theorem action_swap :
    action interchange 0 = 0 ∧ action interchange 1 = 2 ∧ action interchange 2 = 1 := by
  simp only [action, interchange, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom,
    MulEquiv.apply_symm_apply]
  exact monodromy_swap

/-- The orbit space of the affine action. -/
abbrev Space := Bundle action (PathCover base)

/-- The class of the constant path with zero fibre coordinate. -/
def origin : Space := q action (⟨base, .refl base⟩, 0)

attribute [local instance] Seifert.cw Seifert.pathConnected Seifert.compact Seifert.aspherical

/-- The universal covering of the base. -/
theorem baseCover :
    IsQuotientCoveringMap (PathCover.proj (x := base)) BaseGroup := by
  have := cw_locallyPathConnected (X := Seifert.Space)
  exact PathCover.quotientCover cw_compact_semilocallySimple

/-- The quotient map is a regular covering by the split extension. -/
theorem bundleCover :
    IsQuotientCoveringMap (q action (U := PathCover base)) (Deck action) :=
  cover action baseCover

theorem upstairs : ContractibleSpace (PathCover base × Plane (Fin 7)) := by
  have := contractible_pathCover base
  infer_instance

/-- The product cover is contractible, so its deck group computes the fundamental group. -/
def fundamental : Deck action ≃* FundamentalGroup Space origin := by
  have := upstairs
  exact ((bundleCover.fundamentalGroupEquiv (x := origin) ⟨(⟨base, .refl base⟩, 0), rfl⟩).trans
    (MulEquiv.inv' _).symm).symm

theorem pathConnected : PathConnectedSpace Space := by
  have := upstairs
  exact bundleCover.surjective.pathConnectedSpace bundleCover.continuous

theorem aspherical : AsphericalSpace Space := by
  have := upstairs
  have := contractible_aspherical (X := PathCover base × Plane (Fin 7))
  exact isCoveringMap_aspherical_of_aspherical bundleCover.isCoveringMap bundleCover.surjective

end TopologyByExample.SeifertTorus
