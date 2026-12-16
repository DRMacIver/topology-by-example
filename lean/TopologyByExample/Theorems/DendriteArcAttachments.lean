/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.Dendrites
public import TopologyByExample.Theorems.IndecomposableContinua

/-!
# `TopologyByExample.Theorems.DendriteArcAttachments`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ConnectedClosedWedges
section _Consolidated_001

/-!
# Hereditary unicoherence of closed one-point unions

A closed two-piece cover with at most one common point cuts every connected
set into connected pieces. If both pieces are hereditarily unicoherent, so is
their union. These results apply to actual arc attachments, including the
degenerate starting dendrite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X]

/-- Connected sets have connected traces on a closed cover meeting in at most one point. -/
theorem isPreconnected_inter_closed_piece {A B S : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hcover : A ∪ B = univ)
    (hAB : (A ∩ B).Subsingleton) (hS : IsPreconnected S) : IsPreconnected (S ∩ A) := by
  let : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  have hpre : IsPreconnected ((Subtype.val : S → X) ⁻¹' A) := by
    apply isPreconnected_left_of_closed_cover (hA.preimage continuous_subtypeVal)
      (hB.preimage continuous_subtypeVal)
    · rw [← preimage_union, hcover, preimage_univ]
    · apply Set.Subsingleton.isPreconnected
      intro x hx y hy
      exact Subtype.ext (hAB hx hy)
  have him := hpre.image Subtype.val continuous_subtypeVal.continuousOn
  simpa only [image_preimage_eq_inter_range, Subtype.range_val, inter_comm] using him

/-- A connected set meeting both pieces of a closed cover meets their intersection. -/
theorem nonempty_inter_closed_pieces {A B S : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hcover : A ∪ B = univ)
    (hS : IsPreconnected S) (hSA : (S ∩ A).Nonempty) (hSB : (S ∩ B).Nonempty) :
    (S ∩ (A ∩ B)).Nonempty :=
  isPreconnected_closed_iff.mp hS A B hA hB (by rw [hcover]; exact subset_univ S) hSA hSB

/-- Hereditary unicoherence can be used on subsets of the range of a closed embedding. -/
theorem isPreconnected_inter_in_closedEmbedding {Y : Type*} [TopologicalSpace Y]
    {f : Y → X} (hf : IsClosedEmbedding f) (hY : HereditarilyUnicoherentSpace Y)
    {S T : Set X} (hS : IsCompact S) (hSc : IsPreconnected S)
    (hT : IsCompact T) (hTc : IsPreconnected T)
    (hSf : S ⊆ range f) (hTf : T ⊆ range f) : IsPreconnected (S ∩ T) := by
  have hSpre : IsPreconnected (f ⁻¹' S) := hf.isInducing.isPreconnected_image.mp (by
    rwa [image_preimage_eq_of_subset hSf])
  have hTpre : IsPreconnected (f ⁻¹' T) := hf.isInducing.isPreconnected_image.mp (by
    rwa [image_preimage_eq_of_subset hTf])
  have hi := hY _ _ (hf.isCompact_preimage hS) hSpre (hf.isCompact_preimage hT) hTpre
  have him := hi.image f hf.continuous.continuousOn
  rw [← preimage_inter, image_preimage_eq_of_subset (inter_subset_left.trans hSf)] at him
  exact him

/-- Two closed hereditarily unicoherent pieces meeting in at most one point have HUC union. -/
theorem hereditarilyUnicoherentSpace_closed_cover {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hcover : A ∪ B = univ)
    (hAB : (A ∩ B).Subsingleton)
    (hAH : ∀ S T : Set X, IsCompact S → IsPreconnected S → IsCompact T →
      IsPreconnected T → S ⊆ A → T ⊆ A → IsPreconnected (S ∩ T))
    (hBH : ∀ S T : Set X, IsCompact S → IsPreconnected S → IsCompact T →
      IsPreconnected T → S ⊆ B → T ⊆ B → IsPreconnected (S ∩ T)) :
    HereditarilyUnicoherentSpace X := by
  intro S T hS hSc hT hTc
  have hSA := isPreconnected_inter_closed_piece hA hB hcover hAB hSc
  have hTA := isPreconnected_inter_closed_piece hA hB hcover hAB hTc
  have hcover' : B ∪ A = univ := by rwa [union_comm]
  have hBA : (B ∩ A).Subsingleton := by rwa [inter_comm]
  have hSB := isPreconnected_inter_closed_piece hB hA hcover' hBA hSc
  have hTB := isPreconnected_inter_closed_piece hB hA hcover' hBA hTc
  have hleft : IsPreconnected ((S ∩ T) ∩ A) := by
    have h := hAH _ _ (hS.inter_right hA) hSA (hT.inter_right hA) hTA
      inter_subset_right inter_subset_right
    convert h using 1
    ext x
    simp only [mem_inter_iff]
    tauto
  have hright : IsPreconnected ((S ∩ T) ∩ B) := by
    have h := hBH _ _ (hS.inter_right hB) hSB (hT.inter_right hB) hTB
      inter_subset_right inter_subset_right
    convert h using 1
    ext x
    simp only [mem_inter_iff]
    tauto
  have hunion : (S ∩ T) ∩ A ∪ (S ∩ T) ∩ B = S ∩ T := by
    rw [← inter_union_distrib_left, hcover, inter_univ]
  by_cases hleftne : ((S ∩ T) ∩ A).Nonempty
  · by_cases hrightne : ((S ∩ T) ∩ B).Nonempty
    · obtain ⟨u, hu, huA⟩ := hleftne
      obtain ⟨v, hv, hvB⟩ := hrightne
      obtain ⟨p, hpS, hpAB⟩ := nonempty_inter_closed_pieces hA hB hcover hSc
        ⟨u, hu.1, huA⟩ ⟨v, hv.1, hvB⟩
      obtain ⟨q, hqT, hqAB⟩ := nonempty_inter_closed_pieces hA hB hcover hTc
        ⟨u, hu.2, huA⟩ ⟨v, hv.2, hvB⟩
      have hpT : p ∈ T := hAB hpAB hqAB ▸ hqT
      rw [← hunion]
      exact hleft.union p ⟨⟨hpS, hpT⟩, hpAB.1⟩ ⟨⟨hpS, hpT⟩, hpAB.2⟩ hright
    · rw [not_nonempty_iff_eq_empty.mp hrightne, union_empty] at hunion
      exact hunion ▸ hleft
  · rw [not_nonempty_iff_eq_empty.mp hleftne, empty_union] at hunion
    exact hunion ▸ hright

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.DendriteArcAttachments
section _Consolidated_002

/-!
# Actual attachment of an interval to a dendrite

The carrier is the union of the horizontal copy of a space and the vertical
interval above its chosen attachment point, inside the product with the unit
interval. The first-coordinate map is an actual monotone retraction. Closed
one-point gluing proves that attaching an interval to a dendrite gives a dendrite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.DendriteTheory.ArcAttachment

variable {X : Type*} [TopologicalSpace X] (p : X)

/-- The actual carrier of an interval attached at a prescribed point. -/
def carrier : Set (X × I) := {z | z.2 = 0 ∨ z.1 = p}

/-- The attached space has the topology induced from the product. -/
abbrev Space := carrier p

/-- Include the original space as the horizontal piece. -/
def base : C(X, Space p) :=
  ⟨fun x ↦ ⟨(x, 0), Or.inl rfl⟩, (continuous_id.prodMk continuous_const).subtype_mk _⟩

/-- Parametrize the newly attached interval. -/
def arm : C(I, Space p) :=
  ⟨fun t ↦ ⟨(p, t), Or.inr rfl⟩, (continuous_const.prodMk continuous_id).subtype_mk _⟩

/-- Retract the attachment onto the original space by the first coordinate. -/
def projection : C(Space p, X) := ⟨fun z ↦ z.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- The height coordinate of the attached interval. -/
def height : C(Space p, I) := ⟨fun z ↦ z.val.2, continuous_snd.comp continuous_subtypeVal⟩

/-- The original space is included injectively. -/
theorem injective_base : Function.Injective (base p) :=
  fun _ _ h ↦ congrArg (fun z : Space p ↦ z.val.1) h

/-- The new interval is included injectively. -/
theorem injective_arm : Function.Injective (arm p) :=
  fun _ _ h ↦ congrArg (fun z : Space p ↦ z.val.2) h

/-- The new interval begins at the prescribed point. -/
theorem arm_zero : arm p 0 = base p p := rfl

/-- The projection fixes the original copy pointwise. -/
theorem projection_base (x : X) : projection p (base p x) = x := rfl

/-- The projection collapses the whole new interval to its attachment point. -/
theorem projection_arm (t : I) : projection p (arm p t) = p := rfl

/-- The projection is onto. -/
theorem surjective_projection : Function.Surjective (projection p) :=
  fun x ↦ ⟨base p x, rfl⟩

/-- Every point belongs to the old copy or the new interval. -/
theorem range_base_union_range_arm : range (base p) ∪ range (arm p) = univ := by
  apply eq_univ_of_forall
  intro z
  rcases z.property with ht | hx
  · exact Or.inl ⟨z.val.1, Subtype.ext (Prod.ext rfl ht.symm)⟩
  · exact Or.inr ⟨z.val.2, Subtype.ext (Prod.ext hx.symm rfl)⟩

/-- The old copy and new interval meet only at the attachment point. -/
theorem range_base_inter_range_arm : range (base p) ∩ range (arm p) = {base p p} := by
  ext z
  constructor
  · rintro ⟨⟨x, rfl⟩, t, he⟩
    have hx : p = x := congrArg (fun z : Space p ↦ z.val.1) he
    rw [hx]
    exact mem_singleton _
  · rintro rfl
    exact ⟨mem_range_self p, 0, arm_zero p⟩

/-- The exceptional fibre is the actual new interval. -/
theorem projection_fiber_center : projection p ⁻¹' {p} = range (arm p) := by
  ext z
  constructor
  · intro hz
    exact ⟨z.val.2, Subtype.ext (Prod.ext hz.symm rfl)⟩
  · rintro ⟨t, rfl⟩
    rfl

/-- Every other fibre is the original single point. -/
theorem projection_fiber_other {x : X} (hx : x ≠ p) :
    projection p ⁻¹' {x} = {base p x} := by
  ext z
  constructor
  · intro hz
    have hz' : z.val.1 = x := hz
    have ht : z.val.2 = 0 := z.property.resolve_right (fun hp ↦ hx (hz'.symm.trans hp))
    exact mem_singleton_iff.mpr (Subtype.ext (Prod.ext hz' ht))
  · rintro rfl
    rfl

/-- The projection has connected fibres. -/
theorem hasConnectedFibers_projection : HasConnectedFibers (projection p) := by
  intro x
  by_cases hx : x = p
  · subst x
    rw [projection_fiber_center]
    exact isPreconnected_range (arm p).continuous
  · rw [projection_fiber_other p hx]
    exact isPreconnected_singleton

variable [T2Space X]

/-- The attachment carrier is closed in the product. -/
theorem isClosed_carrier : IsClosed (carrier p) :=
  (isClosed_eq continuous_snd continuous_const).union
    (isClosed_eq continuous_fst continuous_const)

instance [CompactSpace X] : CompactSpace (Space p) :=
  isCompact_iff_compactSpace.mp (isClosed_carrier p).isCompact

variable [CompactSpace X]

/-- The old copy is a closed embedded subspace. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base p) :=
  (base p).continuous.isClosedEmbedding (injective_base p)

omit [CompactSpace X] in
/-- The new interval is a closed embedded subspace. -/
theorem isClosedEmbedding_arm : IsClosedEmbedding (arm p) :=
  (arm p).continuous.isClosedEmbedding (injective_arm p)

instance [PreconnectedSpace X] : ConnectedSpace (Space p) := by
  have hc := (isPreconnected_range (base p).continuous).union (base p p)
    (mem_range_self p) (show base p p ∈ range (arm p) from ⟨0, arm_zero p⟩)
      (isPreconnected_range (arm p).continuous)
  rw [range_base_union_range_arm] at hc
  let : PreconnectedSpace (Space p) := ⟨hc⟩
  exact ⟨⟨base p p⟩⟩

/-- The finite disjoint union maps continuously and onto the attachment. -/
def coverMap : C(X ⊕ I, Space p) :=
  ⟨Sum.elim (base p) (arm p), continuous_sum_dom.mpr ⟨(base p).continuous, (arm p).continuous⟩⟩

omit [T2Space X] [CompactSpace X] in
/-- The disjoint-union cover map is surjective. -/
theorem surjective_coverMap : Function.Surjective (coverMap p) := by
  intro z
  have hz : z ∈ range (base p) ∪ range (arm p) := range_base_union_range_arm p ▸ mem_univ z
  rcases hz with ⟨x, hx⟩ | ⟨t, ht⟩
  · exact ⟨Sum.inl x, hx⟩
  · exact ⟨Sum.inr t, ht⟩

instance [LocallyConnectedSpace X] : LocallyConnectedSpace (Space p) := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact locallyConnectedSpace_of_compact_surjective
    (coverMap p).continuous (surjective_coverMap p)

/-- Attaching an arc preserves hereditary unicoherence. -/
theorem hereditarilyUnicoherentSpace (hX : HereditarilyUnicoherentSpace X) :
    HereditarilyUnicoherentSpace (Space p) := by
  apply hereditarilyUnicoherentSpace_closed_cover (isClosedEmbedding_base p).isClosed_range
    (isClosedEmbedding_arm p).isClosed_range (range_base_union_range_arm p)
  · rw [range_base_inter_range_arm]
    exact subsingleton_singleton
  · intro S T hS hSc hT hTc hSA hTA
    exact isPreconnected_inter_in_closedEmbedding (isClosedEmbedding_base p) hX
      hS hSc hT hTc hSA hTA
  · have hI : HereditarilyUnicoherentSpace I := fun _ _ _ hS _ hT ↦
      (hS.ordConnected.inter hT.ordConnected).isPreconnected
    intro S T hS hSc hT hTc hSB hTB
    exact isPreconnected_inter_in_closedEmbedding (isClosedEmbedding_arm p) hI
      hS hSc hT hTc hSB hTB

omit [T2Space X] [CompactSpace X] in
/-- The actual interval attachment of a dendrite is a dendrite. -/
theorem dendriteSpace (hX : DendriteSpace X) : DendriteSpace (Space p) := by
  let : CompactSpace X := hX.1
  let : MetrizableSpace X := hX.2.1
  let : ConnectedSpace X := hX.2.2.1
  let : LocallyConnectedSpace X := hX.2.2.2.1
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance,
    (hereditarilyUnicoherentSpace p hX.2.2.2.2.hereditarilyUnicoherentSpace).noSimpleClosedCurve⟩

end TopologyByExample.DendriteTheory.ArcAttachment

namespace TopologyByExample.DendriteTheory.ArcAttachment

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X] (p : X)

/-- A connected set projecting nontrivially contains the old copy of every projected point. -/
theorem base_projection_mem {S : Set (Space p)} (hS : IsPreconnected S)
    (hSn : ¬(projection p '' S).Subsingleton) {z : Space p} (hz : z ∈ S) :
    base p (projection p z) ∈ S := by
  by_cases ht : height p z = 0
  · have he : base p (projection p z) = z := Subtype.ext (Prod.ext rfl ht.symm)
    exact he ▸ hz
  · have hp : projection p z = p := z.property.resolve_left ht
    have hw : ∃ w ∈ S, projection p w ≠ p := by
      by_contra h
      push Not at h
      apply hSn
      rintro x ⟨u, hu, rfl⟩ y ⟨v, hv, rfl⟩
      exact (h u hu).trans (h v hv).symm
    obtain ⟨w, hwS, hwp⟩ := hw
    have hwt : height p w = 0 := w.property.resolve_right hwp
    have hwA : w ∈ range (base p) :=
      ⟨projection p w, Subtype.ext (Prod.ext rfl hwt.symm)⟩
    have hzB : z ∈ range (arm p) := ⟨height p z, Subtype.ext (Prod.ext hp.symm rfl)⟩
    obtain ⟨q, hqS, hq⟩ := nonempty_inter_closed_pieces
      (isClosedEmbedding_base p).isClosed_range (isClosedEmbedding_arm p).isClosed_range
      (range_base_union_range_arm p) hS ⟨w, hwS, hwA⟩ ⟨z, hz, hzB⟩
    rw [range_base_inter_range_arm] at hq
    rw [hp]
    exact mem_singleton_iff.mp hq ▸ hqS

end TopologyByExample.DendriteTheory.ArcAttachment

end
end
end _Consolidated_002
