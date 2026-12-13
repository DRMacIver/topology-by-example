/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Bridge
public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Model
public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Sentence
public import TopologyByExample.Forcing.Bridge.Basic

/-!
# Simon’s consistency question for groups of cardinality ℵ₁

The question reported by M. Hrušák and J. T. Moore in *Open Problems in
Topology II*, chapter 10, p. 113 (the discussion of Problem 10), allows a
consistency answer. It asks for a nondiscrete extremally disconnected group
of size ℵ₁. As printed, it puts no lower bound on the size of nonempty open
sets. Indeed, the example below has a countable open subgroup.

We use the classical selective-ultrafilter construction discussed there
(Sirota and Louveau, see also O. Sipacheva, *Free Boolean Topological Groups*,
arXiv:1612.04878, Theorem 8.2(i)). Take the group of all subsets of
the naturals, with symmetric difference. Each neighborhood of the identity
contains all finite subsets of some member of the ultrafilter. CH gives
the required size.

For a stronger example under diamond in which every countable set is closed
discrete, see C. A. Martínez-Ranero and U. A. Ramos-García, *On a construction
of Malykhin*, Topology Proceedings 53 (2019), Theorem 1.1.

The closed sentence directly expresses the existence of a group with the
specified topological and cardinal properties. The construction is carried
out inside a generic extension preserving CH. The forcing orders infinite
subsets of the naturals by almost inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open SetTheoreticFlagship Forcing

/-- A countable transitive model satisfying the group sentence. -/
theorem sentence_model : ∃ N : CTM.{0}, Satisfies N.carrier sentence := by
  obtain ⟨N, hN⟩ := group_model
  exact ⟨N, satisfies_sentence.mpr hN⟩

/-- Positive answer to the consistency question as printed. -/
def consistent : ConsistentWithZFC SimonExtremallyDisconnectedGroupAlephOne where
  sentence := sentence
  isSentence := sentence_closed
  faithful := satisfies_sentence.trans faithful
  model := sentence_model

/-- The group sentence cannot be refuted in the project's ZFC proof system. -/
theorem not_provable_not : ¬Provable zfcTheory (.not sentence) :=
  consistent.not_provable_not

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
