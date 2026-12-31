/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Generic
public import TopologyByExample.OpenProblems.Resolved.FinalRows.CC
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Size
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Syntax
public import TopologyByExample.Forcing.Preservation.GCH
public import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# A GCH model with prescribed columns and simultaneous row tests

Start with a constructible model. The forcing with the second uncountable
cardinal as column set has that cardinality as an upper bound, is countably
closed and satisfies the second uncountable chain condition. GCH and the
first two uncountable cardinals are therefore preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

/-- A single model of GCH and the matrix principle. -/
theorem model : ∃ N : CTM.{u}, GCHIn N.carrier ∧ MatrixIn N.carrier := by
  obtain ⟨M, _, h, _, _⟩ := exists_ctm_constructible.{u}
  have hi := aleph2In_mem (M := M.carrier)
  have hy := prod_mem hi omega_mem
  let P := order hy
  obtain ⟨G, hg, -⟩ := exists_generic M P P.one_mem_P
  have hc := cc hy (gchIn_implies_chIn h)
  have hf := closed hy
  have hn := countablyClosed_aleph2CC_small_preserves_gchIn M P h hf hc (size h) hg
  have h1 := countablyClosed_aleph1In_eq M P hf hg
  have h2 : aleph2In (M.extend P hg).carrier = aleph2In M.carrier :=
    aleph2CC_preserves_alephNat M P hc hg h1 2
  refine ⟨M.extend P hg, hn, matrix_extension (hI := hi) hg ?_ ?_⟩
  · intro hu
    exact not_isCountableIn_aleph1In
      (isCountableIn_of_subset aleph1In_mem hi
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hu)
  conv_rhs => rw [← h2]
  exact hn _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In

/-- The continuum hypothesis together with the matrix of binary sequences. -/
def Hypothesis : Prop :=
  Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ MatrixIn (Set.univ : Set ZFSet.{0})

/-- Consistency of both assumptions in the same forcing extension. -/
def consistent : ConsistentWithZFC Hypothesis := by
  apply Classical.choice
  obtain ⟨N, hn, hm⟩ := model.{0}
  have hc : N.Witnesses (Cardinal.continuum.{0} = Cardinal.aleph 1) :=
    ⟨chIndependentOfZFC.toConsistentWithZFC, satisfies_chSentence_iff.mpr (gchIn_implies_chIn hn)⟩
  have hw : N.Witnesses (MatrixIn (Set.univ : Set ZFSet.{0})) :=
    CTM.Witnesses.of_sentence matrix_sentence Iff.rfl hm
  exact (hc.and hw).consistent

end TopologyByExample.Forcing.FinalRows
