/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionNowhere
public import Mathlib.Topology.Baire.Lemmas

/-!
# Baire spaces and category

Taking the original interior of a dense open set in the
refinement still gives a dense set. Meagreness is also
unchanged, even for individual subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem meagre_iff {A : Set X} :
    IsMeagre (toBase (J := ideal X κ) ⁻¹' A) ↔ IsMeagre A := by
  let p : Space X κ ≃ X := toBase
  rw [isMeagre_iff_countable_union_isNowhereDense, isMeagre_iff_countable_union_isNowhereDense]
  constructor
  · rintro ⟨S, hn, hc, hs⟩
    refine ⟨Set.image p '' S, ?_, hc.image _, fun x hx ↦ ?_⟩
    · rintro _ ⟨N, hN, rfl⟩
      apply (nowhere_iff (κ := κ)).mp
      rw [show toBase (J := ideal X κ) = p from rfl, preimage_image_eq _ p.injective]
      exact hn _ hN
    obtain ⟨N, hN, hx'⟩ := hs (a := p.symm x) hx
    exact ⟨_, mem_image_of_mem _ hN, _, hx', rfl⟩
  rintro ⟨S, hn, hc, hs⟩
  refine ⟨Set.preimage p '' S, ?_, hc.image _, fun x hx ↦ ?_⟩
  · rintro _ ⟨N, hN, rfl⟩
    exact nowhere_iff.mpr (hn _ hN)
  obtain ⟨N, hN, hx'⟩ := hs hx
  exact ⟨_, mem_image_of_mem _ hN, hx'⟩

theorem dense_interior {W : Set (Space X κ)} (hw : IsOpen W) (hd : Dense W) :
    Dense (interior (toBase.symm ⁻¹' W)) := by
  rw [dense_iff_inter_open]
  intro U hu hne
  have hn := hd.inter_open_nonempty _ (hu.preimage continuous_toBase)
    (hne.preimage toBase.surjective)
  obtain ⟨V, hv, ⟨x, hx⟩, hs⟩ := inside ((hu.preimage continuous_toBase).inter hw) hn
  exact ⟨x, (hs (a := toBase.symm x) hx).1, interior_maximal
    (fun y hy ↦ (hs (a := toBase.symm y) hy).2) hv hx⟩

theorem baire_iff : BaireSpace (Space X κ) ↔ BaireSpace X := by
  constructor
  · intro h
    refine ⟨fun D ho hd ↦ (dense_preimage (κ := κ)).mp ?_⟩
    rw [preimage_iInter]
    exact dense_iInter_of_isOpen (fun n ↦ (ho n).preimage continuous_toBase)
      fun n ↦ dense_preimage.mpr (hd n)
  intro h
  refine ⟨fun D ho hd ↦ ?_⟩
  have hc := dense_iInter_of_isOpen (fun _ ↦ isOpen_interior)
    fun n ↦ dense_interior (ho n) (hd n)
  refine ((dense_preimage (κ := κ)).mpr hc).mono fun x hx ↦ mem_iInter.mpr fun n ↦ ?_
  change toBase x ∈ toBase.symm ⁻¹' D n
  exact interior_subset (mem_iInter.mp hx n)

end TopologyByExample.ThinDeletion
