/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Networks
public import TopologyByExample.Theorems.BorelGaps.OpenFamily
public import TopologyByExample.Theorems.AlphaControl.Classification
import all TopologyByExample.Theorems.Transversal.Network
import all TopologyByExample.Theorems.AlphaCsNetwork

/-!
# A complexity bound for countable Fréchet–Urysohn spaces

When the topology and convergence at every point are analytic, they
are all Fσδ. This is equivalent to generation of each convergence
ideal. It implies both transversal dichotomies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open Control MeasureTheory Function

variable {X : Type} [TopologicalSpace X] {f : ℕ → X}

/-- The local generators give countable cs*-character. -/
theorem countableCsStar_of_limitIdeals (h : ∀ x : X, Generated (limitIdeal x)) :
    CountableCsStar X := by
  intro x
  obtain ⟨L, hl, hw⟩ := (h x).network
  exact ⟨L, hl, fun U hu hx A hi hc ↦ hw U hu hx A (subset_univ _) hi hc⟩

variable [FrechetUrysohnSpace X]

/-- With a fixed enumeration, simultaneous analyticity of topology
and convergence is equivalent to a purely algebraic condition. -/
theorem generated_iff_analytic_convergence (hf : Surjective f) :
    (∀ x : X, Generated (limitIdeal x)) ↔ AnalyticSet (openCodes f) ∧
      ∀ x : X, AnalyticSet (convergentSequences x f) := by
  have : PolishSpace (ℕ → Bool) := {}
  constructor
  · intro h
    exact ⟨(openCodes_bound hf h).analytic, fun x ↦ ((h x).sequences f).analytic⟩
  exact fun h x ↦ generated_of_analytic hf h.1 ((convergence_definability x f).1.mp (h.2 x))

/-- An analytic topology and analytic sequence convergence everywhere
imply Fσδ open, positive, negative and sequence codes. -/
theorem analytic_convergence_bounds (hf : Surjective f)
    (ho : AnalyticSet (openCodes f)) (hs : ∀ x : X, AnalyticSet (convergentSequences x f)) :
    FSigmaDelta (openCodes f) ∧ ∀ x : X, FSigmaDelta (TallIdeal.codes (convergingFamily x f)) ∧
      FSigmaDelta (TallIdeal.codes (avoidingFamily x f)) ∧
      FSigmaDelta (convergentSequences x f) := by
  have h := (generated_iff_analytic_convergence hf).mpr ⟨ho, hs⟩
  exact ⟨openCodes_bound hf h, fun x ↦ ⟨(h x).positive f, (h x).negative f, (h x).sequences f⟩⟩

/-- The global transversal conclusion for analytic topology and convergence. -/
theorem dichotomies_of_analytic_convergence (hf : Surjective f)
    (ho : AnalyticSet (openCodes f)) (hs : ∀ x : X, AnalyticSet (convergentSequences x f)) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  (countableCsStar_of_limitIdeals
    ((generated_iff_analytic_convergence hf).mpr ⟨ho, hs⟩)).transversal

end TopologyByExample.Alpha.Transversal.Separation
