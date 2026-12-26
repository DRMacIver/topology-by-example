/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.KNetworkWeight
public import TopologyByExample.Theorems.KOneHausdorff
import TopologyByExample.Theorems.AlephProduct

/-!
# Transporting k-networks

Continuous maps with compact lifts send k-networks to k-networks. Disjoint
sums take the maximum of the two weights. So do nonempty products if
each compact subspace of the product is regular.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Set Topology

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A compact-covering map transports the network by direct images. -/
theorem kNetworkWeight_le_of_compactCovering {f : X → Y} (hf : Continuous f)
    (hc : ∀ K : Set Y, IsCompact K → ∃ s, IsCompact s ∧ f '' s = K) :
    kNetworkWeight Y ≤ kNetworkWeight X := by
  obtain ⟨N, hn, hm⟩ := exists_kNetwork_mk_le_kNetworkWeight X
  refine (kNetworkWeight_le_iff (aleph0_le_kNetworkWeight X)).mpr
    ⟨Set.image f '' N, ?_, mk_image_le.trans hm⟩
  intro K hk U ho hU
  obtain ⟨s, hs, rfl⟩ := hc K hk
  obtain ⟨F, hF, hfin, ht, he⟩ := hn s hs _ (ho.preimage hf) (image_subset_iff.mp hU)
  refine ⟨Set.image f '' F, image_mono hF, hfin.image _, ?_⟩
  rw [sUnion_image, ← image_iUnion₂, ← sUnion_eq_biUnion]
  exact ⟨image_mono ht, image_subset_iff.mpr he⟩

private theorem sum_network {M : Set (Set X)} {N : Set (Set Y)} (hm : IsKNetwork M)
    (hn : IsKNetwork N) :
    IsKNetwork (Set.image Sum.inl '' M ∪ Set.image Sum.inr '' N : Set (Set (X ⊕ Y))) := by
  intro K hk U ho hU
  obtain ⟨F, hf, hfin, hF, hfU⟩ := hm _ (IsClosedEmbedding.inl.isCompact_preimage hk) _
    (ho.preimage continuous_inl) (preimage_mono hU)
  obtain ⟨G, hg, hgin, hG, hgU⟩ := hn _ (IsClosedEmbedding.inr.isCompact_preimage hk) _
    (ho.preimage continuous_inr) (preimage_mono hU)
  refine ⟨Set.image Sum.inl '' F ∪ Set.image Sum.inr '' G,
    union_subset_union (image_mono hf) (image_mono hg), (hfin.image _).union (hgin.image _), ?_⟩
  rw [sUnion_union, sUnion_image, sUnion_image, ← image_iUnion₂, ← image_iUnion₂,
    ← sUnion_eq_biUnion, ← sUnion_eq_biUnion]
  refine ⟨?_, union_subset (image_subset_iff.mpr hfU) (image_subset_iff.mpr hgU)⟩
  rintro (x | y) h
  · exact Or.inl (mem_image_of_mem _ (hF h))
  · exact Or.inr (mem_image_of_mem _ (hG h))

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint sum has k-network weight the maximum of the two values. -/
theorem kNetworkWeight_sum :
    kNetworkWeight (X ⊕ Y) = max (kNetworkWeight X) (kNetworkWeight Y) := by
  have hx := aleph0_le_kNetworkWeight X
  have hy := aleph0_le_kNetworkWeight Y
  refine le_antisymm ((kNetworkWeight_le_iff (hx.trans (le_max_left _ _))).mpr ?_)
    (max_le (kNetworkWeight_le_of_isEmbedding IsClosedEmbedding.inl.isEmbedding)
      (kNetworkWeight_le_of_isEmbedding IsClosedEmbedding.inr.isEmbedding))
  obtain ⟨M, hm, hM⟩ := exists_kNetwork_mk_le_kNetworkWeight X
  obtain ⟨N, hn, hN⟩ := exists_kNetwork_mk_le_kNetworkWeight Y
  exact ⟨_, sum_network hm hn, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hM) (mk_image_le.trans hN)).trans_eq
      (Cardinal.add_eq_max hx))⟩

/-- It suffices to have regularity within compact subsets of the product. -/
theorem kNetworkWeight_prod_le_of_compact_regular
    (hr : ∀ K : Set (X × Y), IsCompact K → RegularSpace K) :
    kNetworkWeight (X × Y) ≤ max (kNetworkWeight X) (kNetworkWeight Y) := by
  have hx := aleph0_le_kNetworkWeight X
  have hy := aleph0_le_kNetworkWeight Y
  obtain ⟨M, hm, hM⟩ := exists_kNetwork_mk_le_kNetworkWeight X
  obtain ⟨N, hn, hN⟩ := exists_kNetwork_mk_le_kNetworkWeight Y
  let R (p : M × N) := p.1.val ×ˢ p.2.val
  refine (kNetworkWeight_le_iff (hx.trans (le_max_left _ _))).mpr ⟨range R,
    IsKNetwork.of_rectangles_of_compact_regular hr hm hn
      (fun a ha b hb ↦ ⟨(⟨a, ha⟩, ⟨b, hb⟩), rfl⟩), mk_range_le.trans ?_⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hM hN).trans_eq (Cardinal.mul_eq_max hx hy)

/-- The rectangles from k-networks give the product upper bound for regular spaces. -/
theorem kNetworkWeight_prod_le [RegularSpace X] [RegularSpace Y] :
    kNetworkWeight (X × Y) ≤ max (kNetworkWeight X) (kNetworkWeight Y) :=
  kNetworkWeight_prod_le_of_compact_regular X Y fun _ _ ↦ inferInstance

/-- The same upper bound holds for k₁-Hausdorff spaces. -/
theorem kNetworkWeight_prod_le_of_k1 [CompactTests.KOneHausdorff X]
    [CompactTests.KOneHausdorff Y] :
    kNetworkWeight (X × Y) ≤ max (kNetworkWeight X) (kNetworkWeight Y) := by
  have := CompactTests.KOneHausdorff.prod (X := X) (Y := Y)
  exact kNetworkWeight_prod_le_of_compact_regular X Y CompactTests.KOneHausdorff.regular

/-- The first coordinate section gives the lower bound for the first factor. -/
theorem kNetworkWeight_le_prod_left [Nonempty Y] :
    kNetworkWeight X ≤ kNetworkWeight (X × Y) :=
  kNetworkWeight_le_of_isEmbedding (isEmbedding_prodMkLeft (Classical.arbitrary Y))

/-- The second coordinate section gives the lower bound for the second factor. -/
theorem kNetworkWeight_le_prod_right [Nonempty X] :
    kNetworkWeight Y ≤ kNetworkWeight (X × Y) :=
  kNetworkWeight_le_of_isEmbedding (isEmbedding_prodMkRight (Classical.arbitrary X))

/-- Both factors embed if the product is nonempty. -/
theorem max_le_kNetworkWeight_prod [Nonempty X] [Nonempty Y] :
    max (kNetworkWeight X) (kNetworkWeight Y) ≤ kNetworkWeight (X × Y) :=
  max_le (kNetworkWeight_le_prod_left X Y) (kNetworkWeight_le_prod_right X Y)

/-- A product of two nonempty regular spaces takes the larger k-network weight. -/
theorem kNetworkWeight_prod [RegularSpace X] [RegularSpace Y] [Nonempty X] [Nonempty Y] :
    kNetworkWeight (X × Y) = max (kNetworkWeight X) (kNetworkWeight Y) := by
  exact le_antisymm (kNetworkWeight_prod_le X Y) (max_le_kNetworkWeight_prod X Y)

/-- Nonempty k₁-Hausdorff spaces have the same product formula. -/
theorem kNetworkWeight_prod_of_k1 [CompactTests.KOneHausdorff X]
    [CompactTests.KOneHausdorff Y] [Nonempty X] [Nonempty Y] :
    kNetworkWeight (X × Y) = max (kNetworkWeight X) (kNetworkWeight Y) :=
  le_antisymm (kNetworkWeight_prod_le_of_k1 X Y) (max_le_kNetworkWeight_prod X Y)

end TopologyByExample.Cardinals
