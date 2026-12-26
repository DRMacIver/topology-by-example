/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements

/-!
# Restricting refinements to closed subspaces

Extend each open set by the exterior, adding the exterior itself to handle
the empty cover of the empty subspace. Keep only nonempty traces. Taking
traces can only decrease the number of sets through a point or meeting
a given neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

private def ambient (f : Y → X) (U : Set (Set Y)) : Set (Set X) :=
  insert (range f)ᶜ (kernImage f '' U)

private def traces (f : Y → X) (V : Set (Set X)) : Set (Set Y) :=
  {v ∈ Set.preimage f '' V | v.Nonempty}

private theorem ambient_open (hf : IsClosedEmbedding f) {U : Set (Set Y)}
    (ho : ∀ u ∈ U, IsOpen u) : ∀ u ∈ ambient f U, IsOpen u := by
  rintro _ (rfl | ⟨u, hu, rfl⟩)
  · exact hf.isClosed_range.isOpen_compl
  · exact isClosedMap_iff_kernImage.mp hf.isClosedMap (ho u hu)

private theorem ambient_cover (hf : IsClosedEmbedding f) {U : Set (Set Y)}
    (hc : ⋃₀ U = univ) : ⋃₀ ambient f U = univ := by
  apply eq_univ_of_forall
  intro x
  by_cases hx : x ∈ range f
  · obtain ⟨y, rfl⟩ := hx
    obtain ⟨u, hu, hy⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ y : y ∈ ⋃₀ U)
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem (kernImage f) hu),
      fun _ he ↦ hf.injective he ▸ hy⟩
  · exact mem_sUnion.mpr ⟨_, Or.inl rfl, hx⟩

private theorem restrict_refinement (hf : IsClosedEmbedding f) {U : Set (Set Y)} {V : Set (Set X)}
    (h : OpenRefinement (ambient f U) V) : OpenRefinement U (traces f V) := by
  constructor
  · rintro _ ⟨⟨v, hv, rfl⟩, -⟩
    exact (h.isOpen v hv).preimage hf.continuous
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨v, hv, hy⟩ := mem_sUnion.mp (h.cover.symm ▸ mem_univ (f y) : f y ∈ ⋃₀ V)
    exact mem_sUnion.mpr ⟨_, ⟨mem_image_of_mem (Set.preimage f) hv, ⟨y, hy⟩⟩, hy⟩
  · rintro _ ⟨⟨v, hv, rfl⟩, y, hy⟩
    obtain ⟨w, hw, hsub⟩ := h.refines v hv
    rcases hw with rfl | ⟨u, hu, rfl⟩
    · exact (hsub hy (mem_range_self y)).elim
    exact ⟨u, hu, subset_kernImage_iff.mp hsub⟩

private theorem restrict_cover {P : (ℕ → Set (Set X)) → Prop} {Q : (ℕ → Set (Set Y)) → Prop}
    (hf : IsClosedEmbedding f) (h : CoverRefinable X P)
    (hQ : ∀ V, P V → Q (fun n ↦ traces f (V n))) : CoverRefinable Y Q := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover _ (ambient_open hf ho) (ambient_cover hf hc)
  exact ⟨_, fun n ↦ restrict_refinement hf (hv n), hQ V hp⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem star (f : Y → X) (V : Set (Set X)) (y : Y) :
    {v ∈ traces f V | y ∈ v} ⊆ Set.preimage f '' {v ∈ V | f y ∈ v} := by
  rintro _ ⟨⟨⟨v, hv, rfl⟩, -⟩, hy⟩
  exact ⟨v, ⟨hv, hy⟩, rfl⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem touching (f : Y → X) (V : Set (Set X)) (t : Set X) :
    {v ∈ traces f V | (v ∩ f ⁻¹' t).Nonempty} ⊆
      Set.preimage f '' {v ∈ V | (v ∩ t).Nonempty} := by
  rintro _ ⟨⟨⟨v, hv, rfl⟩, -⟩, y, hy⟩
  exact ⟨v, ⟨hv, f y, hy⟩, rfl⟩

/-- Point-countable refinements restrict to closed subspaces. -/
public theorem metaLindelof (hf : IsClosedEmbedding f) (h : MetaLindelofSpace X) :
    MetaLindelofSpace Y :=
  restrict_cover hf h fun _ hv y ↦ ((hv (f y)).image _).mono (star f _ y)

/-- Locally countable refinements restrict to closed subspaces. -/
public theorem paraLindelof (hf : IsClosedEmbedding f) (h : ParaLindelofSpace X) :
    ParaLindelofSpace Y := by
  refine restrict_cover hf h fun _ hv y ↦ ?_
  obtain ⟨t, ht, hc⟩ := hv (f y)
  exact ⟨_, hf.continuous.continuousAt.preimage_mem_nhds ht, (hc.image _).mono (touching f _ t)⟩

/-- Star-finite refinements restrict to closed subspaces. -/
public theorem stronglyParacompact (hf : IsClosedEmbedding f) (h : StronglyParacompactSpace X) :
    StronglyParacompactSpace Y := by
  refine restrict_cover hf h fun _ hv ↦ ?_
  rintro _ ⟨⟨t, ht, rfl⟩, -⟩
  exact ((hv t ht).image _).subset (touching f _ t)

/-- Disjoint refinements restrict to closed subspaces. -/
public theorem ultraparacompact (hf : IsClosedEmbedding f) (h : UltraparacompactSpace X) :
    UltraparacompactSpace Y :=
  restrict_cover hf h fun _ hv y ↦ ((hv (f y)).image _).anti (star f _ y)

/-- Order one at some level passes to the same level in the trace. -/
public theorem subparacompact (hf : IsClosedEmbedding f) (h : SubparacompactSpace X) :
    SubparacompactSpace Y := by
  refine restrict_cover hf h fun _ hv y ↦ ?_
  obtain ⟨n, hn⟩ := hv (f y)
  exact ⟨n, (hn.image _).anti (star f _ y)⟩

/-- Finite order at some level passes to the same level in the trace. -/
public theorem submetacompact (hf : IsClosedEmbedding f) (h : SubmetacompactSpace X) :
    SubmetacompactSpace Y := by
  refine restrict_cover hf h fun _ hv y ↦ ?_
  obtain ⟨n, hn⟩ := hv (f y)
  exact ⟨n, (hn.image _).subset (star f _ y)⟩

/-- Trace the shrinking using the original cover as index set. -/
public theorem shrinking (hf : IsClosedEmbedding f) (h : ShrinkingSpace X) : ShrinkingSpace Y := by
  constructor
  intro U ho hc
  obtain ⟨W, hw, hcov⟩ := h.shrink _ (ambient_open hf ho) (ambient_cover hf hc)
  refine ⟨fun u ↦ f ⁻¹' W (kernImage f u), ?_, ?_⟩
  · intro u hu
    obtain ⟨hop, hsub⟩ := hw _ (Or.inr (mem_image_of_mem _ hu))
    exact ⟨hop.preimage hf.continuous, (closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage hf.continuous)).trans (subset_kernImage_iff.mp hsub)⟩
  intro y
  obtain ⟨v, hv, hy⟩ := hcov (f y)
  rcases hv with rfl | ⟨u, hu, rfl⟩
  · exact ((hw _ (Or.inl rfl)).2 (subset_closure hy) (mem_range_self y)).elim
  exact ⟨u, hu, hy⟩

end TopologyByExample.Subspaces
