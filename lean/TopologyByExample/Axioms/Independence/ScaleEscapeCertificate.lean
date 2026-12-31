/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Spaces.ScaleWithEscapePoint

/-!
# An independence certificate for the K-analytic example

The sentence used here expresses the bounding number equation. Its faithfulness
for the topological question in the ambient universe follows from
`TopologyByExample.ScaleEscape.exists_iff`. The two models are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ScaleEscape

/-- Independence certificate for the sentence expressing `𝔟 = ℵ₁`, which read in the universe
`ZFSet.{0}` is equivalent to the existence of an uncountable K-analytic space whose compact
subsets are all countable. -/
def existenceIndependentOfZFC :
    Forcing.IndependentOfZFC (∃ (X : Type) (t : TopologicalSpace X),
      @CompactSetsCountable X t ∧ @CompactlyAnalytic X t ∧ ¬Countable X) :=
  Forcing.boundingNumberEqAleph1IndependentOfZFC.congr exists_iff.symm

end TopologyByExample.ScaleEscape
