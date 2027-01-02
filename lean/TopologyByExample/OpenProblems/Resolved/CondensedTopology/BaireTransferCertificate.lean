/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModels
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsUniverse
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferModel
public import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact Hausdorff tests and arbitrary topological tests

The two directions follow from separately certified consistent hypotheses. Under the
continuum hypothesis a Luzin set passes all compact Hausdorff tests and fails a topological
one. In the final model of a finite-support iteration of Hechler forcing of length `ω₂`
over a CH ground, the compact Hausdorff tests suffice. The sentence used for this model
expresses the negation of `CompactHausdorffBaireNotTopologicalBaire`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CompactBaireTests

open CondensedTopology Forcing Forcing.UniversalBaire

/-- The sentence stating that universal Baireness is determined by eventually bounded parts is
consistent with ZFC. -/
def globalizationConsistent :
    ConsistentWithZFC (GlobalizationIn (Set.univ : Set ZFSet.{0})) :=
  Classical.choice (GlobalizationIn.exists_sentence.consistent Iff.rfl exists_globalization_model)

/-- It is consistent with ZFC that every subset of a Polish space that passes all compact Hausdorff
tests passes all topological tests. -/
def notTopologicalConsistent :
    ConsistentWithZFC (¬ CompactHausdorffBaireNotTopologicalBaire) :=
  globalizationConsistent.congr globalizationIn_iff

/-- The continuum hypothesis implies the statement, and its negation is consistent. -/
def topologicalSplit : SplitByConsistentHypotheses CompactHausdorffBaireNotTopologicalBaire where
  pos := Cardinal.continuum.{0} = Cardinal.aleph 1
  neg := ¬ CompactHausdorffBaireNotTopologicalBaire
  posConsistent := chIndependentOfZFC.toConsistentWithZFC
  negConsistent := notTopologicalConsistent
  of_pos := topological_of_ch
  not_of_neg := id

assert_standard_axioms topological_of_ch
assert_standard_axioms globalizationConsistent
assert_standard_axioms notTopologicalConsistent
assert_standard_axioms topologicalSplit

end TopologyByExample.OpenProblems.Resolved.CompactBaireTests
