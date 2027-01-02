/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Classification
public import TopologyByExample.Theorems.BorelGaps.Enumeration
public import TopologyByExample.Theorems.Transversal.Separation.Dichotomy
import all TopologyByExample.Theorems.Transversal.Separation.Convergence
import all TopologyByExample.Theorems.Transversal.Network

/-!
# Analytic topology and convergence in Fréchet–Urysohn spaces

An analytic positive and an analytic negative family at the same
point imply countable cs*-character there. No separation axiom
is used.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open MeasureTheory Function

variable {X : Type} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- Generation gives a countable cs*-network in the ambient space. -/
theorem Generated.network (h : Generated (limitIdeal x)) :
    ∃ L : Set (Set X), L.Countable ∧ NetworkOn x univ L := by
  have := h.countable
  apply network_of_generated countable_univ
  exact Or.inl (Generated.iso (Equiv.Set.univ X) h)

/-- The local form of the transversal conclusion. -/
theorem Generated.dichotomies (h : Generated (limitIdeal x)) :
    FullAt x ∧ PartialAt x := by
  obtain ⟨L, hl, hw⟩ := h.network
  refine transversal_of_network fun _ _ _ ↦ ⟨L, hl, ?_⟩
  exact fun U hu hx A _ hi hc ↦ hw U hu hx A (subset_univ _) hi hc

variable [FrechetUrysohnSpace X]

/-- An analytic positive and negative family suffice at just one point. -/
theorem generated_of_local_codes (hf : Surjective f)
    (hc : AnalyticSet (TallIdeal.codes (convergingFamily x f)))
    (ha : AnalyticSet (TallIdeal.codes (avoidingFamily x f))) :
    Generated (limitIdeal x) := by
  have := hf.countable
  exact (bipolar_limitIdeal x).generated (analytic_limitIdeal hf hc)
    (analytic_orth_limitIdeal (analytic_avoidance hf ha))

/-- The convergence ideal at the chosen point is generated from
finite-set ideals if the topology and its convergence code are analytic. -/
theorem generated_of_analytic (hf : Surjective f) (ho : AnalyticSet (openCodes f))
    (hc : AnalyticSet (TallIdeal.codes (convergingFamily x f))) :
    Generated (limitIdeal x) :=
  generated_of_local_codes hf hc (analytic_avoidingFamily_of_openCodes (hf x) ho)

/-- Both dichotomies follow locally, without separation assumptions. -/
theorem local_dichotomies_of_analytic (hf : Surjective f) (ho : AnalyticSet (openCodes f))
    (hc : AnalyticSet (TallIdeal.codes (convergingFamily x f))) :
    FullAt x ∧ PartialAt x :=
  (generated_of_analytic hf ho hc).dichotomies

end TopologyByExample.Alpha.Transversal.Separation
