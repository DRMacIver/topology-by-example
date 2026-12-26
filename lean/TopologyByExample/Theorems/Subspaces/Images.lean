/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.Subspaces.Core
import Mathlib.Topology.Irreducible

/-!
# The image of an embedding under hypotheses on its source and target

These criteria concern the given map. The two spaces may be empty.
Discrete subspaces of a Tᴅ space and weakly locally compact subspaces of a KC
space are both locally closed. The latter assertion uses compact neighbourhoods
without assuming that the ambient space is Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Subspaces

variable {Y X : Type*} [TopologicalSpace Y] [TopologicalSpace X] {f : Y → X} {s : Set X}

/-- Each point of a discrete set can be isolated where that point is closed. -/
theorem locallyClosed_of_discrete [TDSpace X] (h : IsDiscrete s) :
    IsLocallyClosed s := by
  refine isLocallyClosed_iff_isLocallyClosedAt.mpr fun x hx ↦ ?_
  apply ((TDSpace.isLocallyClosed_singleton x).isLocallyClosedAt (mem_singleton x)).congr
  rw [← nhdsWithin_eq_iff_eventuallyEqSet, h.nhdsWithin x hx, nhdsWithin_singleton]

/-- Compact neighbourhoods of the subspace are closed in the ambient KC space. -/
theorem locallyClosed_of_weaklyLocallyCompact [KCSpace X] [WeaklyLocallyCompactSpace s] :
    IsLocallyClosed s := by
  refine isLocallyClosed_iff_isLocallyClosedAt.mpr fun x hx ↦ ?_
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds (⟨x, hx⟩ : s)
  rw [IsInducing.subtypeVal.nhds_eq_comap, Filter.mem_comap] at hk
  obtain ⟨U, hu, h⟩ := hk
  refine ⟨U, hu, Subtype.val '' K,
    KCSpace.isClosed_of_isCompact _ (hc.image continuous_subtypeVal), ?_⟩
  ext z
  exact ⟨fun ⟨hz, hy⟩ ↦ ⟨hz, ⟨z, hy⟩, h hz, rfl⟩,
    fun ⟨hz, t, _, eq⟩ ↦ ⟨hz, eq ▸ t.property⟩⟩

/-- Closed sets in a partition topology are also open. -/
theorem open_of_partition [PartitionTopologySpace X] (h : IsClosed s) : IsOpen s :=
  isClosed_compl_iff.mp (PartitionTopologySpace.closed _ h.isOpen_compl)

/-- A somewhere dense subset of a hyperconnected space is dense. -/
theorem dense_of_somewhereDense [PreirreducibleSpace X] (h : ¬ IsNowhereDense s) : Dense s := by
  have hi := isOpen_interior.dense (ne_empty_iff_nonempty.mp h)
  exact fun x ↦ closure_minimal interior_subset isClosed_closure (hi x)

namespace Images

omit [TopologicalSpace Y] in
/-- In an indiscrete space any nonempty image is dense. -/
theorem indiscrete (hy : ¬ IsEmpty Y) (hx : IndiscreteTopology X) : DenseRange f := by
  have := not_isEmpty_iff.mp hy
  exact dense_indiscrete (range_nonempty f)

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- The image of a nonempty space in a subsingleton is the whole space. -/
theorem onto (hy : ¬ IsEmpty Y) (hx : Subsingleton X) : Function.Surjective f := by
  obtain ⟨y⟩ := not_isEmpty_iff.mp hy
  exact fun _ ↦ ⟨y, hx.elim _ _⟩

/-- A compact embedding into a KC space is closed. -/
theorem compactKC (hf : IsEmbedding f) (hy : CompactSpace Y) (hx : KCSpace X) :
    IsClosedEmbedding f :=
  ⟨hf, hx.isClosed_of_isCompact _ (isCompact_range hf.continuous)⟩

/-- A countably compact embedding into a strongly KC space is closed. -/
theorem countablyCompact (hf : IsEmbedding f) (hy : CountablyCompactSpace Y)
    (hx : StronglyKCSpace X) : IsClosedEmbedding f := by
  refine ⟨hf, ?_⟩
  simpa only [image_univ] using hx.out _ (hy.isCountablyCompact_univ.image hf.continuous)

/-- Use the defining compact Hausdorff test for a weak Hausdorff space. -/
theorem compactWeakHausdorff (hf : IsEmbedding f) (hy : CompactSpace Y) (ht : T2Space Y)
    (hx : WeakHausdorffSpace X) : IsClosedEmbedding f :=
  ⟨hf, WeakHausdorffSpace.isClosed_range hf.continuous⟩

/-- R₁ suffices for compactness of the closure of a compact image. -/
theorem compactClosure (hf : IsEmbedding f) (hy : CompactSpace Y) (hx : R1Space X) :
    IsCompact (closure (range f)) :=
  (isCompact_range hf.continuous).closure

/-- A discrete image is locally closed in a Tᴅ space. -/
theorem discrete (hf : IsEmbedding f) (hy : DiscreteTopology Y) (hx : TDSpace X) :
    IsLocallyClosed (range f) :=
  locallyClosed_of_discrete hf.isInducing.isDiscrete_range

omit [TopologicalSpace Y] in
/-- A nonopen locally closed singleton is nowhere dense. -/
theorem singleNowhere (hl : IsLocallyClosed (range f)) (ho : ¬ IsOpen (range f))
    (hy : Subsingleton Y) : IsNowhereDense (range f) :=
  (open_or_nowhereDense (subsingleton_range f) hl).resolve_left ho

/-- The alternative for a locally closed singleton which is somewhere dense. -/
theorem singleOpen (hf : IsEmbedding f) (hl : IsLocallyClosed (range f))
    (hn : ¬ IsNowhereDense (range f)) (hy : Subsingleton Y) : IsOpenEmbedding f :=
  ⟨hf, (open_or_nowhereDense (subsingleton_range f) hl).resolve_right hn⟩

/-- Transfer compact neighbourhoods to the image. -/
theorem weaklyLocallyCompact (hf : IsEmbedding f) (hy : WeaklyLocallyCompactSpace Y)
    (hx : KCSpace X) : IsLocallyClosed (range f) := by
  have := hf.toHomeomorph.isOpenQuotientMap.weaklyLocallyCompactSpace
  exact locallyClosed_of_weaklyLocallyCompact

/-- A proper discrete image in a connected T₁ space is nowhere dense. -/
theorem properDiscrete (hf : IsEmbedding f) (hp : ¬ Function.Surjective f)
    (hy : DiscreteTopology Y) (hc : PreconnectedSpace X) (ht : T1Space X) :
    IsNowhereDense (range f) :=
  nowhereDense_of_discrete hf.isInducing.isDiscrete_range (mt range_eq_univ.mp hp) (.inr ht)

/-- Closedness of the discrete subspace suffices in place of the T₁ hypothesis. -/
theorem closedDiscrete (hf : IsClosedEmbedding f) (hp : ¬ Function.Surjective f)
    (hy : DiscreteTopology Y) (hc : PreconnectedSpace X) : IsNowhereDense (range f) :=
  nowhereDense_of_discrete hf.isInducing.isDiscrete_range (mt range_eq_univ.mp hp)
    (.inl hf.isClosed_range)

/-- A nonempty clopen image in a connected space fills the space. -/
theorem clopen (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f)
    (hy : ¬ IsEmpty Y) (hx : PreconnectedSpace X) : Function.Surjective f := by
  have := not_isEmpty_iff.mp hy
  exact range_eq_univ.mp (IsClopen.eq_univ ⟨hc.isClosed_range, ho.isOpen_range⟩ (range_nonempty f))

end Images

end TopologyByExample.Subspaces
