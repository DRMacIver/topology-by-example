/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NetworkWedge
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.FenceFanProperties
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.OmegaAxes
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.SparseTwin003
public import Mathlib.Topology.Order.T5

/-!
# Compact wedges of lexicographic Hilbert cubes

An open set at the tip misses points of only finitely many arms.
This gives compactness even with arbitrarily many arms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.ExceptionWedge

open Space

/-- Only finitely many compact arms remain to cover after covering the tip. -/
instance {X I : Type} [TopologicalSpace X] [CompactSpace X] {x : X} :
    CompactSpace (Space I false x) := by
  classical
  constructor
  apply isCompact_of_finite_subcover
  intro ι U ho h
  obtain ⟨a, ha⟩ := mem_iUnion.mp (h (mem_univ tip))
  let D := {i | ∀ y, arm i y ∈ U a}ᶜ
  have hd : D.Finite := (ho a).2 ha
  have hc (i : I) : Continuous (arm i : X → Space I false x) :=
    continuous_def.mpr fun _ hu ↦ hu.1 i
  have hk : IsCompact (⋃ i ∈ D, range (arm i : X → Space I false x)) :=
    hd.isCompact_biUnion fun i _ ↦ isCompact_range (hc i)
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho ((subset_univ _).trans h)
  refine ⟨insert a s, fun p _ ↦ ?_⟩
  by_cases hp : p ∈ U a
  · exact mem_biUnion (Finset.mem_insert_self _ _) hp
  have hm : p ∈ ⋃ i ∈ D, range (arm i : X → Space I false x) := by
    cases p with
    | tip => exact (hp ha).elim
    | pt i y =>
      have he : arm i y.val = (pt i y : Space I false x) := by simp [arm, y.property]
      exact mem_biUnion (show i ∈ D from fun hi ↦ hp (he ▸ hi y)) ⟨_, he⟩
  obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (hs hm)
  exact mem_biUnion (Finset.mem_insert_of_mem hi) hu

end TopologyByExample.ExceptionWedge

namespace TopologyByExample.LexCubeWedge

/-- Use the minimum of the lexicographic Hilbert cube as the tip. -/
def origin : LexicographicHilbertCube := ⊥

/-- At least continuum many copies give the cardinal of the indexing set. -/
theorem cardinality {I : Type} [Infinite I] (h : 𝔠 ≤ #I) :
    #(ExceptionWedge.Space I false origin) = #I :=
  ExceptionWedge.card (LexicographicHilbertCube.cardinality_continuum.le.trans h)

end TopologyByExample.LexCubeWedge
