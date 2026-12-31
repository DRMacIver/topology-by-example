/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OstaszewskiFan
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.StabilizerTransfers
import TopologyByExample.Theorems.TinyBundle055
import TopologyByExample.Theorems.UniformConeHeights

/-!
# Changing heights in a compact fan

The homeomorphisms of the half-open interval act faithfully on the
cylinder and extend to the fan by fixing its apex. Each height can
be held fixed during a nontrivial change.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open HomeoGroups _root_.OnePoint

variable {X : Type*} [TopologicalSpace X] [Nonempty X]

/-- Stabilizers remain nontrivial after adding a point at infinity.
Use any nonidentity extension at infinity itself. -/
theorem onePoint_stabilizers
    (h : ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) (p : OnePoint X) :
    ∃ e : OnePoint X ≃ₜ OnePoint X, e p = p ∧ e ≠ Homeomorph.refl _ := by
  have lift (e : X ≃ₜ X) (he : e ≠ Homeomorph.refl _) :
      e.onePointCongr ≠ Homeomorph.refl _ := by
    intro he'
    exact he (Homeomorph.ext fun x ↦ OnePoint.coe_injective (DFunLike.congr_fun he' ↑x))
  cases p with
  | infty =>
    obtain ⟨e, -, he⟩ := h (Classical.arbitrary X)
    exact ⟨_, rfl, lift e he⟩
  | coe x =>
    obtain ⟨e, hx, he⟩ := h x
    exact ⟨_, congrArg OnePoint.some hx, lift e he⟩

private noncomputable def reverseHeight : Height ≃ₜ Ico (0 : ℝ) 1 where
  toFun t := ⟨1 - t.val, sub_nonneg.mpr t.property.2, sub_lt_self _ t.property.1⟩
  invFun t := ⟨1 - t.val, sub_pos.mpr t.property.2, sub_le_self _ t.property.1⟩
  left_inv _ := Subtype.ext (sub_sub_cancel _ _)
  right_inv _ := Subtype.ext (sub_sub_cancel _ _)
  continuous_toFun := (continuous_const.sub continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_const.sub continuous_subtypeVal).subtype_mk _

private theorem height_stabilizers (r : Height) :
    ∃ e : Height ≃ₜ Height, e r = r ∧ e ≠ Homeomorph.refl _ := by
  let s : Height := ⟨r.val / 2, half_pos r.property.1,
    (half_lt_self r.property.1).le.trans r.property.2⟩
  refine ⟨(UniformCone.lowering r).toHomeomorph, UniformCone.lowering_eq le_rfl, ?_⟩
  intro he
  exact (UniformCone.lowering_lt (show s < r from half_lt_self r.property.1)).ne
    (DFunLike.congr_fun he s)

private theorem hasHeight : Nonempty Height := ⟨⟨1, zero_lt_one, le_rfl⟩⟩

/-- Every point is fixed by a nontrivial simultaneous change of heights. -/
theorem stabilizers (z : Fan X) :
    ∃ e : Fan X ≃ₜ Fan X, e z = z ∧ e ≠ Homeomorph.refl _ := by
  have : Nonempty Height := hasHeight
  exact onePoint_stabilizers (prod_stabilizer_right height_stabilizers) z

/-- The group of height changes is already uncountable. -/
theorem uncountable_group : ¬CountableHomeomorphismGroup (Fan X) := by
  intro h
  have : Nonempty Height := hasHeight
  have := (onePointExtension (X × Height)).countableGroup h
  exact halfOpenInterval_not_countableHomeo
    ((Homeomorph.countableHomeomorphismGroup_iff reverseHeight).mp
      (prod_countableHomeo_reflects (X := X)).2)

/-- The actions on heights include noncommuting pairs. -/
theorem not_abelian : ¬AbelianHomeomorphismGroup (Fan X) := by
  intro h
  have : Nonempty Height := hasHeight
  have := (onePointExtension (X × Height)).abelian h
  exact halfOpenInterval_not_abelian
    ((Homeomorph.abelianHomeomorphismGroup_iff reverseHeight).mp
      (prod_abelian_reflects (X := X)).2)

/-- The actions on heights include elements of infinite order. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup (Fan X) := by
  intro h
  have : Nonempty Height := hasHeight
  have := (onePointExtension (X × Height)).torsion h
  exact halfOpenInterval_not_torsion
    ((Homeomorph.torsionHomeomorphismGroup_iff reverseHeight).mp
      (prod_torsion_reflects (X := X)).2)

end TopologyByExample.OstaszewskiFan
