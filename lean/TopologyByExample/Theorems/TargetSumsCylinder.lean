/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TargetSumsTransfers
public import TopologyByExample.Theorems.FortissimoLookups
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.Theorems.CoverPairs
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.FortissimoPowers

/-!
# The interval cylinder over the Fortissimo space

A single product displays three different memory and response requirements.
The two latest covers suffice for ordinary finite responses. Finite and compact
targets both force repeated access to an earlier cover. Compact targets
admit a single choice with this access, while finite targets exclude a single
choice even when the whole sequence is visible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.TargetTransfers

variable {Y : Type*} [TopologicalSpace Y] {k : Kind} {r : Size}

/-- The two-entry schedule survives any nonempty Markov factor, and some
cover must still be accessible infinitely often to every causal winning schedule. -/
theorem fortissimo_prod [Nonempty Y] (hk : k ≠ .point) (hy : Wins k r .current Y)
    (hf : WinsWith k r pairSchedule (Fortissimo OmegaOne)) :
    WinsWith k r pairSchedule (Fortissimo OmegaOne × Y) ∧
    ∀ s : ℕ → Finset ℕ, (∀ n, ∀ i ∈ s n, i ≤ n) →
      WinsWith k .fin s (Fortissimo OmegaOne × Y) → ∃ i, {n | i ∈ s n}.Infinite := by
  refine ⟨(schedule_iff hk (fun n ↦ (pairSchedule_spec n).1)).mp
    ((schedule_sum hk (fun n ↦ (pairSchedule_spec n).1) hy).mpr hf), fun s hs h ↦ ?_⟩
  by_contra! hh
  exact Fortissimo.not_twoMarkov_targets hk (prod_factors (h.two hs hh)).1

/-- The interval cylinder over Fortissimo is 2-Markov Menger, fails Markov
Menger, and has no Rothberger selection even without an information restriction. -/
theorem cylinder_point :
    Wins .point .fin .two (Fortissimo OmegaOne × unitInterval) ∧
    ¬ Wins .point .fin .current (Fortissimo OmegaOne × unitInterval) ∧
    ¬ Wins .point .one .sequence (Fortissimo OmegaOne × unitInterval) := by
  have : SigmaRelative unitInterval := sigmaRelative_of_sigmaCompact
  refine ⟨Rule.finite_guard Fortissimo.twoMarkov markov_of_sigmaRelative, fun h ↦ ?_, ?_⟩
  · exact Fortissimo.power_not_markov (ι := Unit)
      ((wins_iff (Homeomorph.funUnique Unit _)).mpr (prod_factors h).1)
  intro h
  refine not_rothberger_of_interval (f := fun x : unitInterval ↦ 5 * (x : ℝ))
    (continuous_const.mul continuous_subtypeVal) ?_ (prod_factors h).2
  rintro x ⟨hx, hx'⟩
  exact ⟨⟨x / 5, by constructor <;> linarith⟩, by dsimp; ring⟩

/-- A single compact-cover choice suffices with two prescribed lookups,
but finite responses with eventual forgetting are impossible. -/
theorem cylinder_compact :
    WinsWith .compact .one pairSchedule (Fortissimo OmegaOne × unitInterval) ∧
    ∀ s : ℕ → Finset ℕ, (∀ n, ∀ i ∈ s n, i ≤ n) →
      WinsWith .compact .fin s (Fortissimo OmegaOne × unitInterval) →
      ∃ i, {n | i ∈ s n}.Infinite :=
  fortissimo_prod (by simp)
    (cofinal (k := .compact) (fun _ ↦ univ) (fun _ ↦ isCompact_univ)
      (fun _ _ ↦ ⟨0, subset_univ _⟩) _) (Fortissimo.pairSchedule_factor _)

/-- The cylinder does not admit single choices for finite targets even for
sequences fixed in advance. -/
theorem cylinder_not_omega :
    ¬ Wins .omega .one .sequence (Fortissimo OmegaOne × unitInterval) :=
  fun h ↦ ForbiddenTriples.k13_4 _ h cylinder_point.2.2

/-- Finitely many choices for finite targets work with the same schedule as
single choices for compact targets. -/
theorem cylinder_omega :
    ¬ Wins .omega .one .sequence (Fortissimo OmegaOne × unitInterval) ∧
    WinsWith .omega .fin pairSchedule (Fortissimo OmegaOne × unitInterval) ∧
    ∀ s : ℕ → Finset ℕ, (∀ n, ∀ i ∈ s n, i ≤ n) →
      WinsWith .omega .fin s (Fortissimo OmegaOne × unitInterval) →
      ∃ i, {n | i ∈ s n}.Infinite := by
  have : SigmaRelative unitInterval := sigmaRelative_of_sigmaCompact
  refine ⟨cylinder_not_omega, ?_⟩
  obtain ⟨F, hg, hf⟩ := Fortissimo.pairSchedule_factor .omega
  refine fortissimo_prod (by simp) markovOmega_of_sigmaRelative ⟨F, hg, fun U hu ↦ ?_⟩
  obtain ⟨hs, ht⟩ := hf U hu
  exact ⟨fun n ↦ ⟨(hs n).1, Size.finite (hs n).2⟩, ht⟩

end TopologyByExample.CoverGames.TargetTransfers
