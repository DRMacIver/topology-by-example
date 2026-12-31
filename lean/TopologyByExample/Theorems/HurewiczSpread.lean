/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczRegion
public import TopologyByExample.Theorems.BaireSpread.Forcing
import TopologyByExample.Theorems.SparseTwin021
import Mathlib.Topology.Baire.Lemmas

/-!
# Compact neighbourhoods in Hurewicz spaces of countable spread

Pass to a Baire open set and use the countable refinement of open
closures supplied by the proper forcing axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A space of second category has a nonempty open Baire subspace.
Take the exterior of the union of all open meagre sets. -/
theorem exists_baire_open_of_second_category (hs : ¬ IsMeagre (univ : Set X)) :
    ∃ O : Set X, IsOpen O ∧ O.Nonempty ∧ BaireSpace O := by
  let S := {U : Set X | IsOpen U ∧ IsMeagre U}
  let M := ⋃₀ S
  have ho : IsOpen M := isOpen_sUnion fun _ h ↦ h.1
  have hm : IsMeagre M := isMeagre_sUnion_open S (fun _ h ↦ h.1) (fun _ h ↦ h.2)
  let O := (closure M)ᶜ
  have hop : IsOpen O := isClosed_closure.isOpen_compl
  refine ⟨O, hop, ?_, ?_⟩
  · by_contra hn
    have hd : Dense M := fun x ↦ by_contra fun h ↦ hn ⟨x, h⟩
    have hc : IsNowhereDense Mᶜ :=
      isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, hd⟩ |>.2
    exact hs ((hm.union hc.isMeagre).mono (by rw [union_compl_self]))
  rw [baireSpace_iff_interior_iUnion_eq_empty]
  intro f _ hf
  let W := interior (⋃ n, f n)
  have hw : IsMeagre W := (isMeagre_iUnion fun n ↦ (hf n).isMeagre).mono interior_subset
  have hi : (Subtype.val : O → X) '' W ∈ S :=
    ⟨hop.isOpenMap_subtypeVal W isOpen_interior, hw.image_val⟩
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  exact x.property (subset_closure (subset_sUnion_of_mem hi (mem_image_of_mem _ hx)))

namespace SelectionPrinciples.Hurewicz

variable [CountableSpread X]

open CoverGames

private theorem somewhere_of_spread (h : Hurewicz X) (hs : ¬ IsMeagre (univ : Set X))
    (hp : SetTheory.PFAFor.{u})
    (compact : ∀ C : Set X, IsClosed C →
      (∀ U : Set (Set X), Legal .point U →
        ∃ V ⊆ U, V.Finite ∧ C ⊆ closure (⋃₀ V)) → IsCompact C) :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨O, ho, hn, hb⟩ := exists_baire_open_of_second_category hs
  have : CountableSpread O := countableSpread_of_embedding IsEmbedding.subtypeVal
  have : Nonempty O := hn.to_subtype
  exact h.somewhere_of_small ho.isOpenEmbedding_subtypeVal
    (not_isMeagre_of_isOpen isOpen_univ univ_nonempty)
    (BaireSpread.small hp) compact

/-- Paracompactness and countable spread suffice under PFA. -/
theorem somewhere_spread [ParacompactSpace X] (hp : SetTheory.PFAFor.{u})
    (h : Hurewicz X) (hs : ¬ IsMeagre (univ : Set X)) :
    ¬ NowhereLocallyCompactSpace X :=
  h.somewhere_of_spread hs hp (fun _ ↦ SatE.isCompact_of_finite_dense_of_paracompact)

/-- The collectionwise Hausdorff D-space version under PFA. -/
theorem somewhere_spread_dSpace [CollectionwiseHausdorffSpace X] (hp : SetTheory.PFAFor.{u})
    (h : Hurewicz X) (hs : ¬ IsMeagre (univ : Set X)) (hd : VanDouwenDSpace X) :
    ¬ NowhereLocallyCompactSpace X :=
  h.somewhere_of_spread hs hp (fun _ ↦ compact_of_finite_dense hd)

end SelectionPrinciples.Hurewicz

end TopologyByExample
