/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClubLabels.Guess
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Model

/-!
# Small branch spaces and labelled interval partitions in one extension

Use the Cohen model for the branch spaces and keep the club guesses from
the constructible ground model. The ground model is the one used in
`SmallSplitting.exists_model`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting work directed by Deklan Webster.
-/

open Set

public section

namespace TopologyByExample.OpenProblems.Resolved.ClubLabels

open Forcing Forcing.TransitiveModel Forcing.SmallSplitting

/-- The branch splitting principle with the power equality and subclub guesses. -/
@[expose] def Hypothesis : Prop :=
  CohenHypothesis ∧ Guesses (univ : Set ZFSet.{0})

private theorem witnessed : ∃ M : CTM.{0}, M.Witnesses Hypothesis := by
  obtain ⟨M, -, hgc, hd, -⟩ := exists_ctm_constructible.{0}
  have hk := aleph2In_mem (M := M.carrier)
  let P := cohenPoset M.carrier (aleph2In M.carrier) hk
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hc, hp, -, -⟩ := cohenPoset_aleph2_cardinal_axioms M hgc hG
  have hcc := cohenPoset_hasCCC hk
  unfold ContinuumEqAleph2In at hc
  rw [ccc_aleph2In_eq M P hcc hG] at hc
  have hs := principle_extension M hk hG hc.1 hc.2
  refine ⟨M.extend _ hG, .and (.and ?_ ?_) (.of_sentence sentence Iff.rfl
    (extension M P hd hcc hG))⟩
  · exact .of_sentence
      ⟨powerAleph1EqContinuumSentence, isSentence_powerAleph1EqContinuumSentence,
        fun _ _ ↦ satisfies_powerAleph1EqContinuumSentence_iff⟩ Iff.rfl hp
  · exact .of_sentence SmallSplitting.exists_sentence Iff.rfl hs

/-- The joint hypotheses are consistent relative to ZFC. -/
noncomputable def consistent : ConsistentWithZFC Hypothesis :=
  Classical.choice (let ⟨_, h⟩ := witnessed; h.consistent)

end TopologyByExample.OpenProblems.Resolved.ClubLabels
