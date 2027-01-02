/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClosedPointSeparation
public import TopologyByExample.Theorems.OrbitMinima
public import TopologyByExample.Theorems.THalfClosedPoints
public import TopologyByExample.Theorems.DispersionMinimal
import TopologyByExample.Theorems.DimensionSmallClasses
import TopologyByExample.Theorems.MinimalCompact
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Compact point closures from separated closed classes

Distinct closed points in the quotient have no common generalisation.
When each point specialises to a closed point, this makes its entire
closure lie in any open neighbourhood of that closed point. This argument
works in arbitrary dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample.CountableClosedPointSeparation

variable {X : Type*} [TopologicalSpace X]

/-- Under countable separation, compactness of point closures is equivalent
to the existence of a closed specialisation for every point of the quotient. -/
theorem compact_iff (h : CountableClosedPointSeparation X) :
    CompactPointClosures X ↔ ∀ x : SeparationQuotient X,
      ∃ p ∈ closedPoints (SeparationQuotient X), x ⤳ p := by
  rw [← CompactPointClosures.quotient_iff]
  refine ⟨fun hc ↦ hc.points, fun hp x ↦ ?_⟩
  obtain ⟨p, hc, hxp⟩ := hp x
  apply (isCompact_saturation_singleton p).of_isClosed_subset isClosed_closure
  intro y hy
  obtain ⟨q, hq, hyq⟩ := hp y
  have he : p = q := by
    by_contra hn
    obtain ⟨U, V, hu, hv, hU, hV, hd⟩ :=
      h p {q} hc hq subsingleton_singleton.isDiscrete (countable_singleton q) hn
    have hxq := (specializes_iff_mem_closure.mpr hy).trans hyq
    exact disjoint_left.mp hd (hxp.mem_open hu (hU rfl)) (hxq.mem_open hv (hV rfl))
  subst q
  exact mem_saturation_iff.mpr ⟨p, rfl, hyq.mem_closure⟩

/-- A closed class in every point closure suffices. -/
theorem compact_of_minimal (h : CountableClosedPointSeparation X)
    (hp : ∀ x : X, ∃ y ∈ closure ({x} : Set X),
      ∀ z ∈ closure ({y} : Set X), Inseparable z y) : CompactPointClosures X := by
  apply h.compact_iff.mpr
  intro a
  obtain ⟨x, rfl⟩ := surjective_mk a
  obtain ⟨y, hy, hm⟩ := hp x
  refine ⟨mk y, isClosed_of_closure_subset ?_,
    (specializes_iff_mem_closure.mpr hy).map continuous_mk⟩
  intro b hb
  obtain ⟨z, rfl⟩ := surjective_mk b
  exact mk_eq_mk.mpr (hm z (by
    rwa [isInducing_mk.closure_eq_preimage_closure_image, image_singleton]))

private theorem compact_of_closed (h : CountableClosedPointSeparation X)
    (hp : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X)) :
    CompactPointClosures X := by
  apply h.compact_of_minimal
  intro x
  obtain ⟨y, hy, hc⟩ := hp x
  refine ⟨y, hy, fun z hz ↦ ?_⟩
  rw [hc.closure_eq, mem_singleton_iff] at hz
  exact hz ▸ Inseparable.rfl

/-- A closed discrete kernel supplies closed specialisations. -/
theorem compact_of_vanDouwen (h : CountableClosedPointSeparation X) (hd : VanDouwenDSpace X) :
    CompactPointClosures X := by
  refine h.compact_of_closed fun x ↦ ?_
  obtain ⟨y, hy, hxy⟩ := ForbiddenTriples.closed_specialization X hd x
  exact ⟨y, hxy, hy⟩

/-- The fixed-point property gives closed specialisations. -/
theorem compact_of_fixed [FixedPointProperty X] (h : CountableClosedPointSeparation X) :
    CompactPointClosures X := by
  refine h.compact_of_closed fun x ↦ ?_
  obtain ⟨y, hxy, hy⟩ := FixedPointProperty.closed_specialization x
  exact ⟨y, hxy.mem_closure, hy⟩

/-- Singletons that are open or closed suffice. -/
theorem compact_of_half (h : CountableClosedPointSeparation X) (ht : THalfSpace X) :
    CompactPointClosures X :=
  h.compact_of_closed ht.closedPoint

/-- Periodic homeomorphisms and finitely many orbits supply minimal classes. -/
theorem compact_of_orbits [FinitelyManyOrbitsSpace X] [TorsionHomeomorphismGroup X]
    (h : CountableClosedPointSeparation X) : CompactPointClosures X :=
  h.compact_of_minimal OrbitMinima.minimal

/-- A monotone convergence space with locally closed points and finitely many orbits. -/
theorem compact_of_locallyClosed [TDSpace X] [DSpace X] [FinitelyManyOrbitsSpace X]
    (h : CountableClosedPointSeparation X) : CompactPointClosures X := by
  refine h.compact_of_closed fun x ↦ ?_
  obtain ⟨y, hy, hxy⟩ := LocallyClosedOrbits.points x
  exact ⟨y, hxy.mem_closure, hy⟩

variable [CountablyMetacompactSpace X]

/-- The countable-dimensional layers supply minimal classes. -/
theorem compact_of_layers [CountableDimensionalSpace X] (h : CountableClosedPointSeparation X) :
    CompactPointClosures X :=
  h.compact_of_minimal (MinimalCompact.closedClass (.inl inferInstance))

/-- Countable dispersion supplies even countable minimal classes. -/
theorem compact_of_dispersion [HasCountableDispersionSet X]
    (h : CountableClosedPointSeparation X) : CompactPointClosures X := by
  refine h.compact_of_minimal fun x ↦ ?_
  obtain ⟨y, hy, -, hm⟩ := DispersionMinimal.minimal x
  exact ⟨y, hy, hm⟩

/-- The absence of convergent injections also supplies minimal classes. -/
theorem compact_of_noSequence (h : CountableClosedPointSeparation X)
    (hn : ¬HasNontrivialConvergentSequence X) : CompactPointClosures X :=
  h.compact_of_minimal (MinimalCompact.closedClass (.inr hn))

end TopologyByExample.CountableClosedPointSeparation
