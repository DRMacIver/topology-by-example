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
# The k-network weight of a power

Use finite intersections of inverse images of finite unions of network
members. Regularity of each compact subspace allows it to be tested
on finitely many small compact neighbourhoods within it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Set Filter Topology

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] {I : Type}

private def cylinder {N : Set (Set X)} (s : Finset (I × finiteUnions N)) : Set (I → X) :=
  {f | ∀ p ∈ s, f p.1 ∈ p.2.val}

private theorem network_cylinders {N : Set (Set X)}
    (hr : ∀ K : Set (I → X), IsCompact K → RegularSpace K)
    (hn : IsKNetwork N) : IsKNetwork (range (cylinder (I := I) (N := N))) := by
  classical
  intro K hk U ho hu
  let D := range (cylinder (I := I) (N := N))
  let P := fun A : Set (I → X) ↦ ∃ F ⊆ D, F.Finite ∧ A ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U
  refine hk.induction_on (p := P) ⟨∅, empty_subset _, finite_empty, empty_subset _, by simp⟩
    ?_ ?_ ?_
  · rintro _ _ h ⟨F, hf, hfin, hs, hU⟩
    exact ⟨F, hf, hfin, h.trans hs, hU⟩
  · rintro _ _ ⟨F, hf, hfin, hs, hU⟩ ⟨G, hg, hgin, ht, hV⟩
    refine ⟨F ∪ G, union_subset hf hg, hfin.union hgin, ?_⟩
    rw [sUnion_union]
    exact ⟨union_subset_union hs ht, union_subset hU hV⟩
  intro f hf
  obtain ⟨s, V, hv, hsub⟩ := isOpen_pi_iff.mp ho f (hu hf)
  have := hr K hk
  obtain ⟨L, hl, ht, hs⟩ := exists_compact_piece_of_regular hk hf
    (mem_interior_iff_mem_nhds.mpr
      ((isOpen_set_pi s.finite_toSet (fun i hi ↦ (hv i hi).1)).mem_nhds
        (show f ∈ (s : Set I).pi V from fun i hi ↦ (hv i hi).2)))
  choose F hF hfin hK hV using fun i : s ↦
    hn _ (ht.image (continuous_apply i.val)) (V i.val) (hv _ i.property).1
      (image_subset_iff.mpr fun _ h ↦ hs h _ i.property)
  let g (i : s) : I × finiteUnions N := (i.val, ⟨⋃₀ F i, F i, hF i, hfin i, rfl⟩)
  let t := (finite_range g).toFinset
  refine ⟨L, hl, {cylinder t}, singleton_subset_iff.mpr (mem_range_self _), finite_singleton _, ?_⟩
  rw [sUnion_singleton]
  constructor
  · intro x hx p hp
    obtain ⟨i, rfl⟩ := (finite_range g).mem_toFinset.mp hp
    exact hK i (mem_image_of_mem _ hx)
  intro x hx
  refine hsub fun i hi ↦ hV ⟨i, hi⟩ ?_
  exact hx (g ⟨i, hi⟩) ((finite_range g).mem_toFinset.mpr (mem_range_self _))

/-- The number of coordinates and the k-network weight of the factor suffice. -/
theorem kNetworkWeight_power_le_of_compact_regular (I : Type) (X : Type u) [TopologicalSpace X]
    (hr : ∀ K : Set (I → X), IsCompact K → RegularSpace K)
    {κ : Cardinal.{u}} (hi : lift.{u} #I ≤ κ) (hx : kNetworkWeight X ≤ κ) :
    kNetworkWeight (I → X) ≤ κ := by
  have hκ := (aleph0_le_kNetworkWeight X).trans hx
  obtain ⟨N, hn, hm⟩ := (kNetworkWeight_le_iff hκ).mp hx
  refine (kNetworkWeight_le_iff hκ).mpr ⟨_, network_cylinders hr hn, mk_range_le.trans
    (mk_finset_le_of_le hκ ?_)⟩
  rw [mk_prod, lift_id']
  exact (mul_le_mul' hi (mk_finiteUnions_le hκ hm)).trans_eq (mul_eq_self hκ)

/-- A k-network bound for powers of a regular space. -/
theorem kNetworkWeight_power_le (I : Type) (X : Type u) [TopologicalSpace X] [RegularSpace X]
    {κ : Cardinal.{u}} (hi : lift.{u} #I ≤ κ) (hx : kNetworkWeight X ≤ κ) :
    kNetworkWeight (I → X) ≤ κ :=
  kNetworkWeight_power_le_of_compact_regular I X (fun _ _ ↦ inferInstance) hi hx

/-- A k-network bound for powers of a k₁-Hausdorff space. -/
theorem kNetworkWeight_power_le_of_k1 (I : Type) (X : Type u) [TopologicalSpace X]
    [CompactTests.KOneHausdorff X] {κ : Cardinal.{u}} (hi : lift.{u} #I ≤ κ)
    (hx : kNetworkWeight X ≤ κ) : kNetworkWeight (I → X) ≤ κ := by
  have : CompactTests.KOneHausdorff (I → X) := CompactTests.KOneHausdorff.pi
  exact kNetworkWeight_power_le_of_compact_regular I X CompactTests.KOneHausdorff.regular hi hx

/-- The diagonal embeds the space into any nonzero power. -/
theorem kNetworkWeight_le_power (X : Type u) [TopologicalSpace X] (I : Type) [Nonempty I] :
    kNetworkWeight X ≤ kNetworkWeight (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact kNetworkWeight_le_of_isEmbedding (f := fun x _ ↦ x)
    (IsEmbedding.of_comp (continuous_pi fun _ ↦ continuous_id)
      (continuous_apply i) IsEmbedding.id)

/-- A countable power of a regular space has the same k-network weight. -/
theorem kNetworkWeight_countablePower (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    kNetworkWeight (ℕ → X) = kNetworkWeight X := by
  refine le_antisymm (kNetworkWeight_power_le _ _ ?_ le_rfl) (kNetworkWeight_le_power X ℕ)
  simpa using aleph0_le_kNetworkWeight X

/-- Countable powers preserve the k-network weight for k₁-Hausdorff spaces. -/
theorem kNetworkWeight_countablePower_of_k1 (X : Type u) [TopologicalSpace X]
    [CompactTests.KOneHausdorff X] : kNetworkWeight (ℕ → X) = kNetworkWeight X := by
  refine le_antisymm (kNetworkWeight_power_le_of_k1 _ _ ?_ le_rfl) (kNetworkWeight_le_power X ℕ)
  simpa using aleph0_le_kNetworkWeight X

end TopologyByExample.Cardinals
