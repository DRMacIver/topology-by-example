/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciplesBridge
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
public import TopologyByExample.Forcing.Bridge.Basic

/-!
# One sentence for the three Miller principles

Combine the sentences for reaping, grouping and approximation. Each of their
interpretations in the full universe agrees with the corresponding principle
on ordinary sets and sequences of natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open SelectionPrinciples

/-- The joint Miller principles as a single sentence of set theory. -/
def millerPrinciplesSentence : ZFFormula :=
  .and MillerReapingIn.exists_sentence.choose
    (.and MillerGroupingIn.exists_sentence.choose MillerApproximationIn.exists_sentence.choose)

theorem isSentence_millerPrinciplesSentence : millerPrinciplesSentence.IsSentence := by
  change max _ (max _ _) = 0
  rw [MillerReapingIn.exists_sentence.choose_spec.1, MillerGroupingIn.exists_sentence.choose_spec.1,
    MillerApproximationIn.exists_sentence.choose_spec.1]
  rfl

theorem millerPrinciplesSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N millerPrinciplesSentence ↔
      MillerReapingIn N ∧ MillerGroupingIn N ∧ MillerApproximationIn N :=
  and_congr (MillerReapingIn.exists_sentence.choose_spec.2 N)
    (and_congr (MillerGroupingIn.exists_sentence.choose_spec.2 N)
      (MillerApproximationIn.exists_sentence.choose_spec.2 N))

/-- In the ambient universe the sentence expresses the three principles
for families of reals and finite-prefix approximations. -/
theorem millerPrinciplesSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) millerPrinciplesSentence ↔
      MillerReaping ∧ MillerGrouping ∧ MillerApproximation :=
  (millerPrinciplesSentence_iff Set.univ).trans (and_congr MillerReapingIn.univ_iff
    (and_congr MillerGroupingIn.univ_iff MillerApproximationIn.univ_iff))

end TopologyByExample.Forcing
