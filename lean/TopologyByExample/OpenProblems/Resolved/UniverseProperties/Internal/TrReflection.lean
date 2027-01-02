/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.Tr
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismRules

/-!
# Interpreting triviality of automorphisms in the universe

The two directions of Stone duality used in the forcing constructions employ different
formulations on the Boolean algebra. Their equivalence in a transitive model lets us use
a single sentence for both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

/-- The internal statement read in the universe is exactly triviality of every
autohomeomorphism of the Stone–Čech remainder of the natural numbers. -/
theorem univ_iff : Tr (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.Tr :=
  ⟨fun h ↦ (automorphismsInducedIn_univ_iff.mp (iff_automorphismsInducedIn.mp h)).tr,
    fun h ↦ by_contra fun hn ↦ (not_iff.mp hn).not_tr h⟩

/-- A positive instance supplies the sentence and a witnessing model. -/
theorem witnesses {M : CTM.{0}} (h : Tr M.carrier) : M.Witnesses UniverseProperty.Tr :=
  .of_sentence exists_sentence univ_iff h

/-- A nontrivial automorphism witnesses the negation of the same sentence. -/
theorem witnesses_not {M : CTM.{0}} (h : ¬ Tr M.carrier) : M.Witnesses (¬ UniverseProperty.Tr) :=
  .of_sentence exists_sentence.not (not_congr univ_iff) h

end TopologyByExample.Forcing.Internal.Tr
