/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Guess
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.CardinalRules
import TopologyByExample.OpenProblems.Resolved.SplittingCompacta
import TopologyByExample.OpenProblems.Resolved.SubOstaszewski.Tree
import TopologyByExample.Theorems.SplittingCompacta.Supports

/-!
# Obstructions from splitting compacta and sub-Ostaszewski spaces

A splitting family with supports gives both counterexamples from the weaker
splitting principle. A single compactification obstruction works for all
the ways of obtaining a sub-Ostaszewski space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty UniversePrinciple

/-- The splitting compactum refutes sequentiality at countable tightness. -/
theorem LS_imp_not_A (h : LS) : ¬A := fun ha ↦
  A_iff_catalogue.mp ha (OpenProblems.SplittingCompacta.op1340_of_splittingPrinciple
    (SplittingCompacta.SupportedSplitting.splittingPrinciple h))

/-- The same compactum refutes sequential compactness under complete normality. -/
theorem LS_imp_not_B (h : LS) : ¬B := fun hb ↦
  B_iff_catalogue.mp hb (OpenProblems.SplittingCompacta.op1343_of_splittingPrinciple
    (SplittingCompacta.SupportedSplitting.splittingPrinciple h))

/-- The compactification of a sub-Ostaszewski space refutes `K`. -/
theorem SO_imp_not_K (h : ExistsSubOstaszewskiSpace) : ¬K := fun hk ↦ by
  obtain ⟨X, _, _, _, _, hn⟩ := h.exists_compact
  exact hn (hk X)

/-- Failure of `O` gives a sub-Ostaszewski space. -/
theorem not_O_imp_SO (h : ¬O) : ExistsSubOstaszewskiSpace :=
  existsSubOstaszewskiSpace_of_binarySouslinTree (tree_of_not_O h)

/-- A Souslin tree suffices for the compactification obstruction. -/
theorem not_O_imp_not_K (h : ¬O) : ¬K := SO_imp_not_K (not_O_imp_SO h)

/-- Under CH the construction from a tree also yields a countably compact counterexample. -/
theorem BN_and_not_O_imp_not_N (hb : BN) (ho : ¬O) : ¬N := fun hn ↦
  N_iff_catalogue.mp hn
    (OpenProblems.SubOstaszewski.op4864_of_binarySouslinTree (tree_of_not_O ho) (BN_iff.mp hb))

/-- An escaping guess gives a compact counterexample to perfect normality. -/
theorem EG_imp_not_K (h : EscapingGuess) : ¬K :=
  SO_imp_not_K (existsSubOstaszewskiSpace_of_escapingGuess h)

/-- An escaping guess also gives a countably compact counterexample to compactness. -/
theorem EG_imp_not_N (h : EscapingGuess) : ¬N := fun hn ↦
  N_iff_catalogue.mp hn (OpenProblems.SubOstaszewski.op4864_of_exists
    (existsCountablyCompactSubOstaszewskiSpace_of_escapingGuess h))

end TopologyByExample.UniverseRules
