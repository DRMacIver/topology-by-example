/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteClosedSpecialisations
public import TopologyByExample.Theorems.FixedPointCovers
import TopologyByExample.Theorems.VectorQuotient
import all TopologyByExample.ForbiddenTriples.Games
import all TopologyByExample.Theorems.OrbitHeight

/-!
# Compact point closures in finite dimension

A closed specialisation in the Kolmogorov quotient suffices to control
point closures. Periodic homeomorphisms and finitely many orbits supply
these specialisations even if some points are indistinguishable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set SeparationQuotient

namespace TopologyByExample.Escape

variable {X : Type*} [TopologicalSpace X] [FiniteDimensionalSpace X]

/-- In finite dimension, a van Douwen D-space has compact point closures. -/
theorem kernel_points (hd : VanDouwenDSpace X) (x : X) : IsCompact (closure {x}) := by
  obtain ⟨_, h⟩ := FiniteDimensionalSpace.out (X := X)
  exact TailDimension.compact_singleton_of_closed_specializations h
    (ForbiddenTriples.closed_specialization X hd) x

/-- The fixed point property gives closed specialisations, so in finite
dimension it implies compactness of each point closure. -/
theorem fixed_points [FixedPointProperty X] (x : X) : IsCompact (closure {x}) := by
  obtain ⟨_, h⟩ := FiniteDimensionalSpace.out (X := X)
  refine TailDimension.compact_singleton_of_closed_specializations h ?_ x
  intro y
  obtain ⟨p, hp, hc⟩ := FixedPointProperty.closed_specialization y
  exact ⟨p, hc, specializes_iff_mem_closure.mp hp⟩

/-- Compact point closures from finite dimension and a periodic action
with finitely many orbits. -/
theorem orbit_points [FinitelyManyOrbitsSpace X] [TorsionHomeomorphismGroup X]
    (x : X) : IsCompact (closure {x}) := by
  obtain ⟨_, hd⟩ := FiniteDimensionalSpace.out (X := X)
  rw [isInducing_mk.isCompact_iff, image_mk_closure, image_singleton]
  refine TailDimension.compact_singleton_of_closed_specializations
    (KolmogorovQuotient.coveringDimLe_iff.mpr hd) ?_ (mk x)
  intro z
  obtain ⟨a, rfl⟩ := surjective_mk z
  have := FinitelyManyOrbitsSpace.out (X := X)
  obtain ⟨p, hp, hmin⟩ := exists_maximal_of_finite_colouring
    (Quotient.mk (homeoOrbitSetoid X)) (fun x y ↦ SpecLE y x) specLE_refl
    (fun h₁ h₂ ↦ h₂.trans h₁) (fun h he ↦ h.reverse_of_sameOrbit he.symm)
    (singleton_nonempty a).closure
  refine ⟨mk p, isClosed_of_closure_subset ?_, specializes_iff_mem_closure.mp
    (isInducing_mk.specializes_iff.mpr (specializes_iff_mem_closure.mpr hp))⟩
  intro y hy
  obtain ⟨b, rfl⟩ := surjective_mk y
  have hpb := isInducing_mk.specializes_iff.mp (specializes_iff_mem_closure.mpr hy)
  have hb := specializes_iff_mem_closure.mp hpb
  have hbp := hmin b ((specializes_iff_mem_closure.mpr hp).closure_subset hb) hb
  exact mk_eq_mk.mpr ((specializes_iff_mem_closure.mpr hbp).antisymm hpb)

end TopologyByExample.Escape
