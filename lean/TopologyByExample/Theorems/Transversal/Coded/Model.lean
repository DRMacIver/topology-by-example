/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Coded.Escape
public import TopologyByExample.Theorems.Transversal.Sliced.Model

/-!
# Cofinite capture on every row in the fourth gap in ZFC

The first splitting construction supplies the missing almost
disjoint family for the labelled space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Coded

/-- A countable strongly Fréchet–Urysohn space in the fourth gap
with the full dichotomy, even in the stronger all-row form. -/
theorem exists_space :
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @AlmostDiscreteSpace ℕ t ∧
      @FrechetUrysohnSpace ℕ t ∧ @StronglyFrechetUrysohn ℕ t ∧
      @Space .four ℕ t ∧ ¬@Space .three ℕ t ∧
      (∀ x, @AllRowsAt ℕ t x) ∧ @UnrestrictedFullTransversalDichotomy ℕ t ∧
      @FullTransversalDichotomy ℕ t ∧ ¬@PartialTransversalDichotomy ℕ t := by
  obtain ⟨M, hm, hi, ht⟩ := exists_escaping_mad
  exact Sliced.of_mad hm hi ht

end TopologyByExample.Alpha.Transversal.Coded
