/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Intervals
public import TopologyByExample.Theorems.Transversal.Towers.Separation
public import TopologyByExample.Theorems.Transversal.Optimal.Diagram
public import TopologyByExample.Forcing.RowBounds.Joint
import TopologyByExample.Theorems.CohenAlpha.Model
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two models for the question about K-Lusin sets

The positive model supplies a single set with the interval conditions,
the generalized tower property and the scale property. The Cohen model
gives the opposite size bound at all the same values in Cichoń's diagram.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics RowGraphs

open Forcing RowBounds

/-- The witness for Haberl, Szewczak and Zdomskyy, Problem 4.1. -/
theorem large_tower (h : RowBounds.Hypothesis) :
    ∃ X : Set (ℕ → ℕ), ℵ₁ < #X ∧ #X = 𝔠 ∧ GeneralizedTower X ∧ CofiniteScale X ∧
      ExceedancePartitions X := by
  obtain ⟨X, he, ht⟩ := h.1.tower
  have hs := ht.cofiniteScale h.1.boundingNumber_eq
  exact ⟨X, (aleph_lt_aleph.mpr one_lt_two).trans_eq he.symm, he.trans h.continuum_eq.symm,
    ht, hs, hs.exceedance h.1.boundingNumber_eq⟩

/-- The two relative consistency certificates concern the hypotheses.
Their consequences in the ambient universe differ on existence of
a family larger than ℵ₁ satisfying the two interval requirements. -/
theorem exceedance_comparison :
    (Nonempty (ConsistentWithZFC (SetTheory.CohenRowTraces.Hypothesis ∧
        meagreUniformityNumber = ℵ₁)) ∧
      ((SetTheory.CohenRowTraces.Hypothesis ∧ meagreUniformityNumber = ℵ₁) →
        Diagram ∧ ∀ X, ExceedancePartitions X → #X ≤ ℵ₁)) ∧
    (Nonempty (ConsistentWithZFC (RowBounds.Hypothesis ∧ meagreUniformityNumber = ℵ₁ ∧
        ℵ₁ < meagreCoveringNumber)) ∧
      ((RowBounds.Hypothesis ∧ meagreUniformityNumber = ℵ₁ ∧ ℵ₁ < meagreCoveringNumber) →
        Diagram ∧ ∃ X : Set (ℕ → ℕ), ℵ₁ < #X ∧ #X = 𝔠 ∧ GeneralizedTower X ∧ CofiniteScale X ∧
          ExceedancePartitions X)) := by
  refine ⟨⟨negative_certificate, ?_⟩, ⟨with_category, ?_⟩⟩
  · rintro ⟨h, hu⟩
    exact ⟨diagram h.continuum hu h.2.2, fun _ hx ↦ hx.size_of_traces h.1⟩
  rintro ⟨h, hu, hv⟩
  exact ⟨diagram h.continuum_eq hu hv, large_tower h⟩

assert_standard_axioms exceedance_comparison

end TopologyByExample.Alpha
