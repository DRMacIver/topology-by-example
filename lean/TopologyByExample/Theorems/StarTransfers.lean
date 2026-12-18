/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateStar
public import TopologyByExample.Theorems.PrivateConvergence

/-!
# Local properties of the private star

The root has a least neighbourhood, compact and path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrivateStar

variable {X : Type*} [TopologicalSpace X]

private theorem root_nhds {U : Set (PrivateStar X)} (h : U ∈ 𝓝 root) : rays ⊆ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
  exact (rays_subset ho hx).trans hv

private theorem compact_root : IsCompact (rays : Set (PrivateStar X)) := by
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (Or.inl rfl))
  exact ⟨{i}, fun _ hx ↦ mem_iUnion₂.mpr ⟨i, by simp, rays_subset (ho i) hi hx⟩⟩

private theorem path_root : IsPathConnected (rays : Set (PrivateStar X)) := by
  refine ⟨root, Or.inl rfl, fun y hy ↦ ?_⟩
  have h : y ⤳ root := specializes_iff_forall_open.mpr fun _ ho hr ↦ rays_subset ho hr hy
  exact (h.joinedIn hy (Or.inl rfl)).symm

/-- Local compactness transfers in both directions. -/
theorem locallyCompact_iff : LocallyCompactSpace (PrivateStar X) ↔ LocallyCompactSpace X := by
  refine ⟨fun _ ↦ base_embedding.locallyCompactSpace, fun h ↦ ?_⟩
  have := PrivateExtension.locallyCompact_iff.mpr h
  constructor
  rintro (_ | x) U hu
  · exact ⟨_, open_rays.mem_nhds (Or.inl rfl), root_nhds hu, compact_root⟩
  obtain ⟨V, hv, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds x _
    (embedding.continuous.continuousAt.preimage_mem_nhds hu)
  exact ⟨_, embedding.isOpenMap.image_mem_nhds hv, image_subset_iff.mpr hs,
    hc.image embedding.continuous⟩

/-- Weak local compactness is reflected by the closed copy of the original space. -/
theorem weaklyLocallyCompact_iff : WeaklyLocallyCompactSpace (PrivateStar X) ↔
    WeaklyLocallyCompactSpace X := by
  constructor
  · intro _
    constructor
    intro x
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds ((point ∘ PrivateExtension.base) x)
    exact ⟨_, base_embedding.isCompact_preimage hk,
      base_embedding.continuous.continuousAt.preimage_mem_nhds hx⟩
  intro h
  have := PrivateExtension.weaklyLocallyCompact_iff.mpr h
  constructor
  rintro (_ | x)
  · exact ⟨_, compact_root, open_rays.mem_nhds (Or.inl rfl)⟩
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact ⟨_, hk.image embedding.continuous, embedding.isOpenMap.image_mem_nhds hx⟩

/-- Local connectedness transfers in both directions. -/
theorem locallyConnected_iff : LocallyConnectedSpace (PrivateStar X) ↔ LocallyConnectedSpace X := by
  refine ⟨fun _ ↦ PrivateExtension.locallyConnected_iff.mp embedding.locallyConnectedSpace, ?_⟩
  intro h
  have hc := locallyConnectedSpace_iff_connected_subsets.mp
    (PrivateExtension.locallyConnected_iff.mpr h)
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  rintro (_ | x) U hu
  · exact ⟨_, open_rays.mem_nhds (Or.inl rfl), path_root.isConnected.2, root_nhds hu⟩
  obtain ⟨V, hv, hp, hs⟩ := hc x _ (embedding.continuous.continuousAt.preimage_mem_nhds hu)
  exact ⟨_, embedding.isOpenMap.image_mem_nhds hv, hp.image _ embedding.continuous.continuousOn,
    image_subset_iff.mpr hs⟩

/-- Local path connectedness transfers in both directions. -/
theorem locallyPathConnected_iff : LocallyPathConnectedSpace (PrivateStar X) ↔
    LocallyPathConnectedSpace X := by
  refine ⟨fun _ ↦ PrivateExtension.locallyPathConnected_iff.mp
    embedding.locallyPathConnectedSpace, ?_⟩
  intro h
  have hc := PrivateExtension.locallyPathConnected_iff.mpr h
  refine ⟨fun z ↦ ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩⟩
  · cases z with
    | root => exact ⟨_, ⟨open_rays.mem_nhds (Or.inl rfl), path_root⟩, root_nhds hu⟩
    | point x =>
      obtain ⟨V, ⟨hv, hp⟩, hs⟩ := (hc.path_connected_basis x).mem_iff.mp
        (embedding.continuous.continuousAt.preimage_mem_nhds hu)
      exact ⟨_, ⟨embedding.isOpenMap.image_mem_nhds hv, hp.image embedding.continuous⟩,
        image_subset_iff.mpr hs⟩
  rintro ⟨V, ⟨hv, _⟩, hs⟩
  exact mem_of_superset hv hs

/-- The root has a single basic neighbourhood. -/
theorem firstCountable_iff : FirstCountableTopology (PrivateStar X) ↔
    FirstCountableTopology X := by
  refine ⟨fun _ ↦ base_embedding.isInducing.firstCountableTopology, fun h ↦ ⟨?_⟩⟩
  have := PrivateExtension.firstCountable_iff.mpr h
  rintro (_ | x)
  · have he : 𝓝 (root : PrivateStar X) = 𝓟 rays :=
      le_antisymm (le_principal_iff.mpr (open_rays.mem_nhds (Or.inl rfl))) (fun _ ↦ root_nhds)
    rw [he]
    infer_instance
  rw [← embedding.map_nhds_eq]
  infer_instance

/-- At the root, closure is witnessed by a constant sequence. -/
theorem frechet_iff : FrechetUrysohnSpace (PrivateStar X) ↔ FrechetUrysohnSpace X := by
  refine ⟨fun _ ↦ base_embedding.isInducing.frechetUrysohnSpace, fun h ↦ ⟨?_⟩⟩
  have := PrivateExtension.frechet_iff.mpr h
  rintro S (_ | x) hx
  · obtain ⟨z, hz, hs⟩ := mem_closure_iff.mp hx _ open_rays (Or.inl rfl)
    exact ⟨fun _ ↦ z, fun _ ↦ hs,
      tendsto_nhds.mpr fun _ ho hr ↦ Eventually.of_forall fun _ ↦ rays_subset ho hr hz⟩
  have hcl : x ∈ closure (point ⁻¹' S) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨_, ⟨z, hz, rfl⟩, hs⟩ := mem_closure_iff.mp hx _ (open_point ho) (mem_image_of_mem _ hu)
    exact ⟨z, hz, hs⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hcl
  exact ⟨point ∘ u, hu, (embedding.continuous.tendsto x).comp ht⟩

/-- A sequentially closed set containing any shared leaf contains the root. -/
theorem sequential_iff : SequentialSpace (PrivateStar X) ↔ SequentialSpace X := by
  refine ⟨fun _ ↦ PointExtension.sequential_closed base_embedding, fun h ↦ ⟨?_⟩⟩
  have := PrivateExtension.sequential_iff.mpr h
  intro S hs
  refine isOpen_compl_iff.mp
    ⟨(hs.preimage embedding.continuous.seqContinuous).isClosed.isOpen_compl, ?_⟩
  intro hr x hx
  exact hr (hs (x := fun _ ↦ point (PrivateExtension.leaf x true)) (fun _ ↦ hx)
    (tendsto_nhds.mpr fun _ ho hy ↦ Eventually.of_forall fun _ ↦ ho.2 hy x))

/-- A set avoiding the open private extension has at most one point. -/
theorem scattered_iff : ScatteredSpace (PrivateStar X) ↔ ScatteredSpace X := by
  refine ⟨fun _ ↦ ScatteredSpace.of_injective base_embedding.injective
    base_embedding.continuous, fun h ↦ ?_⟩
  have := PrivateExtension.scattered_iff.mpr h
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases hm : (S ∩ range point).Nonempty
  · exact ScatteredSpace.exists_isolated_of_isOpenEmbedding embedding hm
  have he : S ⊆ {root} := by
    rintro (_ | x) hx
    · exact rfl
    exact (hm ⟨_, hx, mem_range_self x⟩).elim
  obtain ⟨z, hz⟩ := hs
  obtain rfl : z = root := he hz
  exact ⟨_, hz, univ, univ_mem, inter_subset_right.trans he⟩

/-- Every leaf accumulates at its own base point. -/
theorem limitPointCompact_iff :
    (∀ S : Set (PrivateStar X), S.Infinite → ∃ z, AccPt z (𝓟 S)) ↔
      (∀ S : Set X, S.Infinite → ∃ x, AccPt x (𝓟 S)) := by
  refine ⟨fun h S hs ↦ PointExtension.acc base_embedding
    (h _ (hs.image base_embedding.injective.injOn)), fun h S hs ↦ ?_⟩
  by_cases hl : ∃ x i, point (PrivateExtension.leaf x i) ∈ S
  · obtain ⟨x, i, hi⟩ := hl
    refine ⟨point (PrivateExtension.base x), ?_⟩
    rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot]
    exact mem_closure_iff.mpr fun _ ho hx ↦ ⟨_, ho.1.2 x hx i, hi, by simp⟩
  let f := point ∘ (PrivateExtension.base : X → PrivateExtension X)
  have hsub : S \ {root} ⊆ range f := by
    rintro (_ | (x | ⟨x, i⟩)) hz
    · exact (hz.2 rfl).elim
    · exact mem_range_self x
    exact (hl ⟨x, i, hz.1⟩).elim
  obtain ⟨x, hx⟩ := h _ ((hs.sdiff (finite_singleton root)).preimage hsub)
  refine ⟨f x, ?_⟩
  rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot,
    base_embedding.isEmbedding.closure_eq_preimage_closure_image] at hx
  rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot]
  refine closure_mono ?_ hx
  rintro _ ⟨y, ⟨hy, hne⟩, rfl⟩
  exact ⟨hy.1, fun he ↦ hne (base_embedding.injective he)⟩

end TopologyByExample.PrivateStar
