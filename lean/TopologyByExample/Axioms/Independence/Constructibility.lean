/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Constructible.CountableModel
public import TopologyByExample.Theorems.DescriptiveSetTheory.VidnyanszkyFromL

/-!
# Gödel's Axiom of Constructibility (`V = L`): Consistency Certificate

This file packages the consistency of Gödel's axiom of constructibility
`Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}` as a `ConsistentWithZFC` certificate
(`axLConsistentWithZFC`), proved directly from `exists_ctm_axL` in
`TopologyByExample.Forcing.Constructible.CountableModel`.

Combined with `vidnyanszkyCoanalyticInduction_of_satisfies_axL` from
`TopologyByExample.Theorems.DescriptiveSetTheory.VidnyanszkyFromL`, this yields
`VidnyanszkyCoanalyticInduction` under the certified `V = L` hypothesis.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

/-- Consistency certificate for Gödel's axiom of constructibility `V = L`, expressed by the closed
first-order sentence `axL.{0}` from `TopologyByExample.Forcing.Constructible.CountableModel`. -/
def axLConsistentWithZFC : ConsistentWithZFC (Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) where
  sentence := axL.{0}
  isSentence := isSentence_axL.{0}
  faithful := Iff.rfl
  model := exists_ctm_axL.{0}

end TopologyByExample.Forcing
