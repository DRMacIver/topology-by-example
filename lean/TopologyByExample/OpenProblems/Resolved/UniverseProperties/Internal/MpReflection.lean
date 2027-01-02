/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerCantor
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.OpenProblems.Resolved.MengerProductApplication
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Menger productivity on the real line

The model predicate tests subspaces of Cantor space. In the universe it agrees with the
catalogue statement on all subspaces of the real line. Thus an instance of either sign in
a countable transitive model supplies a certificate about that same topological property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

/-- The statement in the universe is precisely Menger productivity on sets of reals. -/
theorem univ_iff : Mp (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.Mp :=
  univ_iff_mengerProductive.trans
    (OpenProblems.Solutions.op0145_iff_mengerProductive.symm.trans
      UniverseProperty.Mp_iff_catalogue.symm)

/-- A model of the coded statement witnesses productivity on the real line. -/
theorem witnesses {M : CTM.{0}} (h : Mp M.carrier) : M.Witnesses UniverseProperty.Mp :=
  .of_sentence exists_sentence univ_iff h

/-- A counterexample in a model witnesses the negation of the same sentence. -/
theorem witnesses_not {M : CTM.{0}} (h : ¬ Mp M.carrier) : M.Witnesses (¬ UniverseProperty.Mp) :=
  .of_sentence exists_sentence.not (not_congr univ_iff) h

assert_standard_axioms univ_iff

end TopologyByExample.Forcing.Internal.Mp
