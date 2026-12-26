/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Subspaces.Core

/-!
# Distinguished points and subsets under inclusion

Density forces an image to contain all the isolated points of its ambient
space. For the converse, the T₁ assumption ensures that a singleton trace
of an open set cannot be dense in anything larger than the singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- Compose an injective convergent sequence with the inclusion. -/
theorem sequence_up [h : HasNontrivialConvergentSequence Y] (hf : IsEmbedding f) :
    HasNontrivialConvergentSequence X := by
  obtain ⟨g, y, hi, ht⟩ := h.out
  exact ⟨f ∘ g, f y, hf.injective.comp hi, (hf.continuous.tendsto _).comp ht⟩

/-- A copy of βℕ in the subspace is also a copy in the ambient space. -/
theorem betaNat_up [h : ContainsBetaNat Y] (hf : IsEmbedding f) : ContainsBetaNat X := by
  obtain ⟨g, hg⟩ := h.out
  exact ⟨_, hf.comp hg⟩

/-- Isolated points of an open subspace are isolated in the ambient space. -/
theorem isolated_open [h : HasIsolatedPoint Y] (hf : IsOpenEmbedding f) : HasIsolatedPoint X := by
  obtain ⟨y, hy⟩ := h.exists_isOpen_singleton
  exact ⟨f y, by simpa only [image_singleton] using hf.isOpenMap _ hy⟩

/-- Closed points of a closed subspace are closed in the ambient space. -/
theorem closedPoint_closed [h : HasClosedPoint Y] (hf : IsClosedEmbedding f) :
    HasClosedPoint X := by
  obtain ⟨y, hy⟩ := h.exists_isClosed
  exact ⟨f y, by simpa only [image_singleton] using hf.isClosedMap _ hy⟩

/-- An ambient isolated point has an isolated preimage if it belongs to the image. -/
private theorem isolated_trace (hf : IsEmbedding f) {x : X} (hx : x ∈ range f)
    (ho : IsOpen ({x} : Set X)) : HasIsolatedPoint Y := by
  obtain ⟨y, rfl⟩ := hx
  refine ⟨y, ?_⟩
  rw [← hf.injective.preimage_image {y}, image_singleton]
  exact ho.preimage hf.continuous

/-- A dense subspace contains every isolated point. -/
theorem isolated_dense [h : HasIsolatedPoint X] (hf : IsEmbedding f) (hd : DenseRange f) :
    HasIsolatedPoint Y := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨_, rfl, hy⟩ := hd.inter_open_nonempty _ hx (singleton_nonempty x)
  exact isolated_trace hf hy hx

/-- An open set with a singleton trace on a dense subspace is itself a singleton in a T₁ space. -/
theorem isolated_of_dense [T1Space X] [h : HasIsolatedPoint Y] (hf : IsEmbedding f)
    (hd : DenseRange f) : HasIsolatedPoint X := by
  obtain ⟨y, hy⟩ := h.exists_isOpen_singleton
  obtain ⟨U, hu, he⟩ := hf.isOpen_iff.mp hy
  have hs := hd.subset_closure_image_preimage_of_isOpen hu
  rw [he, image_singleton, isClosed_singleton.closure_eq] at hs
  have hh : y ∈ f ⁻¹' U := he.symm.subset (mem_singleton y)
  exact ⟨f y, (hs.antisymm (singleton_subset_iff.mpr hh)) ▸ hu⟩

/-- A somewhere dense subspace of a scattered space has an isolated point. -/
theorem isolated_of_scattered [ScatteredSpace X] (hf : IsEmbedding f)
    (hn : ¬IsNowhereDense (range f)) : HasIsolatedPoint Y := by
  obtain ⟨x, hx, U, hu, hsub⟩ := ScatteredSpace.exists_isolated
    (ne_empty_iff_nonempty.mp (show interior (closure (range f)) ≠ ∅ from hn))
  have ho : IsOpen ({x} : Set X) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro _ rfl
    exact Filter.mem_of_superset (Filter.inter_mem hu (isOpen_interior.mem_nhds hx)) hsub
  obtain ⟨_, rfl, hy⟩ := mem_closure_iff.mp (interior_subset hx) _ ho (mem_singleton _)
  exact isolated_trace hf hy ho

/-- A locally closed discrete image with nonempty interior yields an isolated point. -/
theorem isolated_of_locallyClosed [DiscreteTopology Y] (hf : IsEmbedding f)
    (hl : IsLocallyClosed (range f)) (hn : ¬IsNowhereDense (range f)) : HasIsolatedPoint X := by
  obtain ⟨x, -, hx⟩ := isolated_of_discrete hf.isInducing.isDiscrete_range hl hn
  exact ⟨x, hx⟩

/-- A nonempty open subspace contains an ambient generic point. -/
theorem generic_open [h : HasGenericPoint X] (hf : IsOpenEmbedding f) (he : ¬ IsEmpty Y) :
    HasGenericPoint Y := by
  obtain ⟨y⟩ := not_isEmpty_iff.mp he
  obtain ⟨x, hx⟩ := h.out
  obtain ⟨z, rfl⟩ := (hx (f y)).mem_open hf.isOpen_range (mem_range_self y)
  exact ⟨z, fun w ↦ hf.isInducing.specializes_iff.mp (hx _)⟩

/-- A nonempty closed subspace contains an ambient focal point. -/
theorem focal_closed [h : HasFocalPoint X] (hf : IsClosedEmbedding f) (he : ¬ IsEmpty Y) :
    HasFocalPoint Y := by
  obtain ⟨y⟩ := not_isEmpty_iff.mp he
  obtain ⟨x, hx⟩ := h.out
  obtain ⟨z, rfl⟩ := (hx (f y)).mem_closed hf.isClosed_range (mem_range_self y)
  exact ⟨z, fun w ↦ hf.isInducing.specializes_iff.mp (hx _)⟩

/-- A nondiscrete subspace of an almost discrete space retains exactly one nonisolated point. -/
theorem almostDiscrete [h : AlmostDiscreteSpace X] (hf : IsEmbedding f)
    (hd : ¬ DiscreteTopology Y) : AlmostDiscreteSpace Y := by
  obtain ⟨p, -, hp⟩ := h.exists_not_isOpen_singleton
  have ho (z : Y) (hz : f z ≠ p) : IsOpen ({z} : Set Y) := by
    rw [← hf.injective.preimage_image {z}, image_singleton]
    exact (hp _ hz).preimage hf.continuous
  rw [discreteTopology_iff_isOpen_singleton] at hd
  obtain ⟨y, hy⟩ := not_forall.mp hd
  have he : f y = p := by_contra fun hn ↦ hy (ho y hn)
  exact ⟨y, hy, fun z hz ↦ ho z (he ▸ hf.injective.ne hz)⟩

open Cardinal in
/-- Closed embeddings preserve closed discrete sets of cardinality at least the continuum. -/
theorem closedDiscrete {A B : Type} [TopologicalSpace A] [TopologicalSpace B] {g : A → B}
    (hg : IsClosedEmbedding g)
    (h : ∃ s : Set A, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) :
    ∃ t : Set B, IsClosed t ∧ IsDiscrete t ∧ 𝔠 ≤ #t := by
  obtain ⟨s, hc, hd, hs⟩ := h
  exact ⟨_, hg.isClosedMap _ hc, hd.image hg.isInducing,
    hs.trans (mk_le_of_injective (hg.isEmbedding.homeomorphImage s).injective)⟩

end TopologyByExample.Subspaces
