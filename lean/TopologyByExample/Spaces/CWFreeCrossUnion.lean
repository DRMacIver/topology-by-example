/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart12
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.CWCompact1D

/-!
# Aspherical unions inside products

For open subspaces A of X and B of Y consider the pairs (x,y) with x in A
or y in B. The inclusions of the two rectangles and their intersection are
injective on fundamental groups if the original two inclusions are. It suffices
to check this in the ambient product, where homotopies split by coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.AsphericalUnion

open Wedge Wedge.IsOpenWedge CWComplexes

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {A S : Set X} {B : Set Y}

/-- The whole space includes by a homeomorphism. -/
theorem piOneInjective_univ : PiOneInjective (univ : Set X) := by
  intro s f g h
  exact homotopic_of_mapGenLoop_homotopic (incl _) (Homeomorph.Set.univ X).symm.toContinuousMap
    (fun _ ↦ rfl) h

/-- Project a homotopy in the ambient product to each factor. -/
theorem PiOneInjective.prod (ha : PiOneInjective A) (hb : PiOneInjective B) :
    PiOneInjective (A ×ˢ B) := by
  intro s f g h
  let a : C(↥(A ×ˢ B), A) := ⟨fun x ↦ ⟨x.val.1, x.property.1⟩,
    continuous_subtypeVal.fst.subtype_mk _⟩
  let b : C(↥(A ×ˢ B), B) := ⟨fun x ↦ ⟨x.val.2, x.property.2⟩,
    continuous_subtypeVal.snd.subtype_mk _⟩
  obtain ⟨F⟩ := ha (a s) (mapGenLoop a f) (mapGenLoop a g)
    (mapGenLoop_homotopic (A := X × Y) ⟨Prod.fst, continuous_fst⟩ h)
  obtain ⟨G⟩ := hb (b s) (mapGenLoop b f) (mapGenLoop b g)
    (mapGenLoop_homotopic (A := X × Y) ⟨Prod.snd, continuous_snd⟩ h)
  let e := (Homeomorph.Set.prod A B).symm
  exact ⟨{
    toContinuousMap := ⟨fun t ↦ e (F t, G t), e.continuous.comp (F.continuous.prodMk G.continuous)⟩
    map_zero_left := fun t ↦ congrArg e (congrArg₂ Prod.mk (F.apply_zero t) (G.apply_zero t))
    map_one_left := fun t ↦ congrArg e (congrArg₂ Prod.mk (F.apply_one t) (G.apply_one t))
    prop' := fun z t ht ↦ congrArg e (congrArg₂ Prod.mk (F.eq_fst z ht) (G.eq_fst z ht)) }⟩

/-- View a subspace inside a larger subspace. -/
def nested (h : A ⊆ S) : (Subtype.val ⁻¹' A : Set S) ≃ₜ A where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- Injectivity in the ambient space implies injectivity within a subspace. -/
theorem PiOneInjective.within (ha : PiOneInjective A) (h : A ⊆ S) :
    PiOneInjective (Subtype.val ⁻¹' A : Set S) := by
  intro s f g he
  let e := nested h
  apply homotopic_of_mapGenLoop_homotopic e.toContinuousMap e.symm.toContinuousMap
    e.symm_apply_apply
  exact ha (e s) _ _ (mapGenLoop_homotopic (incl S) he)

/-- The union of two open aspherical subspaces inside a finite space is aspherical
if their intersection is aspherical and all three inclusions in the ambient
space are injective on fundamental groups. -/
theorem aspherical_union [Finite X] [T0Space X] {D : Set X}
    (ha : IsOpen A) (hd : IsOpen D) (hc : IsPathConnected (A ∪ D))
    (aa : AsphericalSpace A) (ad : AsphericalSpace D) (ai : AsphericalSpace (A ∩ D : Set X))
    (ia : PiOneInjective A) (id : PiOneInjective D) (ii : PiOneInjective (A ∩ D)) :
    AsphericalSpace (A ∪ D : Set X) := by
  let T := A ∪ D
  have : PathConnectedSpace T := isPathConnected_iff_pathConnectedSpace.mp hc
  have lift {E : Set X} (he : E ⊆ T) (h : AsphericalSpace E) :
      AsphericalSpace (Subtype.val ⁻¹' E : Set T) :=
    (asphericalSpace_iff_of_homotopyEquiv (nested he).toHomotopyEquiv).mpr h
  have hi : A ∩ D ⊆ T := inter_subset_left.trans subset_union_left
  have := lift subset_union_left aa
  have := lift subset_union_right ad
  have : AsphericalSpace ((Subtype.val ⁻¹' A ∩ Subtype.val ⁻¹' D) : Set T) := lift hi ai
  exact asphericalSpace_finite (ha.preimage continuous_subtypeVal)
    (hd.preimage continuous_subtypeVal) (Set.eq_univ_of_forall fun x ↦ x.property)
    (ia.within subset_union_left) (id.within subset_union_right) (ii.within hi)

private theorem rectangle [Nonempty A] [Nonempty B]
    (ha : AsphericalSpace A) (hb : AsphericalSpace B) : AsphericalSpace (A ×ˢ B : Set (X × Y)) :=
  (asphericalSpace_iff_of_homotopyEquiv (Homeomorph.Set.prod A B).toHomotopyEquiv).mpr
    (prod_aspherical_iff.mpr ⟨ha, hb⟩)

private theorem whole (Z : Type*) [TopologicalSpace Z] [AsphericalSpace Z] :
      AsphericalSpace (univ : Set Z) :=
    (asphericalSpace_iff_of_homotopyEquiv (Homeomorph.Set.univ Z).toHomotopyEquiv).mpr
      inferInstance

/-- The part of a product where at least one coordinate belongs to a specified
open aspherical subspace with injective fundamental group. -/
theorem aspherical_cross [Finite X] [Finite Y] [T0Space X] [T0Space Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] [AsphericalSpace X] [AsphericalSpace Y]
    (oa : IsOpen A) (ob : IsOpen B) (ca : IsPathConnected A) (cb : IsPathConnected B)
    (aa : AsphericalSpace A) (ab : AsphericalSpace B)
    (ia : PiOneInjective A) (ib : PiOneInjective B) :
    AsphericalSpace (A ×ˢ (univ : Set Y) ∪ (univ : Set X) ×ˢ B : Set (X × Y)) := by
  have : Nonempty A := ca.nonempty.to_subtype
  have : Nonempty B := cb.nonempty.to_subtype
  have eq : A ×ˢ (univ : Set Y) ∩ (univ : Set X) ×ˢ B = A ×ˢ B := by
    rw [prod_inter_prod, inter_univ, univ_inter]
  refine aspherical_union (oa.prod isOpen_univ) (isOpen_univ.prod ob) ?_
    (rectangle aa (whole Y)) (rectangle (whole X) ab) ?_
    (ia.prod piOneInjective_univ) (piOneInjective_univ.prod ib) ?_
  · apply (ca.prod isPathConnected_univ).union (isPathConnected_univ.prod cb)
    rw [eq]
    exact ca.nonempty.prod cb.nonempty
  · rw [eq]
    exact rectangle aa ab
  · rw [eq]
    exact ia.prod ib

end TopologyByExample.AsphericalUnion
