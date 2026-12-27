/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems

/-!
# Finite tests for decreasing closed sets

In a compact scattered space, missing the finite highest level of a
closed set forces its Cantor–Bendixson height to drop. We package
the height argument for the pointwise neighbourhood game.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

universe u

open CompactHausdorff

/-- Heights and finite tests on the closed sets of a scattered compactum. -/
theorem finite_tests (K : Type u) [TopologicalSpace K] [CompactSpace K] [ScatteredSpace K] :
    ∃ r : Set K → Ordinal.{u}, ∃ P : Set K → Set K,
      (∀ C, (P C).Finite) ∧
      ∀ C D, IsClosed C → IsClosed D → D.Nonempty → D ⊆ C → Disjoint D (P C) →
        r D < r C := by
  classical
  refine ⟨cbHeight, fun C ↦ if IsClosed C ∧ C.Nonempty then cbTop C else ∅, ?_, ?_⟩
  · intro C
    by_cases h : IsClosed C ∧ C.Nonempty
    · simpa only [ite_eq_left h] using cbTop_finite h.1 h.2
    simp only [ite_eq_right h, finite_empty]
  intro C D hc hd hn hsub hdis
  have hne := hn.mono hsub
  exact cbHeight_lt_of_disjoint_cbTop hc hne hd hn hsub (by
    simpa only [ite_eq_left (And.intro hc hne)] using hdis)

end TopologyByExample.OrdinalFunction
