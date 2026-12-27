/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.UnlinkedSets
public import TopologyByExample.Theorems.PlaneTopology.FrontierFibres
import TopologyByExample.Theorems.PlaneTopology.ContinuumLift
import TopologyByExample.Theorems.PlaneTopology.FilledComponents
import TopologyByExample.Theorems.PlaneTopology.MonotoneDomains
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import TauCetiPlane.Analysis.Normed.Module.FilledHull

/-!
# Unlinked preimages of disjoint boundary continua

Let a map on the closure of a domain parametrise the complement of a
full compact plane set. The preimages of disjoint subcontinua of the
boundary are unlinked. The first subcontinuum may itself enclose holes.
Filling these holes makes the circle lifting argument available without
capturing any further points on the outer boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Metric Set TauCeti Topology

namespace TopologyByExample

variable {K A B : Set ℂ}

/-- The filled hull of a closed subset of a full bounded plane set
adds only interior points of that plane set. -/
theorem filledHull_sdiff_subset_interior (hk : IsBounded K) (hu : IsPreconnected Kᶜ)
    (ha : A ⊆ K) (hc : IsClosed A) : filledHull A \ A ⊆ interior K :=
  interior_maximal (sdiff_subset.trans ((filledHull_mono ha).trans
    (filledHull_eq_of_isPreconnected_compl hk hu).le)) hc.isOpen_filledHull_sdiff

/-- In particular a continuum on the boundary disjoint from the first
stays disjoint after taking the latter's filled hull. -/
theorem disjoint_filledHull_of_subset_frontier (hk : IsBounded K) (hu : IsPreconnected Kᶜ)
    (ha : A ⊆ K) (hc : IsClosed A) (hb : B ⊆ frontier K) (hd : Disjoint A B) :
    Disjoint (filledHull A) B := by
  refine disjoint_left.mpr fun x hx hy ↦ (hb hy).2 ?_
  exact filledHull_sdiff_subset_interior hk hu ha hc
    ⟨hx, fun h ↦ disjoint_left.mp hd h hy⟩

/-- Over a connected part of the boundary avoiding a compact
subcontinuum, all boundary parameters stay in a single component
after deletion of the parameters of that subcontinuum. -/
theorem unlinkedOn_frontier_preimages {X : Type*} [MetricSpace X] [ProperSpace X]
    {D : Set X} [LocallyConnectedSpace (frontier D)] {F : X → ℂ}
    (hd : IsPreconnected D) (hb : IsBounded (frontier D))
    (hf : ContinuousOn F (closure D))
    (hproper : ∀ T ⊆ closure D, IsClosed T → IsClosed (F '' T))
    (hk : IsCompact K) (hu : IsPreconnected Kᶜ)
    (hbij : BijOn F D Kᶜ) (hm : MapsTo F (frontier D) K)
    (ha : A ⊆ K) (hak : IsCompact A) (hac : IsConnected A)
    (hb' : B ⊆ frontier K) (hbc : IsPreconnected B) (hdis : Disjoint A B) :
    UnlinkedOn (frontier D) (F ⁻¹' A) (F ⁻¹' B) := by
  have hsub := (filledHull_mono ha).trans
    (filledHull_eq_of_isPreconnected_compl hk.isBounded hu).le
  have hadd : B ⊆ K \ filledHull A := by
    have h := disjoint_filledHull_of_subset_frontier hk.isBounded hu ha hak.isClosed hb' hdis
    exact fun _ hy ↦ ⟨hk.isClosed.frontier_subset (hb' hy), disjoint_left.mp h.symm hy⟩
  have hkh : IsCompact (filledHull A) := isCompact_of_isClosed_isBounded
    hak.isClosed.isClosed_filledHull (hk.isBounded.subset hsub)
  have hl := hasCircleLiftsAtInfinity_of_isConnected hkh (isConnected_filledHull hac)
    (isConnected_compl_filledHull (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two)
      hak.isBounded).isPreconnected
  intro x hx y hy
  have hmem (u : X) (h : u ∈ frontier D ∩ F ⁻¹' B) :
      u ∈ frontier D \ F ⁻¹' filledHull A := ⟨h.1, (hadd h.2).2⟩
  have h := (mem_connectedComponentIn_frontier_sdiff_preimage_iff_of_lifts
    hd hb hf hproper hk.isClosed hbij hm hsub hkh.isClosed hl (hmem x hx) (hmem y hy)).mpr
      (hbc.subset_connectedComponentIn hx.2 hadd hy.2)
  exact connectedComponentIn_mono _ (sdiff_subset_sdiff_right
    (preimage_mono subset_filledHull)) h

end TopologyByExample
