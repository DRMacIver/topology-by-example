/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.RegularOpenMaps
import Mathlib.Tactic.TypeStar

/-!
# Clopen and regular open algebras of a product

Clopen sets are determined by sections on a dense set. For regular
open sets, record the regularized projections of the portions over
a π-base of the second factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal Topology TopologicalSpace Function

namespace TopologyByExample.Cardinals

universe u

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]

private theorem section_bound (S D : Type u) (A : Cardinal.{u}) {κ : Cardinal.{u}}
    (hc : ℵ₀ ≤ κ) (hm : #D ≤ κ) (hs : #S ≤ A) (ha : ℵ₀ ≤ A) :
    max ℵ₀ #(D → S) ≤ A ^ κ := by
  refine max_le (ha.trans (self_le_power A (one_le_aleph0.trans hc))) ?_
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hs).trans (power_le_power_left (aleph0_pos.trans_le ha).ne' hm)

/-- A dense family of horizontal sections determines every clopen set. -/
theorem clopenCount_prod_le :
    clopenCount (X × Y) ≤ clopenCount X ^ density Y := by
  obtain ⟨D, hd, hm⟩ := exists_dense_mk_le_density Y
  let p : {U : Set (X × Y) | IsClopen U} → D → {V : Set X | IsClopen V} :=
    fun U y ↦ ⟨(fun x ↦ (x, y.val)) ⁻¹' U.val,
      IsClopen.preimage U.property (continuous_id.prodMk continuous_const)⟩
  have mono (U V : {U : Set (X × Y) | IsClopen U}) (h : p U = p V) : U.val ⊆ V.val := by
    rintro ⟨x, y⟩ hy
    let f : Y → X × Y := fun z ↦ (x, z)
    have hf : Continuous f := continuous_const.prodMk continuous_id
    have hs : f ⁻¹' U.val ∩ D ⊆ f ⁻¹' V.val := by
      rintro z ⟨hu, hz⟩
      have hx : x ∈ (p U ⟨z, hz⟩).val := hu
      rw [h] at hx
      exact hx
    have hsub := closure_minimal hs (IsClopen.isClosed V.property |>.preimage hf)
    apply hsub
    exact hd.open_subset_closure_inter (IsClopen.isOpen U.property |>.preimage hf) hy
  have hi : Injective p := fun U V he ↦
    Subtype.ext (subset_antisymm (mono U V he) (mono V U he.symm))
  exact (max_le_max le_rfl (mk_le_of_injective hi)).trans
    (section_bound _ _ _ (aleph0_le_density Y) hm (le_max_right _ _) (aleph0_le_clopenCount X))

private def projStrip (U : Set (X × Y)) (V : Set Y) : Set X :=
  Prod.fst '' (U ∩ Prod.snd ⁻¹' V)

private theorem projection_test {B : Set (Set Y)} (hb : IsPiBase B)
    {U V : Set (X × Y)} (hu : IsRegularOpen U) (hv : IsRegularOpen V)
    (he : ∀ b ∈ B, interior (closure (projStrip X Y U b)) ⊆
      interior (closure (projStrip X Y V b))) : U ⊆ V := by
  refine (interior_maximal ?_ hu.isOpen).trans hv.le
  rintro ⟨x, y⟩ hxy
  apply mem_closure_iff.mpr
  intro W hw hm
  obtain ⟨A, C, ha, hc, hx, hy, hs⟩ := isOpen_prod_iff.mp
    (hu.isOpen.inter hw) x y ⟨hxy, hm⟩
  obtain ⟨b, hbB, hbc⟩ := hb.2 C hc ⟨y, hy⟩
  obtain ⟨w, hw⟩ := (hb.1 b hbB).2
  have hA : A ⊆ projStrip X Y U b :=
    fun z hz ↦ ⟨(z, w), ⟨(hs ⟨hz, hbc hw⟩).1, hw⟩, rfl⟩
  have hm : x ∈ closure (projStrip X Y V b) :=
    interior_subset (he b hbB (interior_maximal (hA.trans subset_closure) ha hx))
  obtain ⟨_, hz, ⟨z, t⟩, ⟨hzt, ht⟩, rfl⟩ := mem_closure_iff.mp hm _ ha hx
  exact ⟨(z, t), (hs ⟨hz, hbc ht⟩).2, hzt⟩

/-- A π-base on the second factor controls the regular open count. -/
theorem regularOpenCount_prod_le :
    regularOpenCount (X × Y) ≤ regularOpenCount X ^ piWeight Y := by
  obtain ⟨B, hb, hm⟩ := exists_piBase_mk_le_piWeight Y
  let p : {U : Set (X × Y) | IsRegularOpen U} → B → {V : Set X | IsRegularOpen V} :=
    fun U b ↦ ⟨interior (closure (projStrip X Y U.val b.val)), isRegularOpen_interior_closure _⟩
  have mono (U V : {U : Set (X × Y) | IsRegularOpen U}) (he : p U = p V) : U.val ⊆ V.val :=
    projection_test X Y hb U.property V.property fun b h ↦
      (congrArg Subtype.val (congrFun he ⟨b, h⟩)).le
  have hi : Injective p := fun U V he ↦
    Subtype.ext (subset_antisymm (mono U V he) (mono V U he.symm))
  exact (max_le_max le_rfl (mk_le_of_injective hi)).trans
    (section_bound _ _ _ (aleph0_le_piWeight Y) hm (le_max_right _ _)
      (aleph0_le_regularOpenCount X))

end TopologyByExample.Cardinals
