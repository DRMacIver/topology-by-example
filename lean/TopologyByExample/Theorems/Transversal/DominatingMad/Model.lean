/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.DominatingMad.Family
public import TopologyByExample.Theorems.Transversal.Sliced.Model

/-!
# The fourth gap with cofinite capture from the dominating number

The grid family transfers to the naturals. Its two slices give a
countably infinite example with a single nonisolated point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sliced

open CardinalCharacteristics
open scoped Cardinal

/-- If 𝔡 = 𝔠, some infinite maximal almost disjoint family admits
thinnings escaping all finite unions of members. -/
theorem of_dominating (h : dominatingNumber = 𝔠) :
    ∃ M : Set (Set ℕ), IsMaximalAlmostDisjointFamily M ∧ M.Infinite ∧ Escapes M := by
  obtain ⟨F, hf, hi⟩ := DominatingMad.exists_mad h
  exact of_grid hf hi

/-- If 𝔡 = 𝔠, cofinite capture on every row is compatible with α₄
and failure of α₃ in a countably infinite strongly Fréchet–Urysohn space. -/
theorem exists_space_of_dominating (h : dominatingNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Infinite X ∧
      T2Space X ∧ AlmostDiscreteSpace X ∧ FrechetUrysohnSpace X ∧
      StronglyFrechetUrysohn X ∧ Space .four X ∧ ¬Space .three X ∧
      (∀ x : X, AllRowsAt x) ∧ UnrestrictedFullTransversalDichotomy X ∧
      FullTransversalDichotomy X ∧ ¬PartialTransversalDichotomy X := by
  obtain ⟨M, hm, hi, ht⟩ := of_dominating h
  obtain ⟨t, hs⟩ := of_mad hm hi ht
  exact ⟨ℕ, t, inferInstance, inferInstance, hs⟩

end TopologyByExample.Alpha.Transversal.Sliced
