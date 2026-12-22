/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Axioms.PFAConsequences
import TopologyByExample.Axioms.LeafBundle001
import TopologyByExample.Axioms.PseudoIntersectionAlephOne
import TopologyByExample.Theorems.CompactSequenceClosure
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A model for two convergent sequence implications

In the PFA model with tower number and continuum both ℵ₂, the hypotheses in
TBE-OP-0404 and TBE-OP-0599 hold simultaneously. Every compact Hausdorff space
of countable tightness in this model is sequentially compact, so an infinite
one contains a nontrivial convergent sequence. Whether each weaker hypothesis
alone suffices is a separate question.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CountablyTightConvergenceModel

open PearlTopologyProceedings1 CompactHausdorff

variable (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ 𝔠 = aleph 2)

include h

/-- The antecedents of both implications hold under the certified hypotheses. -/
public theorem premises : (SetTheory.MartinsAxiom ∧ continuum.{0} ≠ aleph 1) ∧
    ℵ₁ < CardinalCharacteristics.pseudoIntersectionNumber := by
  have ma := SetTheory.martinsAxiomKappa_alephOne_of_pfa h.1
  exact ⟨Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 ⟨ma, h.2.2⟩,
    CardinalCharacteristics.aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne ma⟩

private theorem sequence {X : Type} [TopologicalSpace X] [Infinite X] [CompactSpace X]
    [T2Space X] [CountablyTightSpace X] : HasNontrivialConvergentSequence X := by
  have : SeqCompactSpace X := seqCompact_of_pfa_tower_tight h.1 h.2.1
  exact seqCompact_infinite_hasNontrivialConvergentSequence
    (not_finite_iff_infinite.mpr inferInstance)

/-- The positive consistency direction of TBE-OP-0404, relative to a supercompact. -/
public theorem op0404 : PearlClassic5MaNotChCompactT5CtHasConvSeq := by
  intro _ X _ hi hc ht hct
  exact sequence h

/-- The positive consistency direction of TBE-OP-0599, relative to a supercompact. -/
public theorem op0599 : PearlNewClassicNyikosPGtW1CompactCtHasConvSeq := by
  intro _ X _ hi hc ht hct
  exact sequence h

assert_standard_axioms premises
assert_standard_axioms op0404
assert_standard_axioms op0599

end TopologyByExample.OpenProblems.Solutions.CountablyTightConvergenceModel
