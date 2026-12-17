/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ExceptionWedge
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeafBundle020
public import TopologyByExample.Spaces.LeafBundle021
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.SparseTwin004
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Spaces.SparseTwin011
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.DispersionPoint

/-!
# Wedges of Knaster–Kuratowski fans

The punctured arms form an open partition off the common apex, so dispersion
at the apex is preserved. One punctured arm already gives second category.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.ExceptionWedge

open Space

variable {X I : Type} {c : Policy I} {x : X} [TopologicalSpace X] [T1Space X]

/-- Each arm with its base point deleted embeds as an open subspace. -/
theorem punctured_arm (i : I) :
    IsOpenEmbedding (pt i : {t : X // t ≠ x} → Space I c x) := by
  have he (y : {t : X // t ≠ x}) : arm i y.val = (pt i y : Space I c x) := by
    simp [arm,y.property]
  have h : Continuous (arm i : X → Space I c x) := continuous_def.mpr fun _ h ↦ h.1 i
  have hc : Continuous (pt i : {t : X // t ≠ x} → Space I c x) := by
    rw [show (pt i : {t : X // t ≠ x} → Space I c x) = arm i ∘ Subtype.val from
      funext fun y ↦ (he y).symm]
    exact h.comp continuous_subtypeVal
  refine .of_continuous_injective_isOpenMap hc (fun _ _ e ↦ (pt.inj e).2) ?_
  intro U ho
  refine ⟨fun j ↦ ?_,fun ht ↦ by simp at ht⟩
  by_cases hij : i = j
  · subst j
    have e : (arm i : X → Space I c x) ⁻¹' (pt i '' U) = Subtype.val '' U := by
      ext t
      by_cases ht : t = x
      · subst t
        simp [arm]
      · rw [mem_preimage,show arm i t = (pt i ⟨t,ht⟩ : Space I c x) from he ⟨t,ht⟩]
        exact ⟨by rintro ⟨y,hy,h⟩; exact ⟨y,hy,congrArg Subtype.val (pt.inj h).2⟩,
          by rintro ⟨y,hy,rfl⟩; exact ⟨y,hy,rfl⟩⟩
    rw [e]
    exact isOpen_ne.isOpenMap_subtypeVal U ho
  have e : (arm j : X → Space I c x) ⁻¹' (pt i '' U) = ∅ := by
    ext t
    by_cases ht : t = x <;> simp [arm,ht,hij]
  rw [e]
  exact isOpen_empty

/-- Dispersion at the common point passes from the model arm to the wedge. -/
theorem dispersion [Nonempty I] [ConnectedSpace X]
    (hd : IsTotallyDisconnected ({x}ᶜ : Set X)) : HasDispersionPoint (Space I c x) := by
  let : TotallyDisconnectedSpace {t // t ≠ x} := totallyDisconnectedSpace_subtype_iff.mpr hd
  refine { connected with exists_point := ⟨tip, ?_⟩ }
  intro A hs hc
  rcases A.eq_empty_or_nonempty with h|⟨y,hy⟩
  · exact h.symm ▸ subsingleton_empty
  cases y with
  | tip => exact (hs hy rfl).elim
  | pt i t =>
    let L (j : I) := range (pt (c := c) (x := x) j)
    have h : A ⊆ L i := by
      refine hc.subset_left_of_subset_union (punctured_arm i).isOpen_range
        (isOpen_biUnion (s := {j | j ≠ i}) fun j _ ↦ (punctured_arm j).isOpen_range)
        ?_ ?_ ⟨_,hy,mem_range_self _⟩
      · rw [Set.disjoint_left]
        rintro _ ⟨u,rfl⟩ hz
        obtain ⟨j,hj,v,e⟩ := mem_iUnion₂.mp hz
        exact hj (pt.inj e).1
      · rintro (⟨⟩ | ⟨j,z⟩) hz
        · exact (hs hz rfl).elim
        by_cases h : j = i
        · subst j; exact Or.inl (mem_range_self _)
        exact Or.inr (mem_iUnion₂.mpr ⟨j,h,mem_range_self z⟩)
    have he := image_preimage_eq_of_subset h
    have hp := (punctured_arm i).isInducing.isPreconnected_image.mp (he.symm ▸ hc)
    exact he ▸ hp.subsingleton.image _

end TopologyByExample.ExceptionWedge

namespace TopologyByExample.FanWedge

open ExceptionWedge KnasterKuratowski

/-- The wedge of fans identified at the apex. -/
abbrev Wedge (I : Type) (c : Bool) := Space I c apexPt

/-- Every fan contains points other than its apex. -/
theorem nontrivial : Nontrivial KnasterKuratowskiFan := by
  have h : toFan baseParam ∈ range toFan := mem_range_self _
  rw [range_toFan] at h
  exact ⟨_,_,h⟩

/-- The whole model fan is connected. -/
theorem connectedFan : ConnectedSpace KnasterKuratowskiFan :=
  { KnasterKuratowskiFan.preconnectedSpace with toNonempty := inferInstance }

variable {I : Type} {c : Bool}

/-- The common apex disperses the wedge. -/
theorem hasDispersionPoint [Nonempty I] : HasDispersionPoint (Wedge I c) := by
  let := connectedFan
  exact dispersion isTotallyDisconnected_compl_apexPt

/-- One open punctured arm suffices for second category. -/
theorem secondCategory [Nonempty I] : ¬IsMeagre (univ : Set (Wedge I c)) := by
  let := nontrivial
  let := KnasterKuratowskiFan.baireSpace
  let : BaireSpace {t : KnasterKuratowskiFan // t ≠ apexPt} := isOpen_ne.baireSpace
  obtain ⟨y,hy⟩ := exists_ne apexPt
  let : Nonempty {t : KnasterKuratowskiFan // t ≠ apexPt} := ⟨⟨y,hy⟩⟩
  have he := punctured_arm (x := apexPt) (c := c) (Classical.arbitrary I)
  exact fun h ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty
    (h.preimage_of_isOpenMap he.continuous he.isOpenMap)

/-- Every fan is a retract, so a nonempty family of arms prevents σ-compactness. -/
theorem not_sigmaCompact [Nonempty I] : ¬SigmaCompactSpace (Wedge I c) :=
  not_sigmaCompact_of_arm KnasterKuratowskiFan.not_sigmaCompactSpace

/-- At least continuum many arms give the cardinality of the index set. -/
theorem cardinality [Infinite I] (h : 𝔠 ≤ #I) : #(Wedge I c) = #I := by
  let := nontrivial
  exact card (cardinal_mk_le_continuum_of_secondCountable_t0.trans h)

end TopologyByExample.FanWedge
