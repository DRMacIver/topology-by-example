/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointClosures
public import TopologyByExample.Theorems.ClosedPointCovering
public import TopologyByExample.Theorems.CompactClassesDimension
import TopologyByExample.Theorems.DimensionSmallClasses
import TopologyByExample.Theorems.EscapePointCriteria
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.MengerClosed
import Mathlib.Tactic.TypeStar

/-!
# Compact point closures and closed specialisations

In a T₀ space compactness of singleton closures supplies closed specialisations.
They suffice for several criteria for closed discrete kernels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactPointClosures

variable {X : Type*} [TopologicalSpace X]

/-- In an R₀ space the points of a singleton closure are indistinguishable. -/
theorem of_r0 [R0Space X] : CompactPointClosures X :=
  fun _ ↦ isCompact_closure_singleton

/-- A dense singleton has the whole space as its closure. -/
theorem compact_of_generic [h : HasGenericPoint X] (hc : CompactPointClosures X) :
    CompactSpace X := by
  obtain ⟨x, hx⟩ := HasGenericPoint.iff_dense.mp h
  exact ⟨hx.closure_eq ▸ hc x⟩

section Dimension

variable [FiniteDimensionalSpace X]

/-- A singleton that is open or closed has a closed specialisation. -/
theorem of_half (h : THalfSpace X) : CompactPointClosures X := by
  obtain ⟨_, hd⟩ := FiniteDimensionalSpace.out (X := X)
  exact TailDimension.compact_singleton_half hd h

variable [CountablyMetacompactSpace X]

/-- Countable-dimensional layers supply the closed classes in the quotient. -/
theorem of_layers [CountableDimensionalSpace X] : CompactPointClosures X := by
  obtain ⟨_, hd⟩ := FiniteDimensionalSpace.out (X := X)
  exact TailDimension.compact_singleton_layers hd

/-- A countable dispersion set supplies the closed classes in the quotient. -/
theorem of_dispersion [HasCountableDispersionSet X] : CompactPointClosures X := by
  obtain ⟨_, hd⟩ := FiniteDimensionalSpace.out (X := X)
  exact TailDimension.compact_singleton_dispersion hd

/-- Excluding convergent injections also suffices. -/
theorem of_noSequence (h : ¬HasNontrivialConvergentSequence X) : CompactPointClosures X :=
  Escape.compact_point_of_minimal (MinimalCompact.closedClass (.inr h))

end Dimension

variable [T0Space X] (hc : CompactPointClosures X)
include hc

/-- Compact point closures in a T₀ space supply closed specialisations. -/
theorem closed (x : X) : ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X) :=
  closedPoint_of_compact_closure_singleton x (hc x)

/-- A formulation in terms of the subspace of closed points. -/
theorem points (x : X) : ∃ y ∈ closedPoints X, x ⤳ y := by
  obtain ⟨p, hp, hcl⟩ := hc.closed x
  exact ⟨p, hcl, specializes_iff_mem_closure.mpr hp⟩

/-- One closed point exists as soon as the space is nonempty. -/
theorem hasClosedPoint (hne : ¬IsEmpty X) : HasClosedPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨p, -, hp⟩ := hc.closed x
  exact ⟨p, hp⟩

/-- Closed specialisations let limit point compactness imply countable compactness. -/
theorem countablyCompact (h : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X := by
  refine countablyCompact_of_limitPointCompact_closedPoints finite_empty (fun x ↦ ?_) h
  obtain ⟨p, hp, hcl⟩ := hc.closed x
  exact ⟨p, hp, .inl hcl⟩

/-- In a Menger space use a closed discrete kernel on the closed points. -/
theorem vanDouwen_of_menger (h : CoverGames.Wins .point .fin .sequence X) :
    VanDouwenDSpace X :=
  VanDouwenDSpace.of_menger_closedPoints hc.points h

/-- Restrict the network to the closed points. -/
theorem vanDouwen_of_network [SigmaLocallyFiniteNetwork X] : VanDouwenDSpace X :=
  VanDouwenDSpace.of_network_closedPoints hc.points

/-- In a C-space the closed points themselves form a discrete kernel. -/
theorem vanDouwen_of_cSpace [CSpace X] : VanDouwenDSpace X :=
  VanDouwenDSpace.of_cSpace_closedPoints hc.points

/-- A point-countable refinement by sets way below the whole space supplies a kernel. -/
theorem vanDouwen_of_meta_core [MetaLindelofSpace X] [CoreCompactSpace X] :
    VanDouwenDSpace X :=
  VanDouwenDSpace.of_meta_core hc.closed

/-- The interiors of compact neighbourhoods also work in the meta-Lindelöf case. -/
theorem vanDouwen_of_meta_weak [MetaLindelofSpace X] [WeaklyLocallyCompactSpace X] :
    VanDouwenDSpace X :=
  VanDouwenDSpace.of_meta_weak hc.closed

end TopologyByExample.CompactPointClosures
