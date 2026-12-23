/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.SubOstaszewski.Bridge
public import TopologyByExample.Forcing.SubOstaszewski.Syntax
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.SubOstaszewski.Construct

/-!
# Consistency of dense systems of neighbourhoods

The constructible universe of a countable transitive model satisfies diamond, so it has a dense
system of neighbourhoods on `ω₁`, hence a sub-Ostaszewski space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open SubOstaszewski

/-- A closed sentence expressing the existence of a dense system of neighbourhoods on `ω₁`. -/
def denseSystemSentence : ZFFormula := ExistsDenseSystemIn.exists_sentence.choose

theorem denseSystemSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N denseSystemSentence ↔ ExistsDenseSystemIn N :=
  ExistsDenseSystemIn.exists_sentence.choose_spec.2 N

/-- **It is consistent with ZFC that there is a dense system of neighbourhoods on `ω₁`.** -/
def denseSystemConsistent : ConsistentWithZFC ExistsDenseSystem where
  sentence := denseSystemSentence
  isSentence := ExistsDenseSystemIn.exists_sentence.choose_spec.1
  faithful := (denseSystemSentence_iff Set.univ).trans existsDenseSystemIn_univ_iff
  model := by
    obtain ⟨M, -, -, -, hD⟩ := exists_ctm_constructible.{0}
    exact ⟨M, (denseSystemSentence_iff M.carrier).mpr (existsDenseSystemIn_of_diamondIn hD)⟩

end TopologyByExample.Forcing
