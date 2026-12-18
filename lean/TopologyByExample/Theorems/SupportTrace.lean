/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Compact saturated traces in finite support extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FiniteSupportExtension

variable {X : Type*} [TopologicalSpace X]

private theorem trace {K : Set (FiniteSupportExtension X)} (hk : IsCompact K)
    (hs : IsSaturated K) : IsCompact (base ⁻¹' K) ∧ IsSaturated (base ⁻¹' K) := by
  have h := isSaturated_iff_forall_specLE.mp hs
  constructor
  · have he : base ⁻¹' K = ⋃ z ∈ K, (support z : Set X) := by
      ext x
      constructor
      · exact fun hx ↦ mem_iUnion₂.mpr ⟨base x, hx, by simp⟩
      intro hx
      obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp hx
      cases z with
      | base y =>
        have heq : x = y := by simpa using hy
        exact heq.symm ▸ hz
      | vertex F =>
        exact h _ hz _ (specLE_iff_specializes.mpr
          (specializes_vertex (Finset.singleton_subset_iff.mpr hy)))
    rw [he]
    exact isCompact_supports hk
  exact isSaturated_iff_forall_specLE.mpr fun _ hx _ hy ↦
    h _ hx _ (specLE_iff_specializes.mpr ((specLE_iff_specializes.mp hy).map continuous_base))

/-- Coherence lifts because compact saturated traces are compact and saturated. -/
theorem coherent [CoherentSpace X] : CoherentSpace (FiniteSupportExtension X) := by
  refine ⟨fun K L hk hs hl ht ↦ ?_⟩
  have hu := trace hk hs
  have hv := trace hl ht
  have hi : IsCompact (base ⁻¹' (K ∩ L)) :=
    CoherentSpace.isCompact_inter _ _ hu.1 hu.2 hv.1 hv.2
  have he : K ∩ L = base '' (base ⁻¹' (K ∩ L)) ∪ vertex '' (vertex ⁻¹' (K ∩ L)) := by
    refine Subset.antisymm ?_ (union_subset (image_preimage_subset _ _) (image_preimage_subset _ _))
    rintro (x | A) h
    · exact Or.inl ⟨x, h, rfl⟩
    exact Or.inr ⟨A, h, rfl⟩
  rw [he]
  exact (hi.image continuous_base).union
    (((finite_vertices hk).subset (preimage_mono inter_subset_left)).image vertex).isCompact

/-- Local connectedness restricts to the original open subspace. -/
theorem locallyConnected_of_extension [LocallyConnectedSpace (FiniteSupportExtension X)] :
    LocallyConnectedSpace X := isOpenEmbedding_base.locallyConnectedSpace

/-- Local path connectedness restricts to the original open subspace. -/
theorem locallyPathConnected_of_extension [LocallyPathConnectedSpace (FiniteSupportExtension X)] :
    LocallyPathConnectedSpace X := isOpenEmbedding_base.locallyPathConnectedSpace

end TopologyByExample.FiniteSupportExtension
