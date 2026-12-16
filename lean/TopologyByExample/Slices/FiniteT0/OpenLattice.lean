/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Birkhoff
public import Mathlib.Order.Hom.BoundedLattice
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Sets.Opens

/-!
# Recovering continuous maps from finite lattices of opens

Use lower sets of the opposite order so that inclusion, join and meet agree with
inclusion, union and intersection of opens. For each point in the source, the
least open whose image under a given bounded lattice homomorphism contains the
point is join-irreducible, hence principal. Its generator is the required image.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.OpenLattice

open TopologicalSpace

variable {X Y : Type*} [PartialOrder X] [PartialOrder Y]

/-- Opens in the upper-set convention, represented as lower sets of the opposite order. -/
def opensIso (X : Type*) [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X] :
    Opens X ≃o LowerSet Xᵒᵈ where
  toFun U := ⟨U.carrier, fun _ _ h ↦ (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp U.isOpen) h⟩
  invFun U := ⟨U.carrier, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (fun _ _ h ↦ U.lower h)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := Iff.rfl

private theorem point [Finite Y] (h : BoundedLatticeHom (LowerSet Y) (LowerSet X)) (x : X) :
    ∃ y : Y, ∀ U : LowerSet Y, x ∈ h U ↔ y ∈ U := by
  let : Finite (LowerSet Y) := Finite.of_injective
    (fun U : LowerSet Y ↦ (U : Set Y)) SetLike.coe_injective
  let S := {U : LowerSet Y | x ∈ h U}
  have ht : (⊤ : LowerSet Y) ∈ S := by
    change x ∈ h ⊤
    rw [map_top]
    trivial
  obtain ⟨U, hu, least⟩ := S.toFinite.exists_minimal ⟨_, ht⟩
  have minU (V : LowerSet Y) (hv : x ∈ h V) : U ≤ V := by
    have hmem : U ⊓ V ∈ S := by
      change x ∈ h (U ⊓ V)
      rw [map_inf]
      exact ⟨hu, hv⟩
    exact (least hmem inf_le_left).trans inf_le_right
  have hirr : SupIrred U := by
    refine ⟨fun hmin ↦ ?_, fun A B hab ↦ ?_⟩
    · have hbot : x ∈ h ⊥ := hmin.eq_bot ▸ (show x ∈ h U from hu)
      rw [map_bot] at hbot
      exact hbot
    · have hx : x ∈ h (A ⊔ B) := hab.symm ▸ (show x ∈ h U from hu)
      rw [map_sup] at hx
      exact Or.imp (fun ha ↦ le_antisymm (le_sup_left.trans_eq hab) (minU A ha))
        (fun hb ↦ le_antisymm (le_sup_right.trans_eq hab) (minU B hb)) hx
  obtain ⟨y, hy⟩ := LowerSet.supIrred_iff_of_finite.mp hirr
  refine ⟨y, fun V ↦ ?_⟩
  rw [← LowerSet.Iic_le (a := y), hy]
  exact ⟨minU V, fun hUV ↦ (OrderHomClass.mono h hUV) hu⟩

/-- Every bounded lattice homomorphism of finite open lattices is inverse image
along a unique continuous map. Only the target needs to be finite. -/
theorem existsUnique_continuous [TopologicalSpace X] [Topology.IsUpperSet X]
    [TopologicalSpace Y] [Topology.IsUpperSet Y] [T0Space Y] [Finite Y]
    (h : BoundedLatticeHom (Opens Y) (Opens X)) :
    ∃! f : C(X, Y), ∀ U : Opens Y, h U = Opens.comap f U := by
  let e : BoundedLatticeHom (Opens X) (LowerSet Xᵒᵈ) := opensIso X
  let d : BoundedLatticeHom (LowerSet Yᵒᵈ) (Opens Y) := (opensIso Y).symm
  let k := e.comp (h.comp d)
  choose g hg using point k
  have mem (x : X) (U : Opens Y) : x ∈ h U ↔ (g (OrderDual.toDual x) : Yᵒᵈ) ∈
      opensIso Y U := hg (OrderDual.toDual x) (opensIso Y U)
  let f := fun x ↦ OrderDual.ofDual (g (OrderDual.toDual x))
  have cf : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ ?_
    have he : f ⁻¹' U = (h ⟨U, hu⟩).carrier := Set.ext fun x ↦ (mem x ⟨U, hu⟩).symm
    rw [he]
    exact (h ⟨U, hu⟩).isOpen
  let F : C(X, Y) := ⟨f, cf⟩
  have hf (U : Opens Y) : h U = Opens.comap F U := SetLike.ext fun x ↦ mem x U
  refine ⟨F, hf, fun b hb ↦ Opens.comap_injective ?_⟩
  ext U : 1
  exact (hb U).symm.trans (hf U)

end TopologyByExample.FinitePoset.OpenLattice
