/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Subspaces.Core
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Wip.Subspaces.Cubes
public import TopologyByExample.Wip.Subspaces.CWArens
public import TopologyByExample.Wip.Subspaces.Extensions
public import TopologyByExample.Wip.Subspaces.Fort
public import TopologyByExample.Wip.Subspaces.FortPower
public import TopologyByExample.Wip.Subspaces.FSpace
public import TopologyByExample.Wip.Subspaces.Grid
public import TopologyByExample.Wip.Subspaces.Leaves
public import TopologyByExample.Wip.Subspaces.MarkedSums
public import TopologyByExample.Wip.Subspaces.PairSeeds
public import TopologyByExample.Wip.Subspaces.Rationals
public import TopologyByExample.Wip.Subspaces.Retract
public import TopologyByExample.Wip.Subspaces.Shifts
public import TopologyByExample.Wip.Subspaces.Stonean

/-!
# Relations between an ambient space and a subspace

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SubspaceExperiment

variable {X : Type*} [TopologicalSpace X] {Y : Set X}

/-- A dense subset is locally closed precisely when open. -/
theorem locallyClosed_iff_open (hd : Dense Y) : IsLocallyClosed Y ↔ IsOpen Y := by
  refine ⟨?_, IsOpen.isLocallyClosed⟩
  rintro ⟨U, F, ho, hf, eq⟩
  have h : F = univ := eq_univ_of_forall fun x ↦
    closure_minimal (show Y ⊆ F by rw [eq]; exact inter_subset_right) hf (hd x)
  rwa [eq, h, inter_univ]

/-- Closed dense subspaces are the entire space. -/
theorem eq_univ (hc : IsClosed Y) (hd : Dense Y) : Y = univ :=
  hc.closure_eq.symm.trans hd.closure_eq

/-- An open nowhere dense subspace is empty. -/
theorem eq_empty (ho : IsOpen Y) (hn : IsNowhereDense Y) : Y = ∅ :=
  Set.eq_empty_of_subset_empty (hn ▸ interior_maximal subset_closure ho :
    Y ⊆ (∅ : Set X))

/-- Compact ambient spaces give compact closures without separation assumptions. -/
theorem compact_closure [CompactSpace X] (Y : Set X) : IsCompact (closure Y) :=
  isClosed_closure.isCompact

/-- For a dense inclusion compact closure tests compactness of the ambient space. -/
theorem dense_compact (hd : Dense Y) : IsCompact (closure Y) ↔ CompactSpace X := by
  rw [hd.closure_eq, isCompact_univ_iff]

/-- For a closed inclusion compact closure tests compactness of the subspace. -/
theorem closed_compact (hc : IsClosed Y) : IsCompact (closure Y) ↔ CompactSpace Y := by
  rw [hc.closure_eq, isCompact_iff_compactSpace]

/-- Compact subspaces of Hausdorff spaces are closed. -/
theorem closed_of_compact [T2Space X] [CompactSpace Y] : IsClosed Y :=
  (isCompact_iff_compactSpace.mpr inferInstance : IsCompact Y).isClosed

/-- Local compactness descends to locally closed subsets. -/
theorem locallyCompact [LocallyCompactSpace X] (h : IsLocallyClosed Y) :
    LocallyCompactSpace Y := h.locallyCompactSpace

/-- Discrete subspaces are locally closed as soon as singletons are locally closed. -/
theorem locallyClosed_of_discrete [TDSpace X] (h : IsDiscrete Y) :
    IsLocallyClosed Y := by
  refine isLocallyClosed_iff_isLocallyClosedAt.mpr fun x hx ↦ ?_
  apply ((TDSpace.isLocallyClosed_singleton x).isLocallyClosedAt (mem_singleton x)).congr
  rw [← nhdsWithin_eq_iff_eventuallyEqSet, h.nhdsWithin x hx, nhdsWithin_singleton]

/-- Compact neighbourhoods in a subspace of a KC space are closed in the ambient space. -/
theorem locallyClosed_of_weaklyLocallyCompact [KCSpace X] [WeaklyLocallyCompactSpace Y] :
    IsLocallyClosed Y := by
  refine isLocallyClosed_iff_isLocallyClosedAt.mpr fun x hx ↦ ?_
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds (⟨x, hx⟩ : Y)
  rw [IsInducing.subtypeVal.nhds_eq_comap, Filter.mem_comap] at hk
  obtain ⟨U, hu, h⟩ := hk
  refine ⟨U, hu, Subtype.val '' K,
    KCSpace.isClosed_of_isCompact _ (hc.image continuous_subtypeVal), ?_⟩
  ext z
  exact ⟨fun ⟨hz, hy⟩ ↦ ⟨hz, ⟨z, hy⟩, h hz, rfl⟩,
    fun ⟨hz, t, _, eq⟩ ↦ ⟨hz, eq ▸ t.property⟩⟩

/-- With compact closure in a Hausdorff space, local closedness gives local compactness. -/
theorem locallyCompact_of_compactClosure [T2Space X] (h : IsLocallyClosed Y)
    (hc : IsCompact (closure Y)) : LocallyCompactSpace Y := by
  let : CompactSpace (closure Y) := isCompact_iff_compactSpace.mp hc
  exact (IsOpenEmbedding.inclusion subset_closure
    (isLocallyClosed_iff_isOpen_preimage_val_closure.mp h)).locallyCompactSpace

/-- The Stone–Čech compactification of an extremally disconnected space is extremally
disconnected. Extend the Boolean indicator of the closure of the trace of an open set. -/
theorem stoneCech_extremallyDisconnected [ExtremallyDisconnected X] :
    ExtremallyDisconnected (StoneCech X) where
  open_closure U ho := by
    let e : X → StoneCech X := stoneCechUnit
    have hd : DenseRange e := denseRange_stoneCechUnit
    have he : Continuous e := continuous_stoneCechUnit
    have hc : IsClopen (closure (e ⁻¹' U)) :=
      ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ (ho.preimage he)⟩
    have hb := (continuous_boolIndicator_iff_isClopen _).mpr hc
    let V := stoneCechExtend hb ⁻¹' {true}
    have hv : IsClopen V := (continuous_bool_rng true).mp (continuous_stoneCechExtend hb)
    have ht : e ⁻¹' V = closure (e ⁻¹' U) := by
      unfold V e
      rw [← preimage_comp, stoneCechExtend_extends, preimage_boolIndicator_true]
    have h₁ : U ⊆ V := (hd.subset_closure_image_preimage_of_isOpen ho).trans <|
      closure_minimal (image_subset_iff.mpr (ht.symm ▸ subset_closure)) hv.isClosed
    have h₂ : V ⊆ closure U := by
      refine (hd.subset_closure_image_preimage_of_isOpen hv.isOpen).trans <|
        closure_minimal (image_subset_iff.mpr ?_) isClosed_closure
      rw [ht]
      exact closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage he)
    rw [Subset.antisymm (closure_minimal h₁ hv.isClosed) h₂]
    exact hv.isOpen

/-- A Tychonoff extremally disconnected space embeds densely in a Stonean compactum. -/
theorem dense_stonean [T35Space X] [ExtremallyDisconnected X] :
    IsEmbedding (stoneCechUnit : X → StoneCech X) ∧
    DenseRange (stoneCechUnit : X → StoneCech X) ∧
    CompactSpace (StoneCech X) ∧ T2Space (StoneCech X) ∧ ExtremallyDisconnected (StoneCech X) :=
  ⟨isEmbedding_stoneCechUnit, denseRange_stoneCechUnit, inferInstance, inferInstance,
    stoneCech_extremallyDisconnected⟩

end TopologyByExample.SubspaceExperiment
