/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCwhTypeShrink
public import TopologyByExample.Theorems.FiniteLocalCover
public import TopologyByExample.Theorems.THalfClosedPoints
public import TopologyByExample.Theorems.OrbitHeight
public import TopologyByExample.Spaces.FixedPointPseudocircle

/-!
# Local finite covering at compact sets of countable character

Use the outer base of a compact witness to keep the closure of an open
neighbourhood inside a finite part of an open cover. In a Lindelöf
space this gives a locally finite refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

/-- Comparable points in a single orbit are equal under these hypotheses. -/
theorem closed_orbit_points [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    (x : X) : ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X) := by
  obtain ⟨p, hp, hmin⟩ := exists_specMinimal_of_torsion_finitelyManyOrbits
    (singleton_nonempty x).closure
  exact ⟨p, hp, isClosed_of_closure_subset fun y hy ↦ hmin y
    (closure_minimal (singleton_subset_iff.mpr hp) isClosed_closure hy) hy⟩

/-- The fixed-point property gives a closed specialisation. -/
theorem closed_fixed_points [FixedPointProperty X] (x : X) :
    ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X) := by
  obtain ⟨p, hp, hc⟩ := FixedPointProperty.closed_specialization x
  exact ⟨p, specializes_iff_mem_closure.mp hp, hc⟩

variable [CollectionwiseHausdorffSpace X] [LindelofSpace X]

/-- Finitely many members of the cover contain the compact witness's
closure. Shrink around the witness to stay inside this finite union. -/
theorem paracompact_of_type (h : PointwiseCountableType X)
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    ParacompactSpace X := by
  have hcrit : ClosureCriteria X := ⟨pts, fun hf hh ↦ hf.isLindelof.isCompact hh⟩
  apply paracompactSpace_of_finite_local_cover
  intro U ho hc x
  obtain ⟨K, hx, hk, hb⟩ := h x
  obtain ⟨V, hv, hfin, hcov⟩ := (hcrit.compactClosure_of_compact hk).elim_finite_subcover_image
    ho (by rw [← sUnion_eq_biUnion, hc]; exact subset_univ _)
  rw [← sUnion_eq_biUnion] at hcov
  have hs := separate_of_outer_character pts hk hb
    (isOpen_sUnion fun _ hV ↦ ho _ (hv hV)).isClosed_compl (disjoint_compl_right.mono_left hcov)
  obtain ⟨W, T, hw, ht, hkw, hft, hwt⟩ := hs
  exact ⟨W, hw, hkw hx, V, hfin, hv, fun _ hy ↦ by_contra fun hn ↦
    disjoint_left.mp (hwt.closure_left ht) hy (hft hn)⟩

/-- Use a closed point in every singleton closure of a D-space. -/
theorem paracompact_type_dSpace (h : PointwiseCountableType X) (hd : VanDouwenDSpace X) :
    ParacompactSpace X :=
  paracompact_of_type h (ClosureCriteria.dSpace hd).pts

/-- Use closed specialisations in a T₁⁄₂ space. -/
theorem paracompact_type_tHalf (h : PointwiseCountableType X) (ht : THalfSpace X) :
    ParacompactSpace X :=
  paracompact_of_type h ht.closedPoint

/-- Use closed specialisations in a space with the fixed-point property. -/
theorem paracompact_type_fixed [FixedPointProperty X] (h : PointwiseCountableType X) :
    ParacompactSpace X :=
  paracompact_of_type h closed_fixed_points

/-- Use finite orbit height in a T₀ space. -/
theorem paracompact_type_orbits [T0Space X] [TorsionHomeomorphismGroup X]
    [FinitelyManyOrbitsSpace X] (h : PointwiseCountableType X) : ParacompactSpace X :=
  paracompact_of_type h closed_orbit_points

/-- In a countably metacompact space every point closure is countably
compact and hence compact by the Lindelöf hypothesis. -/
theorem paracompact_type_meta [T0Space X] [CountablyMetacompactSpace X]
    (h : PointwiseCountableType X) : ParacompactSpace X :=
  paracompact_of_type h fun x ↦ closedPoint_of_compact_closure_singleton x
    (isClosed_closure.isLindelof.isCompact
      (isCountablyCompact_closure_singleton_of_countablyMetacompact x))

end TopologyByExample.CollectionwiseHausdorffSpace
