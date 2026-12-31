/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.OstaszewskiTrees.CompactBridge
public import TopologyByExample.Theorems.QSetExtent
import TopologyByExample.Forcing.HitSystems.QSetRow
import TopologyByExample.Forcing.SequentialModels.QSetSentence
import TopologyByExample.Forcing.OstaszewskiTrees.CompactSyntax

/-!
# A Q-set and a countably compact dense system in the same model

The Hechler iteration coding a Q-set preserves the system of neighbourhoods
on the first uncountable ordinal. This allows both one-point compactifications
to be used together.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set

public section

namespace TopologyByExample.OpenProblems.Resolved.ScatteredPair

open Forcing Forcing.SubOstaszewski

/-- The joint hypothesis for the two summands. -/
@[expose] def Hypothesis : Prop :=
  ExistsCompactDenseSystem ∧ ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q

private theorem witnessed : ∃ M : CTM.{0}, M.Witnesses Hypothesis := by
  obtain ⟨M, hp, -, hd⟩ := realised_hechler_qset_tree_compactDenseSystem.{0}
  have hq : ExistsQSetIn M.carrier := by
    by_contra hn
    exact Bool.false_ne_true (hp.noQSet.mpr hn)
  exact ⟨M, .and
    (.of_sentence ExistsCompactDenseSystemIn.exists_sentence existsCompactDenseSystemIn_univ_iff hd)
    (.of_sentence UniverseProfile.existsQSet_sentence existsQSetIn_univ_iff hq)⟩

/-- Relative consistency of the simultaneous hypotheses. -/
noncomputable def consistent : ConsistentWithZFC Hypothesis :=
  Classical.choice (let ⟨_, h⟩ := witnessed; h.consistent)

end TopologyByExample.OpenProblems.Resolved.ScatteredPair
