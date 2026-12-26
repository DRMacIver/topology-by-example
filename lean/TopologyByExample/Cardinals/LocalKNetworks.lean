/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LocalDegrees
public import TopologyByExample.Theorems.KOneHausdorff
import TopologyByExample.Theorems.AlephProduct
import Mathlib.Tactic.TypeStar

/-!
# Patching countable k-networks

Consider a compact set K. If the subspace K is regular, a neighbourhood
of a point in K contains a compact neighbourhood relative to K. Thus one
can handle K by finitely many pieces lying in the respective subspaces.
It suffices that the ambient space be k₁-Hausdorff or regular.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Countable k-networks on neighbourhoods suffice to bound the k-network
weight by the Lindelöf degree if every compact subspace is regular. -/
theorem kNetworkWeight_le_of_compact_regular [h : LocallyCountableKNetwork X]
    (hr : ∀ K : Set X, IsCompact K → RegularSpace K) :
    kNetworkWeight X ≤ lindelofDegree X := by
  obtain ⟨C, hc, hp, hv⟩ := small_neighbourhood_cover h
  choose N hm hN using fun S : C ↦ (hp _ S.property).out
  let A : C → Set (Set X) := fun S ↦ (Subtype.val '' ·) '' N S
  have hd := aleph0_le_lindelofDegree X
  refine (kNetworkWeight_le_iff hd).mpr ⟨⋃ S, A S, ?_, mk_iUnion_le_of_bounds hd hc fun S ↦
    (mk_le_aleph0_iff.mpr ((hm S).image _)).trans hd⟩
  intro K hk U ho hU
  let P := fun D : Set X ↦ ∃ F ⊆ ⋃ S, A S, F.Finite ∧ D ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U
  refine hk.induction_on (p := P) ⟨∅, empty_subset _, finite_empty, empty_subset _, by simp⟩
    ?_ ?_ ?_
  · rintro _ _ h ⟨F, hf, hfin, hs, hu⟩
    exact ⟨F, hf, hfin, h.trans hs, hu⟩
  · rintro _ _ ⟨F, hf, hfin, hs, hu⟩ ⟨G, hg, hgin, ht, hw⟩
    refine ⟨F ∪ G, union_subset hf hg, hfin.union hgin, ?_⟩
    rw [sUnion_union]
    exact ⟨union_subset_union hs ht, union_subset hu hw⟩
  intro x hx
  have := hr K hk
  obtain ⟨S, hs, hxs⟩ := hv x
  have hsu : x ∈ interior (S ∩ U) := by
    rw [interior_inter, ho.interior_eq]
    exact ⟨hxs, hU hx⟩
  obtain ⟨T, hn, hT, hts⟩ := exists_compact_piece_of_regular hk hx hsu
  have hts' : T ⊆ S := hts.trans inter_subset_left
  have he : Subtype.val '' (Subtype.val ⁻¹' T : Set S) = T := by
    rw [image_preimage_eq_inter_range, Subtype.range_val, inter_eq_left.mpr hts']
  have hk' : IsCompact (Subtype.val ⁻¹' T : Set S) :=
    IsEmbedding.subtypeVal.isCompact_iff.mpr (he.symm ▸ hT)
  obtain ⟨F, hf, hfin, hF, hfu⟩ := hN ⟨S, hs⟩ _ hk' _
    (ho.preimage continuous_subtypeVal) (preimage_mono (hts.trans inter_subset_right))
  refine ⟨T, hn, (Subtype.val '' ·) '' F, (image_mono hf).trans
    (subset_iUnion A ⟨S, hs⟩), hfin.image _, ?_⟩
  rw [sUnion_image, ← image_iUnion₂, ← sUnion_eq_biUnion]
  exact ⟨he ▸ image_mono hF, image_subset_iff.mpr hfu⟩

/-- In a regular space, countable k-networks on neighbourhoods suffice. -/
theorem kNetworkWeight_le_of_locallyCountableKNetwork (X : Type u) [TopologicalSpace X]
    [RegularSpace X] [LocallyCountableKNetwork X] : kNetworkWeight X ≤ lindelofDegree X :=
  kNetworkWeight_le_of_compact_regular fun _ _ ↦ inferInstance

/-- It suffices for every compact subspace to be Hausdorff. -/
theorem kNetworkWeight_le_of_k1_locallyCountableKNetwork (X : Type u) [TopologicalSpace X]
    [CompactTests.KOneHausdorff X] [LocallyCountableKNetwork X] :
    kNetworkWeight X ≤ lindelofDegree X :=
  kNetworkWeight_le_of_compact_regular CompactTests.KOneHausdorff.regular

/-- The analogous inequality in a Hausdorff space, without ambient regularity. -/
theorem kNetworkWeight_le_of_t2_locallyCountableKNetwork (X : Type u) [TopologicalSpace X]
    [T2Space X] [LocallyCountableKNetwork X] : kNetworkWeight X ≤ lindelofDegree X :=
  kNetworkWeight_le_of_compact_regular fun _ hk ↦ by
    have := isCompact_iff_compactSpace.mp hk
    infer_instance

end TopologyByExample.Cardinals
