/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesPseudoArcPatterns
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.Compactness.Compact

/-!
# The covers of Krasinkiewicz and Minc

Let `X` be a compact Hausdorff space in which any two subcontinua which meet are nested. Let `D` and
`E` be closed sets with disjoint open neighbourhoods `U` and `V`. Then `X` is the union of three
closed sets `X₀`, `X₁`, `X₂` with `D ⊆ X₀`, `E ⊆ X₂`, `X₀ ∩ X₁ ⊆ V`, `X₁ ∩ X₂ ⊆ U`, and `X₀`, `X₂`
are disjoint. This is one direction of a characterization of the hereditarily indecomposable
compact spaces by Krasinkiewicz and Minc.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CrookedCover

/-- Closed sets which are not joined by a component are separated by a clopen set. -/
theorem exists_isClopen {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {P Q : Set Y}
    (hP : IsClosed P) (hQ : IsClosed Q) (h : ∀ x ∈ P, ∀ y ∈ Q, y ∉ connectedComponent x) :
    ∃ G : Set Y, IsClopen G ∧ P ⊆ G ∧ Disjoint G Q := by
  have h1 : ∀ x ∈ P, ∃ G : Set Y, IsClopen G ∧ x ∈ G ∧ Disjoint G Q := fun x hx ↦ by
    have hd : Q ∩ ⋂ s : {s : Set Y // IsClopen s ∧ x ∈ s}, s.val = ∅ := by
      rw [← connectedComponent_eq_iInter_isClopen x]
      exact eq_empty_of_forall_notMem fun y hy ↦ h x hx y hy.1 hy.2
    obtain ⟨F, hF⟩ := hQ.isCompact.elim_finite_subfamily_closed _
      (fun s : {s : Set Y // IsClopen s ∧ x ∈ s} ↦ s.property.1.isClosed)
      (disjoint_iff_inter_eq_empty.2 hd)
    refine ⟨⋂ s ∈ F, s.val, isClopen_biInter_finset fun s _ ↦ s.property.1,
      mem_iInter₂.2 fun s _ ↦ s.property.2, hF.symm⟩
  choose! G hG hxG hGQ using h1
  obtain ⟨F, hFP⟩ := hP.isCompact.elim_nhds_subcover' (fun x _ ↦ G x) fun x hx ↦
    (hG x hx).isOpen.mem_nhds (hxG x hx)
  refine ⟨⋃ x ∈ F, G x.val, isClopen_biUnion_finset fun x _ ↦ hG x x.property, hFP, ?_⟩
  exact disjoint_iUnion₂_left.2 fun x _ ↦ hGQ x x.property

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A version for closed subsets of a space. -/
theorem exists_isClosed {A P Q : Set X} (hA : IsClosed A) (hP : IsClosed P) (hQ : IsClosed Q)
    (hPA : P ⊆ A) (h : ∀ K ⊆ A, IsCompact K → IsPreconnected K → (K ∩ P).Nonempty →
      (K ∩ Q).Nonempty → False) :
    ∃ G ⊆ A, IsClosed G ∧ IsClosed (A \ G) ∧ P ⊆ G ∧ Disjoint G Q := by
  have : CompactSpace A := isCompact_iff_compactSpace.1 hA.isCompact
  obtain ⟨G, hG, hPG, hGQ⟩ := exists_isClopen (P := (Subtype.val ⁻¹' P : Set A))
    (Q := Subtype.val ⁻¹' Q) (hP.preimage continuous_subtypeVal)
    (hQ.preimage continuous_subtypeVal) fun x hx y hy hxy ↦
      h (Subtype.val '' connectedComponent x) (Subtype.coe_image_subset _ _)
        (isClosed_connectedComponent.isCompact.image continuous_subtypeVal)
        (isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
        ⟨x, ⟨x, mem_connectedComponent, rfl⟩, hx⟩ ⟨y, ⟨y, hxy, rfl⟩, hy⟩
  refine ⟨Subtype.val '' G, Subtype.coe_image_subset _ _,
    (hG.isClosed.isCompact.image continuous_subtypeVal).isClosed, ?_, fun x hx ↦
      ⟨⟨x, hPA hx⟩, hPG hx, rfl⟩, ?_⟩
  · convert (hG.compl.isClosed.isCompact.image continuous_subtypeVal).isClosed using 1
    ext x
    constructor
    · exact fun hx ↦ ⟨⟨x, hx.1⟩, fun h ↦ hx.2 ⟨_, h, rfl⟩, rfl⟩
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.property, fun ⟨z, hz, h⟩ ↦ hy (Subtype.ext h ▸ hz)⟩
  · rw [Set.disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ hxQ
    exact Set.disjoint_left.1 hGQ hx hxQ

/-- The union of the components of a closed set which meet another closed set is closed. -/
theorem isClosed_components {B E : Set X} (hB : IsClosed B) (hE : IsClosed E) :
    ∃ L ⊆ B, IsClosed L ∧ (∀ x ∈ L, ∃ K ⊆ B, IsCompact K ∧ IsPreconnected K ∧ x ∈ K ∧
      (K ∩ E).Nonempty) ∧ ∀ K ⊆ B, IsPreconnected K → (K ∩ E).Nonempty → K ⊆ L := by
  have : CompactSpace B := isCompact_iff_compactSpace.1 hB.isCompact
  let F : Set (ConnectedComponents B) := (↑) '' (Subtype.val ⁻¹' E : Set B)
  have hF : IsClosed F := ((hE.preimage continuous_subtypeVal).isCompact.image
    ConnectedComponents.continuous_coe).isClosed
  let L' : Set B := (↑) ⁻¹' F
  have hL' : IsClosed L' := hF.preimage ConnectedComponents.continuous_coe
  refine ⟨Subtype.val '' L', Subtype.coe_image_subset _ _,
    (hL'.isCompact.image continuous_subtypeVal).isClosed, ?_, fun K hKB hK ⟨e, he, heE⟩ x hx ↦ ?_⟩
  · rintro _ ⟨x, ⟨y, hy, hxy⟩, rfl⟩
    refine ⟨Subtype.val '' connectedComponent x, Subtype.coe_image_subset _ _,
      isClosed_connectedComponent.isCompact.image continuous_subtypeVal,
      isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn,
      ⟨x, mem_connectedComponent, rfl⟩, y, ⟨y, ?_, rfl⟩, hy⟩
    rw [← ConnectedComponents.coe_eq_coe.1 hxy]
    exact mem_connectedComponent
  · refine ⟨⟨x, hKB hx⟩, ⟨⟨e, hKB he⟩, heE, ConnectedComponents.coe_eq_coe'.2 ?_⟩, rfl⟩
    have hK' : IsPreconnected (Subtype.val ⁻¹' K : Set B) := by
      rw [← IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
        inter_eq_right.2 hKB]
      exact hK
    exact hK'.subset_connectedComponent (x := ⟨x, hKB hx⟩) hx
      (show (⟨e, hKB he⟩ : B) ∈ Subtype.val ⁻¹' K from he)

/-- The covers of Krasinkiewicz and Minc. -/
theorem exists_cover (hN : HasNestedSubcontinua X) {D E U V : Set X} (hD : IsClosed D)
    (hE : IsClosed E) (hU : IsOpen U) (hV : IsOpen V) (hDU : D ⊆ U) (hEV : E ⊆ V)
    (hUV : Disjoint U V) :
    ∃ X₀ X₁ X₂ : Set X, IsClosed X₀ ∧ IsClosed X₁ ∧ IsClosed X₂ ∧ X₀ ∪ X₁ ∪ X₂ = univ ∧
      D ⊆ X₀ ∧ E ⊆ X₂ ∧ X₀ ∩ X₁ ⊆ V ∧ X₁ ∩ X₂ ⊆ U ∧ Disjoint X₀ X₂ := by
  have hDV : D ⊆ Vᶜ := fun x hx hxV ↦ Set.disjoint_left.1 hUV (hDU hx) hxV
  have hEU : E ⊆ Uᶜ := fun x hx hxU ↦ Set.disjoint_left.1 hUV hxU (hEV hx)
  obtain ⟨L, hLB, hL, hL1, hL2⟩ := isClosed_components hU.isClosed_compl hE
  obtain ⟨G, hGA, hG, hG', hDG, hGL⟩ := exists_isClosed hV.isClosed_compl hD hL hDV (by
    rintro K hKA hK hKc ⟨d, hdK, hdD⟩ ⟨x, hxK, hxL⟩
    obtain ⟨K', hK'B, hK', hK'c, hxK', ⟨e, heK', heE⟩⟩ := hL1 x hxL
    rcases hN _ _ hK hKc hK' hK'c ⟨x, hxK, hxK'⟩ with h | h
    · exact hK'B (h hdK) (hDU hdD)
    · exact hKA (h heK') (hEV heE))
  obtain ⟨H, hHB, hH, hH', hEH, hHG⟩ := exists_isClosed hU.isClosed_compl hE hG hEU (by
    rintro K hKB hK hKc hKE ⟨x, hxK, hxG⟩
    exact Set.disjoint_left.1 hGL hxG (hL2 K hKB hKc hKE hxK))
  obtain ⟨W₀, hW₀, hGW₀, hcW₀⟩ := normal_exists_closure_subset hG
    ((hG'.isOpen_compl).inter hH.isOpen_compl) fun x hx ↦
      ⟨fun h ↦ h.2 hx, fun h ↦ Set.disjoint_left.1 hHG h hx⟩
  obtain ⟨W₂, hW₂, hHW₂, hcW₂⟩ := normal_exists_closure_subset hH
    ((hH'.isOpen_compl).inter isClosed_closure.isOpen_compl) fun x hx ↦
      ⟨fun h ↦ h.2 hx, fun h ↦ (hcW₀ h).2 hx⟩
  refine ⟨closure W₀, (W₀ ∪ W₂)ᶜ, closure W₂, isClosed_closure,
    (hW₀.union hW₂).isClosed_compl, isClosed_closure, ?_,
    (hDG.trans hGW₀).trans subset_closure, (hEH.trans hHW₂).trans subset_closure, ?_, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : x ∈ W₀ ∪ W₂
    · exact h.elim (fun h ↦ .inl (.inl (subset_closure h))) fun h ↦ .inr (subset_closure h)
    · exact .inl (.inr h)
  · rintro x ⟨h1, h2⟩
    by_contra hx
    exact (hcW₀ h1).1 ⟨hx, fun h ↦ h2 (.inl (hGW₀ h))⟩
  · rintro x ⟨h1, h2⟩
    by_contra hx
    exact (hcW₂ h2).1 ⟨hx, fun h ↦ h1 (.inr (hHW₂ h))⟩
  · exact Set.disjoint_left.2 fun x h1 h2 ↦ (hcW₂ h2).2 h1

end TopologyByExample.OpenProblems.Resolved.CrookedCover
