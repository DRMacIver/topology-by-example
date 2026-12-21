/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Compact
public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Selections
public import TopologyByExample.OpenProblems.Resolved.CompactStarEquivalences

/-!
# Completely normal Corson compacta with nonparacompact subspaces

Under the hypotheses of Model 7a, replacing each isolated point of the Cantor tree
over an uncountable Q-set by a compact image of the Suslin double arrow yields a
nonparacompact space whose one-point compactification is completely normal and Corson.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CorsonAnswers

open GruenhageKoszmider FrontierMined CompactProfiles

/-- The joint hypotheses of the forcing library's Model 7a. -/
abbrev Model : Prop :=
  SuslinLine.ExistsBinarySouslinTree ∧ SetTheory.MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2

/-- TBE-OP-4813 has an affirmative answer under the hypotheses of Model 7a. -/
theorem op4813 (h : Model) : ChFrontier24NotHparAndT5AndCorson := by
  obtain ⟨G, -, hc, -⟩ := exists_system h.1 h.2.1 h.2.2.1
  exact ⟨OnePoint (Space G), inferInstance, inferInstance, inferInstance,
    not_hereditarilyParacompact G, completelyNormal G, corson G hc⟩

/-- The corresponding large disconnected Corson profile, TBE-OP-5798. -/
theorem op5798 (h : Model) : CompactProfile0000000011111100010000000010 :=
  CompactStarEquivalences.op4813_iff_op5798.mp (op4813 h)

end TopologyByExample.OpenProblems.Resolved.CorsonAnswers
