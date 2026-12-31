/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWRegularCollectionwise
public import TopologyByExample.Theorems.AlphaCwhTypeCounts
public import TopologyByExample.Theorems.ClosureCovers
import TopologyByExample.Theorems.TinyBundle057
import all TopologyByExample.Theorems.AlphaCwhTypePseudo
import all TopologyByExample.Theorems.AlphaTypeOneTests

/-!
# Closed specialisations and covering properties of W-spaces

In a collectionwise Hausdorff W-space, shrink a member of a given
cover at a closed specialisation of each point. This gives
subcovers from covers by closures and compact neighbourhood closures
from weak local compactness or core-compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WSpace

open CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

/-- Countable metacompactness makes point closures countably compact.
In a Δ-space they are then compact. -/
theorem closed_delta_points [T0Space X] [CountablyMetacompactSpace X] (hd : DeltaSetSpace X)
    (x : X) : ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X) :=
  closedPoint_of_compact_closure_singleton x (Alpha.compact_delta hd
    (isCountablyCompact_closure_singleton_of_countablyMetacompact x))

variable [WSpace X] [CollectionwiseHausdorffSpace X]
  (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))

include pts

/-- Shrink a neighbourhood of a closed point. -/
theorem shrink_closed {p : X} (hc : IsClosed ({p} : Set X)) {U : Set X} (hu : IsOpen U)
    (hp : p ∈ U) : ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ closure V ⊆ U := by
  have hd : Disjoint (closure {p}) Uᶜ := by
    rw [hc.closure_eq]
    exact disjoint_compl_right.mono_left (singleton_subset_iff.mpr hp)
  obtain ⟨V, W, hv, hw, hpv, hW, hvw⟩ := separate_collectionwise pts hu.isClosed_compl hd
  exact ⟨V, hv, hpv rfl, fun _ hz ↦ by_contra fun hn ↦
    disjoint_left.mp (hvw.closure_left hw) hz (hW hn)⟩

/-- A neighbourhood of each point with closure in a single cover member. -/
private theorem shrink_cover {ι : Type*} {U : ι → Set X} (ho : ∀ i, IsOpen (U i))
    (hc : univ ⊆ ⋃ i, U i) (x : X) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∃ i, closure V ⊆ U i := by
  obtain ⟨p, hp, hc'⟩ := pts x
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ p))
  obtain ⟨V, hv, hpv, hs⟩ := shrink_closed pts hc' (ho i) hi
  exact ⟨V, hv, (specializes_iff_mem_closure.mpr hp).mem_open hv hpv, i, hs⟩

/-- Selections of closures give actual subcovers. -/
private theorem subcover {b : ClosureCoverSize} (h : ClosureCover b X)
    {ι : Type*} (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : univ ⊆ ⋃ i, U i) :
    ∃ s : Set ι, b.Small s ∧ univ ⊆ ⋃ i ∈ s, U i := by
  choose V hv hx i hi using shrink_cover pts ho hc
  obtain ⟨s, hs, hcov⟩ := h.elim V hv fun x ↦ ⟨x, hx x⟩
  refine ⟨i '' s, hs.image _, fun x _ ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := hcov x
  exact mem_iUnion₂.mpr ⟨i y, mem_image_of_mem _ hy, hi y hxy⟩

/-- Finite closure selections suffice for compactness. -/
theorem compact_of_quasi (h : QuasiHClosedSpace X) : CompactSpace X := by
  refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨s, hs, hcov⟩ := subcover pts (b := .finite) h U ho hc
  have hf : s.Finite := hs
  exact ⟨hf.toFinset, by simpa only [hf.mem_toFinset] using hcov⟩

/-- Countable closure selections suffice for paracompactness. -/
theorem para_of_almost (h : AlmostLindelofSpace X) : ParacompactSpace X := by
  have : LindelofSpace X := ⟨isLindelof_of_countable_subcover
    (fun U ho hc ↦ subcover pts (b := .countable) h U ho hc)⟩
  apply paracompactSpace_of_finite_local_cover
  intro U ho hc x
  have hs : univ ⊆ ⋃ i : U, i.val := by
    rw [iUnion_subtype, ← sUnion_eq_biUnion, hc]
  obtain ⟨V, hv, hx, i, hi⟩ := shrink_cover pts (fun i : U ↦ ho _ i.property) hs x
  exact ⟨V, hv, hx, {i.val}, finite_singleton _, singleton_subset_iff.mpr i.property,
    by rwa [sUnion_singleton]⟩

/-- A locally finite refinement combines the pointwise separations. -/
theorem pseudo_of_cp [CountablyParacompactSpace X] : PseudonormalSpace X := by
  apply pseudo_of_shrinks
  intro x F hf hd
  obtain ⟨U, V, hu, hv, hx, hF, huv⟩ := separate_collectionwise pts hf hd
  exact ⟨U, hu, hx rfl, (huv.closure_left hv).mono_right hF⟩

/-- Shrink at a closed specialisation inside a compact neighbourhood. -/
theorem relative_of_weak [WeaklyLocallyCompactSpace X] : LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨p, hp, hc⟩ := pts x
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds p
  obtain ⟨V, hv, hpv, hs⟩ := shrink_closed pts hc isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hn)
  exact ⟨V, hv, (specializes_iff_mem_closure.mpr hp).mem_open hv hpv,
    hk.of_isClosed_subset isClosed_closure (hs.trans interior_subset)⟩

/-- Shrink at a closed specialisation inside a set way below the space. -/
theorem relative_of_core [CoreCompactSpace X] : LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨p, hp, hc⟩ := pts x
  obtain ⟨U, hu, hy, hw⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ p (mem_univ p)
  obtain ⟨V, hv, hpv, hs⟩ := shrink_closed pts hc hu hy
  exact ⟨V, hv, (specializes_iff_mem_closure.mpr hp).mem_open hv hpv,
    SatQ.isCompact_of_wayBelowOpen hw hs (isOpen_univ.sdiff isClosed_closure)⟩

end TopologyByExample.WSpace
