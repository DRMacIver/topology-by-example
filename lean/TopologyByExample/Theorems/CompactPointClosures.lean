/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DimensionPointClosures
public import TopologyByExample.Theorems.LocallyClosedOrbits

/-!
# Compact closures of singletons

Finitely many orbits in a monotone convergence space with locally closed points
give closed specialisations. Finite dimension then makes point closures compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- Every singleton has compact closure. -/
@[expose] def CompactPointClosures (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, IsCompact (closure ({x} : Set X))

namespace CompactPointClosures

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism takes compact point closures to compact point closures. -/
theorem map (h : CompactPointClosures X) (e : X ≃ₜ Y) : CompactPointClosures Y := by
  intro y
  simpa only [e.image_closure, image_singleton, e.apply_symm_apply] using
    (h (e.symm y)).image e.continuous

/-- Compactness of all singleton closures is invariant under homeomorphism. -/
theorem congr (e : X ≃ₜ Y) : CompactPointClosures X ↔ CompactPointClosures Y :=
  ⟨fun h ↦ h.map e, fun h ↦ h.map e.symm⟩

/-- Minimal points give compact point closures in finite-dimensional monotone
convergence spaces with locally closed points and finitely many orbits. -/
theorem of_locallyClosed_orbits [FiniteDimensionalSpace X] [TDSpace X] [DSpace X]
    [FinitelyManyOrbitsSpace X] : CompactPointClosures X := by
  obtain ⟨_, hd⟩ := FiniteDimensionalSpace.out (X := X)
  apply TailDimension.compact_singleton_of_closed_specializations hd
  intro x
  obtain ⟨y, hy, hxy⟩ := LocallyClosedOrbits.points x
  exact ⟨y, hy, specializes_iff_mem_closure.mp hxy⟩

end CompactPointClosures

end TopologyByExample
