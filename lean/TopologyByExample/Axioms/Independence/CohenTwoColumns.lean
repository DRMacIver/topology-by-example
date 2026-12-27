/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.CohenSymmetry.Faithful
public import TopologyByExample.Forcing.CohenSymmetry.Model
public import TopologyByExample.Forcing.CohenSymmetry.Syntax

/-!
# Consistency of the compact Hausdorff two-column hypothesis

A single closed sentence expresses the internal statement in every
transitive model. Its interpretation in the universe is exactly the
compact Hausdorff hypothesis, and it holds in the extension adding
ω₂ Cohen reals to a countable transitive model of GCH.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

/-- A closed sentence for the two-column hypothesis including the cover
and the injection of tagged subsets. -/
def cohenTwoColumnsSentence : ZFFormula := CohenSymmetry.exists_sentence.choose

/-- Interpretation in any transitive model. -/
theorem cohenTwoColumnsSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N cohenTwoColumnsSentence ↔ CohenSymmetry.HypothesisIn N :=
  CohenSymmetry.exists_sentence.choose_spec.2 N

/-- A Cohen-model consistency certificate for the compact Hausdorff hypothesis. -/
def cohenTwoColumnsConsistent : ConsistentWithZFC CompactHausdorff.Cohen.Hypothesis where
  sentence := cohenTwoColumnsSentence
  isSentence := CohenSymmetry.exists_sentence.choose_spec.1
  faithful := (cohenTwoColumnsSentence_iff Set.univ).trans CohenSymmetry.faithful
  model := by
    obtain ⟨N, hn⟩ := CohenSymmetry.exists_model.{0}
    exact ⟨N, (cohenTwoColumnsSentence_iff N.carrier).mpr hn⟩

end TopologyByExample.Forcing
