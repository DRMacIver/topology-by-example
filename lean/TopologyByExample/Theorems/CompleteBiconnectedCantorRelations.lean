/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerComposants
public import Mathlib.Topology.MetricSpace.Perfect

/-!
# Closed relations and compact countable saturation

The relation of belonging to one component of a closed subset of a compact
Hausdorff space is closed. This supplies a closed exhaustion of the composant
relation. Compact countable sets have nowhere-dense images under each piece.
These are the compactness facts used in the relative Cantor construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Cantor

variable {X : Type*}

/-- The image of a set under a relation. -/
def relationImage (R : Set (X × X)) (S : Set X) : Set X :=
  {y | ∃ x ∈ S, (x, y) ∈ R}

/-- A relational image is the union of the sections at its points. -/
theorem relationImage_eq_biUnion (R : Set (X × X)) (S : Set X) :
    relationImage R S = ⋃ x ∈ S, {y | (x, y) ∈ R} := by
  ext y
  simp [relationImage]

/-- Relational images are monotone in the input set. -/
theorem relationImage_mono (R : Set (X × X)) {S T : Set X} (hST : S ⊆ T) :
    relationImage R S ⊆ relationImage R T := by
  rintro y ⟨x, hx, hxy⟩
  exact ⟨x, hST hx, hxy⟩

variable [TopologicalSpace X]

/-- The image of a compact set under a closed relation on a compact space is compact. -/
theorem isCompact_relationImage [CompactSpace X] {R : Set (X × X)} (hR : IsClosed R)
    {S : Set X} (hS : IsCompact S) : IsCompact (relationImage R S) := by
  have he : relationImage R S = Prod.snd '' ((S ×ˢ univ) ∩ R) := by
    ext y
    constructor
    · rintro ⟨x, hx, hxy⟩
      exact ⟨(x, y), ⟨⟨hx, trivial⟩, hxy⟩, rfl⟩
    · rintro ⟨⟨x, z⟩, ⟨⟨hx, _⟩, hxz⟩, rfl⟩
      exact ⟨x, hx, hxz⟩
  rw [he]
  exact ((hS.prod isCompact_univ).inter_right hR).image continuous_snd

/-- Countably many nowhere-dense sections have meager relational image. -/
theorem isMeagre_relationImage_of_countable {R : Set (X × X)}
    (hR : ∀ x, IsNowhereDense {y | (x, y) ∈ R}) {S : Set X} (hS : S.Countable) :
    IsMeagre (relationImage R S) := by
  rw [relationImage_eq_biUnion]
  exact isMeagre_biUnion hS fun x _ ↦ (hR x).isMeagre

/-- A compact countable set has nowhere-dense image under a closed relation with thin sections. -/
theorem isNowhereDense_relationImage_of_countable [CompactSpace X] [T2Space X]
    {R : Set (X × X)} (hRc : IsClosed R) (hR : ∀ x, IsNowhereDense {y | (x, y) ∈ R})
    {S : Set X} (hSc : IsCompact S) (hS : S.Countable) :
    IsNowhereDense (relationImage R S) := by
  apply (isCompact_relationImage hRc hSc).isClosed.isNowhereDense_iff.mpr
  exact interior_eq_empty_iff_dense_compl.mpr
    (dense_of_mem_residual (isMeagre_relationImage_of_countable hR hS))

/-- A closed relation missing the square of a compact set misses a neighborhood square. -/
theorem exists_open_square_avoiding {Q : Set (X × X)} (hQ : IsClosed Q)
    {S : Set X} (hS : IsCompact S) (hSQ : Disjoint (S ×ˢ S) Q) :
    ∃ V : Set X, IsOpen V ∧ S ⊆ V ∧ Disjoint (V ×ˢ V) Q := by
  obtain ⟨U, V, hU, hV, hSU, hSV, hUV⟩ := generalized_tube_lemma hS hS
    hQ.isOpen_compl (disjoint_left.mp hSQ)
  refine ⟨U ∩ V, hU.inter hV, subset_inter hSU hSV, disjoint_left.mpr ?_⟩
  intro p hp hpQ
  exact hUV ⟨hp.1.1, hp.2.2⟩ hpQ

/-- Two points are related when they lie in one component of the specified closed set. -/
def componentRelation (F : Set X) : Set (X × X) :=
  {p | p.2 ∈ connectedComponentIn F p.1}

/-- The component relation of a compact closed set is closed in the ambient square. -/
theorem isClosed_componentRelation [CompactSpace X] [T2Space X]
    {F : Set X} (hF : IsClosed F) : IsClosed (componentRelation F) := by
  let : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  let Q : Set (F × F) :=
    {p | ConnectedComponents.mk p.1 = ConnectedComponents.mk p.2}
  have hQ : IsClosed Q := isClosed_eq
    (ConnectedComponents.continuous_coe.comp continuous_fst)
    (ConnectedComponents.continuous_coe.comp continuous_snd)
  have he : componentRelation F = (fun p : F × F ↦ ((p.1 : X), (p.2 : X))) '' Q := by
    ext p
    constructor
    · intro hp
      have hx : p.1 ∈ F := by
        by_contra hx
        simp [componentRelation, connectedComponentIn_eq_empty hx] at hp
      have hy : p.2 ∈ F := connectedComponentIn_subset F p.1 hp
      refine ⟨(⟨p.1, hx⟩, ⟨p.2, hy⟩), ?_, rfl⟩
      apply ConnectedComponents.coe_eq_coe'.mpr
      have hp' : (⟨p.2, hy⟩ : F) ∈ connectedComponent ⟨p.1, hx⟩ := by
        rw [componentRelation, mem_ofPred_eq, connectedComponentIn_eq_image hx] at hp
        obtain ⟨z, hz, he⟩ := hp
        have hz' : z = ⟨p.2, hy⟩ := Subtype.ext he
        exact hz' ▸ hz
      rw [← connectedComponent_eq hp']
      exact mem_connectedComponent
    · rintro ⟨⟨x, y⟩, hp, rfl⟩
      change (y : X) ∈ connectedComponentIn F x
      rw [connectedComponentIn_eq_image x.property]
      refine ⟨y, ?_, rfl⟩
      change y ∈ connectedComponent x
      rw [ConnectedComponents.coe_eq_coe.mp hp]
      exact mem_connectedComponent
  rw [he]
  exact (hQ.isCompact.image (continuous_subtypeVal.comp continuous_fst |>.prodMk
    (continuous_subtypeVal.comp continuous_snd))).isClosed

/-- The closed component relation is symmetric. -/
theorem componentRelation_symm {F : Set X} {x y : X}
    (h : (x, y) ∈ componentRelation F) : (y, x) ∈ componentRelation F := by
  have hy : y ∈ F := connectedComponentIn_subset F x h
  have he : connectedComponentIn F x = connectedComponentIn F y :=
    connectedComponentIn_eq h
  rw [componentRelation, mem_ofPred_eq, ← he]
  have hx : x ∈ F := by
    by_contra hx
    simp [componentRelation, connectedComponentIn_eq_empty hx] at h
  exact mem_connectedComponentIn hx

variable [CompactSpace X] [T2Space X] [SecondCountableTopology X]

/-- The composant relation is the union of the closed component relations of basis complements. -/
theorem composantRelation_eq_iUnion :
    {p : X × X | p.2 ∈ composant p.1} =
      ⋃ U : countableBasis X, componentRelation (U.val)ᶜ := by
  ext p
  simp only [mem_ofPred_eq, composant_eq_iUnion, mem_iUnion, componentRelation, composantPiece]

/-- Every section of a basis-complement relation is nowhere dense in an indecomposable continuum. -/
theorem isNowhereDense_componentRelation [PreconnectedSpace X]
    (hX : IndecomposableSpace X) (U : countableBasis X) (x : X) :
    IsNowhereDense {y | (x, y) ∈ componentRelation U.valᶜ} :=
  hX.isNowhereDense (isCompact_composantPiece x U) isPreconnected_connectedComponentIn
    (composantPiece_ne_univ x U)

/-- Each compact countable set has nowhere-dense saturation at every closed composant stage. -/
theorem isNowhereDense_composantPieceImage [PreconnectedSpace X]
    (hX : IndecomposableSpace X) (U : countableBasis X) {S : Set X}
    (hSc : IsCompact S) (hS : S.Countable) :
    IsNowhereDense (relationImage (componentRelation U.valᶜ) S) :=
  isNowhereDense_relationImage_of_countable
    (isClosed_componentRelation (isOpen_of_mem_countableBasis U.property).isClosed_compl)
    (isNowhereDense_componentRelation hX U) hSc hS

end TopologyByExample.Conj5Cantor
