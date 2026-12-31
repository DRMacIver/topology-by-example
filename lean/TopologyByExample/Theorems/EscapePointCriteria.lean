/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapeTorsion
public import TopologyByExample.Theorems.CompactClassesDimension
public import TopologyByExample.Theorems.OrbitMinima
public import TopologyByExample.Theorems.AlphaCwhTypeCovers
import all TopologyByExample.Theorems.PeanoRecognitionLocal
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Specialisations and torsion over meta-Lindelöf spaces

Finite covering dimension makes singleton closures compact if each
contains a minimal closed class. That suffices to control the images
of compact second countable spaces in the path comparison.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology SeparationQuotient

namespace TopologyByExample.Escape

open TailDimension CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- Pass to the quotient so that a minimal class becomes a closed point. -/
theorem compact_point_of_minimal [FiniteDimensionalSpace X]
    (hp : ∀ x : X, ∃ y ∈ closure ({x} : Set X),
      ∀ z ∈ closure ({y} : Set X), Inseparable z y) (x : X) :
    IsCompact (closure ({x} : Set X)) := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  refine compact_singleton_quotient hd (fun a ↦ ?_) x
  obtain ⟨u, rfl⟩ := surjective_mk a
  obtain ⟨y, hy, h⟩ := hp u
  refine ⟨mk y, isClosed_of_closure_subset ?_,
    specializes_iff_mem_closure.mp ((specializes_iff_mem_closure.mpr hy).map continuous_mk)⟩
  rintro b hb
  obtain ⟨z, rfl⟩ := surjective_mk b
  exact mk_eq_mk.mpr (h z (by
    rwa [isInducing_mk.closure_eq_preimage_closure_image, image_singleton]))

/-- Closed specialisations suffice, including in the absence of a separation axiom. -/
theorem compact_point_of_closed [FiniteDimensionalSpace X]
    (hp : ∀ x : X, ∃ p, IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X))
    (x : X) : IsCompact (closure ({x} : Set X)) := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  exact compact_singleton_of_closed_specializations hd hp x

variable [MetaLindelofSpace X] [FiniteDimensionalSpace X] [AsphericalSpace X]

theorem of_r0 [R0Space X] (hs : SemilocallySimple X) : TorsionFreeFundamentalGroupSpace X :=
  of_points (fun _ ↦ isCompact_closure_singleton.isCountablyCompact) hs

theorem of_orbits [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    (hs : SemilocallySimple X) : TorsionFreeFundamentalGroupSpace X :=
  of_points (fun x ↦ (compact_point_of_minimal OrbitMinima.minimal x).isCountablyCompact) hs

theorem of_fixed [FixedPointProperty X] (hs : SemilocallySimple X) :
    TorsionFreeFundamentalGroupSpace X := by
  have hc := compact_point_of_closed (X := X) fun x ↦ by
    obtain ⟨p, hp, hc⟩ := CollectionwiseHausdorffSpace.closed_fixed_points x
    exact ⟨p, hc, hp⟩
  exact of_points (fun x ↦ (hc x).isCountablyCompact) hs

theorem of_half (hh : THalfSpace X) (hs : SemilocallySimple X) :
    TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  exact of_points (fun x ↦ (compact_singleton_half hd hh x).isCountablyCompact) hs

theorem of_vanDouwen (hv : VanDouwenDSpace X) (hs : SemilocallySimple X) :
    TorsionFreeFundamentalGroupSpace X :=
  of_points (fun x ↦ (compact_point_of_closed (ForbiddenTriples.closed_specialization X hv)
    x).isCountablyCompact) hs

omit [MetaLindelofSpace X] [AsphericalSpace X] [FiniteDimensionalSpace X] in
theorem of_loops_at_centres [LocallyPathConnectedSpace X] (h : LocalHomotopy.SemiSimple X) :
    SemilocallySimple X := PolishSpaces.trivial_paths h

end TopologyByExample.Escape
