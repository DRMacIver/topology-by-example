/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Principle
public import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# Countably many cofinal traces in a transitive model

Rows are coded by the zeroth column of a matrix of subsets of ω. A trace
contains arbitrarily late rows. The family of traces must detect every
simultaneous test whose code is in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CohenRowTraces

open TransitiveModel

open CohenSymmetry

/-- The set E contains arbitrarily late rows of A. -/
@[expose] def Frequent (κ A E : ZFSet.{u}) : Prop :=
  ∀ γ ∈ κ, ∃ i ∈ κ, γ ∈ i ∧ ∀ n ∈ ZFSet.omega, Matrix A i ∅ n → n ∈ E

/-- The countable trace principle inside a model. -/
@[expose] def TracesIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∀ A ∈ N, ∃ L ∈ N, IsCountableIn N L ∧
    (∀ E ∈ L, Frequent (aleph2In N) A E) ∧
      ∀ W ∈ N, (∀ E ∈ L, ∀ k ∈ ZFSet.omega,
        ∃ n ∈ ZFSet.omega, n ∈ E ∧ ZFSet.pair k n ∈ W) →
          ∃ i ∈ aleph2In N, ∀ k ∈ ZFSet.omega,
            ∃ n ∈ ZFSet.omega, Matrix A i ∅ n ∧ ZFSet.pair k n ∈ W

/-- One closed sentence expresses the trace principle in all transitive models. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], Satisfies N φ ↔ TracesIn N :=
  HasSentence.of_uniform (by
    unfold TracesIn Frequent Matrix
    uform_auto)

end CohenRowTraces

end TopologyByExample.Forcing
