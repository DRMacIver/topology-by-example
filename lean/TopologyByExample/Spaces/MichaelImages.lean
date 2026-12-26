/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelModification
public import TopologyByExample.Spaces.SpecialLuzinMenger
import all TopologyByExample.Spaces.SpecialLuzinMenger
import all TopologyByExample.Theorems.CoverGames

/-!
# Continuous integer sequence images and selection failures

An image covering integer sequence space defeats Menger selections.
When every sequence is a sum of a pair of image points, coordinate
bounds defeat ω-Menger selections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

open CoverGames

/-- Menger spaces cannot map continuously onto integer sequence space. -/
theorem not_menger_of_surjective {Y : Type*} [TopologicalSpace Y] {z : Y → ℕ → ℤ}
    (hc : Continuous z) (hs : Surjective z) : ¬Wins .point .fin .sequence Y := by
  refine ForbiddenTriples.no_bound _ z (fun n ↦ (continuous_apply n).comp hc) ?_ ?_
  · rintro _ ⟨x, rfl⟩
    exact finite_singleton _
  intro b
  obtain ⟨y, hy⟩ := hs b
  exact ⟨{y}, ⟨_, rfl⟩, fun n ↦ ⟨_, rfl, (congrFun hy n).ge⟩⟩

/-- A continuous image with full sumset prevents the ω-Menger property. -/
theorem not_omegaMenger_of_sum {Y : Type*} [TopologicalSpace Y] {z : Y → ℕ → ℤ}
    (hc : Continuous z) (hs : ∀ b : ℕ → ℤ, ∃ p q : Y, z p + z q = b) :
    ¬Wins .omega .fin .sequence Y := by
  apply ForbiddenTriples.no_bound (k := .omega) _ z
    (fun n ↦ (continuous_apply n).comp hc) (fun _ h ↦ h)
  intro b
  obtain ⟨p, q, he⟩ := hs (b + b)
  refine ⟨{p, q}, (finite_singleton _).insert _, fun n ↦ ?_⟩
  by_cases h : b n ≤ z p n
  · exact ⟨p, .inl rfl, h⟩
  have hn : z p n + z q n = b n + b n := congrFun he n
  exact ⟨q, .inr rfl, by omega⟩

variable {X : Type} [TopologicalSpace X] {D L : Set X}

/-- Every integer sequence is a sum of two image points from L. -/
def FullPair (L : Set X) : Prop :=
  ∃ z : X → ℕ → ℤ, Continuous z ∧ ∀ b : ℕ → ℤ, ∃ p ∈ L, ∃ q ∈ L, z p + z q = b

/-- The union has an ambient continuous image covering integer sequence space. -/
def CoversPower (D L : Set X) : Prop :=
  ∃ z : X → ℕ → ℤ, Continuous z ∧ SurjOn z (D ∪ L) univ

/-- A full image obstructs Menger selections after the modification. -/
theorem not_menger (h : CoversPower D L) : ¬Wins .point .fin .sequence (Space D L) := by
  obtain ⟨z, hc, hs⟩ := h
  apply not_menger_of_surjective (hc.comp continuous_out)
  intro b
  obtain ⟨p, hp, he⟩ := hs (mem_univ b)
  exact ⟨point p hp, he⟩

/-- The full sumset obstruction persists under the modification. -/
theorem not_omegaMenger (h : FullPair L) : ¬Wins .omega .fin .sequence (Space D L) := by
  obtain ⟨z, hc, hs⟩ := h
  apply not_omegaMenger_of_sum (hc.comp continuous_out)
  intro b
  obtain ⟨p, hp, q, hq, he⟩ := hs b
  exact ⟨point p (.inr hp), point q (.inr hq), he⟩

/-- The same full sumset makes the square fail Menger. -/
theorem square_not_menger (h : FullPair L) :
    ¬Wins .point .fin .sequence (Space D L × Space D L) := by
  obtain ⟨z, hc, hs⟩ := h
  apply not_menger_of_surjective
    (((hc.comp continuous_out).comp continuous_fst).add
      ((hc.comp continuous_out).comp continuous_snd))
  intro b
  obtain ⟨p, hp, q, hq, he⟩ := hs b
  exact ⟨(point p (.inr hp), point q (.inr hq)), he⟩

end TopologyByExample.MichaelModification
