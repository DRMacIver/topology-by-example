/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Constructions
public import TopologyByExample.Theorems.ConnectedNeighbourhoodLocus

/-!
# Product charts for moving subspaces

A jointly continuous family of ambient homeomorphisms with
jointly continuous inverses gives product charts for any moving
subspaces. We keep the parameter as the first coordinate, so
the same ambient motion can be used for several nested graphs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {P X : Type*} [TopologicalSpace P] [TopologicalSpace X]

/-- An ambient motion carrying a reference subspace to the fibres
of a relation. -/
structure MovesFibres (G : Set (P × X)) (D : Set P) (S : Set X) (H : P → X ≃ₜ X) : Prop where
  /-- Continuous forward evaluation. -/
  continuousOn : ContinuousOn (fun p : P × X ↦ H p.1 p.2) (D ×ˢ univ)
  /-- Continuous inverse evaluation. -/
  continuousOn_symm : ContinuousOn (fun p : P × X ↦ (H p.1).symm p.2) (D ×ˢ univ)
  /-- The moving subspace is exactly the indicated fibre. -/
  mem : ∀ b ∈ D, ∀ z, (b, H b z) ∈ G ↔ z ∈ S

namespace MovesFibres

variable {G : Set (P × X)} {D : Set P} {S : Set X} {H : P → X ≃ₜ X}

/-- The product chart associated with a motion of subspaces. -/
noncomputable def homeomorph (h : MovesFibres G D S H) :
    (D × S) ≃ₜ (Prod.fst ⁻¹' D ∩ G : Set (P × X)) where
  toFun p := ⟨(p.1.val, H p.1.val p.2.val), p.1.property, (h.mem _ p.1.property _).mpr p.2.property⟩
  invFun p := (⟨p.val.1, p.property.1⟩, ⟨(H p.val.1).symm p.val.2, by
    apply (h.mem p.val.1 p.property.1 _).mp
    rw [Homeomorph.apply_symm_apply]
    exact p.property.2⟩)
  left_inv := by intro p; simp
  right_inv := by intro p; simp
  continuous_toFun := by
    have hp : Continuous (fun p : D × S ↦ p.1.val) := continuous_subtypeVal.comp continuous_fst
    have hq : Continuous (fun p : D × S ↦ p.2.val) := continuous_subtypeVal.comp continuous_snd
    exact (hp.prodMk (h.continuousOn.comp_continuous (hp.prodMk hq)
      (fun p ↦ ⟨p.1.property, mem_univ _⟩))).subtype_mk _
  continuous_invFun := by
    exact (continuous_subtypeVal.fst.subtype_mk _).prodMk
      ((h.continuousOn_symm.comp_continuous continuous_subtypeVal
        (fun p ↦ ⟨p.property.1, mem_univ _⟩)).subtype_mk _)

/-- Over an open parameter set, the inclusion of a chart is open. -/
theorem isOpenEmbedding (h : MovesFibres G D S H) (ho : IsOpen D) :
    IsOpenEmbedding (fun p : D × S ↦ (⟨(p.1.val, H p.1.val p.2.val),
      (h.mem _ p.1.property _).mpr p.2.property⟩ : G)) := by
  have hs : Prod.fst ⁻¹' D ∩ G ⊆ G := inter_subset_right
  have hi : IsOpenEmbedding (inclusion hs) := by
    apply IsOpenEmbedding.inclusion
    have he : (Subtype.val : G → P × X) ⁻¹' G = univ :=
      eq_univ_of_forall fun p ↦ p.property
    rw [preimage_inter, he, inter_univ]
    exact (ho.preimage continuous_fst).preimage continuous_subtypeVal
  exact hi.comp h.homeomorph.isOpenEmbedding

/-- In a chart with locally connected parameter set, the existence
of a connected neighbourhood basis at any point is equivalent to
the corresponding condition in the reference fibre. -/
theorem hasConnectedBasisAt_iff (h : MovesFibres G D S H) (ho : IsOpen D)
    [LocallyConnectedSpace D] (b : D) (z : S) :
    HasConnectedBasisAt (⟨(b.val, H b.val z.val), (h.mem _ b.property _).mpr z.property⟩ : G) ↔
      HasConnectedBasisAt z := by
  exact (hasConnectedBasisAt_iff_of_isOpenEmbedding (x := (b, z))
    (h.isOpenEmbedding ho)).trans (hasConnectedBasisAt_prod_iff.trans
      (and_iff_right (locallyConnectedSpace_iff_hasConnectedBasisAt.mp inferInstance b)))

end MovesFibres


/-- Changing the relation outside the parameter domain does not
affect its motion over that domain. -/
theorem MovesFibres.congr {G G' : Set (P × X)} {D : Set P} {S : Set X} {H : P → X ≃ₜ X}
    (h : MovesFibres G D S H) (hG : ∀ b ∈ D, ∀ z, (b, z) ∈ G' ↔ (b, z) ∈ G) :
    MovesFibres G' D S H :=
  ⟨h.continuousOn, h.continuousOn_symm, fun b hb z ↦
    (hG b hb _).trans (h.mem b hb z)⟩

/-- When the chart is based at a parameter where the motion is
the identity, the test uses the original point of the fibre. -/
theorem MovesFibres.hasConnectedBasisAt_base_iff
    {G : Set (P × X)} {D : Set P} {S : Set X} {H : P → X ≃ₜ X}
    (h : MovesFibres G D S H) (ho : IsOpen D) [LocallyConnectedSpace D]
    (p : G) (hp : p.val.1 ∈ D) (he : ∀ z, H p.val.1 z = z) (hz : p.val.2 ∈ S) :
    HasConnectedBasisAt p ↔ HasConnectedBasisAt (⟨p.val.2, hz⟩ : S) := by
  have eq : (⟨(p.val.1, H p.val.1 p.val.2), (h.mem _ hp _).mpr hz⟩ : G) = p :=
    Subtype.ext (Prod.ext rfl (he _))
  exact (congrArg HasConnectedBasisAt eq.symm).to_iff.trans
    (h.hasConnectedBasisAt_iff ho ⟨p.val.1, hp⟩ ⟨p.val.2, hz⟩)


/-- Restrict a chart to a smaller set of parameters. -/
theorem MovesFibres.mono {G : Set (P × X)} {D E : Set P} {S : Set X} {H : P → X ≃ₜ X}
    (h : MovesFibres G D S H) (he : E ⊆ D) : MovesFibres G E S H :=
  ⟨h.continuousOn.mono (prod_mono he Subset.rfl),
    h.continuousOn_symm.mono (prod_mono he Subset.rfl), fun b hb ↦ h.mem b (he hb)⟩

end TopologyByExample
