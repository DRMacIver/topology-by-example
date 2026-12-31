/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneStagesTests
public import TopologyByExample.Theorems.StarExtentClosures
public import TopologyByExample.Theorems.OrbitHeight
import all TopologyByExample.Theorems.OrbitHeight
import all TopologyByExample.Theorems.AlphaOneStagesStars
import all TopologyByExample.Theorems.StarCovering

/-!
# Compact specialisations from finite orbit height

With finitely many orbits and periodic homeomorphisms, every point
specialises to a minimal indistinguishability class. Its points have
compact closure, even without the T₀ axiom.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OnePointTests

open RadialMore CoverGames StarCover

variable {X : Type*} [TopologicalSpace X]

/-- Passing from each member of a compact-finite set to a specialisation
gives a compact-finite set with finite fibres. -/
theorem countable_of_compact_specialisations [Weak (OnePoint X)]
    (h : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsCompact (closure {p}))
    (B : Set X) (hb : B ∈ compactFinite X) : B.Countable := by
  choose p hp hk using h
  have hi : p '' B ∈ compactFinite X := by
    intro K hK
    refine ((hb _ (IsCompact.saturation hK)).image p).subset ?_
    rintro _ ⟨⟨x, hx, rfl⟩, hpx⟩
    exact ⟨x, ⟨hx, mem_saturation_iff.mpr ⟨p x, hpx, hp x⟩⟩, rfl⟩
  obtain ⟨D, hs, hf⟩ := compact_finite_stages (X := X)
  have hc : (p '' B).Countable := by
    refine (countable_iUnion fun n ↦ (hf n _ hi).countable).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := hs _ (hk x)
    exact mem_iUnion.mpr ⟨n, hn rfl, mem_image_of_mem p hx⟩
  refine (hc.biUnion (t := fun y _ ↦ B ∩ saturation {y}) fun y _ ↦
    (hb _ (isCompact_saturation_singleton y)).countable).mono fun x hx ↦ ?_
  exact mem_iUnion₂.mpr ⟨p x, mem_image_of_mem p hx, hx,
    mem_saturation_iff.mpr ⟨p x, rfl, hp x⟩⟩

variable [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]

/-- Comparable members of an orbit are indistinguishable. Minimise the
set of orbits below a point to find a compact closed class. -/
theorem compact_orbit_specialisation (x : X) :
    ∃ p ∈ closure ({x} : Set X), IsCompact (closure {p}) := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  obtain ⟨p, hp, hmin⟩ := exists_maximal_of_finite_colouring
    (Quotient.mk (homeoOrbitSetoid X)) (fun x y ↦ SpecLE y x) specLE_refl
    (fun h₁ h₂ ↦ h₂.trans h₁) (fun h he ↦ h.reverse_of_sameOrbit he.symm)
    (singleton_nonempty x).closure
  refine ⟨p, hp, (isCompact_saturation_singleton p).of_isClosed_subset isClosed_closure ?_⟩
  intro y hy
  exact mem_saturation_iff.mpr ⟨p, rfl,
    hmin y (closure_minimal (singleton_subset_iff.mpr hp) isClosed_closure hy) hy⟩

/-- With T₀ the minimal class is a closed point. -/
theorem strong_star_orbits_t0 [T0Space X]
    (h : ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S)) : StronglyStarLindelof X := by
  refine StronglyStarLindelof.of_closedPoints countable_empty (fun x ↦ ?_) h
  obtain ⟨p, hp, hk⟩ := compact_orbit_specialisation x
  obtain ⟨y, hy, hc⟩ := closedPoint_of_compact_closure_singleton p hk
  exact ⟨y, closure_minimal (singleton_subset_iff.mpr hp) isClosed_closure hy, Or.inl hc⟩

variable [Weak (OnePoint X)]

/-- Bound a separated set by passing to minimal classes. -/
theorem strong_star_orbits : StronglyStarLindelof X := by
  intro V ho hc
  obtain ⟨D, hd, he⟩ := exists_separated_star hc
  exact ⟨D, countable_of_compact_specialisations compact_orbit_specialisation _
    (compact_finite_of_separated ho hc hd), he⟩

/-- The minimal classes meet the relative stages, so their saturations cover. -/
theorem sigma_orbits [LindelofSpace X] : SigmaRelative X :=
  sigma_of_stages compact_orbit_specialisation

end TopologyByExample.OnePointTests
