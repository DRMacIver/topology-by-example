/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCovers
public import TopologyByExample.Theorems.StickyKernels
import Mathlib.Tactic.TypeStar

/-!
# Closed specialisations and point-countable covers

Fixed points, a finite orbit decomposition with periodic homeomorphisms,
or closed compact neighbourhoods supply closed specialisations for the
point-countable cover criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.VanDouwenDSpace

variable {X : Type*} [TopologicalSpace X] [MetaLindelofSpace X]

omit [MetaLindelofSpace X] in
private theorem fixed [FixedPointProperty X] (x : X) :
    ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X) := by
  obtain ⟨y, hxy, hy⟩ := FixedPointProperty.closed_specialization x
  exact ⟨y, specializes_iff_mem_closure.mp hxy, hy⟩

/-- Fixed points and core-compactness give discrete kernels in meta-Lindelöf spaces. -/
theorem of_meta_core_fixed [FixedPointProperty X] [CoreCompactSpace X] :
    VanDouwenDSpace X :=
  of_meta_core fixed

/-- The fixed-point variant for compact neighbourhoods. -/
theorem of_meta_weak_fixed [FixedPointProperty X] [WeaklyLocallyCompactSpace X] :
    VanDouwenDSpace X :=
  of_meta_weak fixed

variable [T0Space X]

/-- Closed compact neighbourhoods give compact point closures. -/
theorem of_meta_local [LocallyRelativelyCompactSpace X] : VanDouwenDSpace X :=
  of_meta_weak fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_locallyRelativelyCompact x)

variable [FinitelyManyOrbitsSpace X] [TorsionHomeomorphismGroup X]

omit [MetaLindelofSpace X] in
private theorem orbits (x : X) : ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X) := by
  obtain ⟨y, hy, hxy⟩ := OrbitCovers.points x
  exact ⟨y, specializes_iff_mem_closure.mp hxy, hy⟩

/-- Finitely many orbits and periodicity suffice in the core-compact case. -/
theorem of_meta_core_orbits [CoreCompactSpace X] : VanDouwenDSpace X :=
  of_meta_core orbits

/-- Finitely many orbits and periodicity suffice in the compact neighbourhood case. -/
theorem of_meta_weak_orbits [WeaklyLocallyCompactSpace X] : VanDouwenDSpace X :=
  of_meta_weak orbits

end TopologyByExample.VanDouwenDSpace
