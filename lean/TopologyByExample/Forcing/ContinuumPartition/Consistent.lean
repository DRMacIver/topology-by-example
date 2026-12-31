/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Model
public import TopologyByExample.Forcing.ContinuumPartition.Universe
public import TopologyByExample.Forcing.Logic.ZFC

/-!
# Relative consistency of the continuum partition principle

The construction starts with a countable transitive model carrying a weakly
compact cardinal. The resulting model satisfies a closed sentence which in
the universe expresses the continuum partition principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing

/-- A sentence expressing a proposition in the universe, together with a
construction of a model of the sentence from any countable transitive model
with a weakly compact cardinal. -/
structure ConsistentRelativeToWeaklyCompact (H : Prop) where
  /-- The set-theoretic sentence. -/
  sentence : ZFFormula
  /-- The sentence has no free variables. -/
  isSentence : sentence.IsSentence
  /-- Its meaning in the universe. -/
  faithful : Satisfies (Set.univ : Set ZFSet.{0}) sentence ↔ H
  /-- The relative model construction. -/
  model : ∀ (M : CTM.{0}) {κ : ZFSet.{0}}, IsWeaklyCompactIn M.carrier κ →
    ∃ W : CTM.{0}, Satisfies W.carrier sentence

/-- Under the ground-model hypothesis ZFC does not refute the sentence. -/
theorem ConsistentRelativeToWeaklyCompact.not_provable_not {H : Prop}
    (h : ConsistentRelativeToWeaklyCompact H) (M : CTM.{0}) {κ : ZFSet.{0}}
    (hw : IsWeaklyCompactIn M.carrier κ) : ¬ Provable zfcTheory (.not h.sentence) :=
  not_provable_zfc_not_of_ctm (h.model M hw)

/-- The continuum partition principle is consistent relative to a weakly
compact cardinal. -/
def continuumPartitionConsistent : ConsistentRelativeToWeaklyCompact ContinuumPartition where
  sentence := continuumPartitionSentence
  isSentence := isSentence_continuumPartitionSentence
  faithful := satisfies_continuumPartitionSentence_univ_iff
  model := fun M _ hw ↦
    let ⟨W, h⟩ := exists_ctm_continuumPartition M hw
    ⟨W, satisfies_continuumPartitionSentence_iff.mpr h⟩

end TopologyByExample.Forcing
