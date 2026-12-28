/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# Escape from finite positive observations

The branch is a subset of the first uncountable ordinal. A record
`(a,n,k,s)` offers answer `k` at stage `a` and input `n` when the finite
set `s` is contained in the branch below `a`. The rules may be partial
and may offer several answers at one input.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEscape

open TransitiveModel

/-- The rule book offers the answer through some finite positive observation. -/
def Offers (R X a n k : ZFSet.{u}) : Prop :=
  ∃ s : ZFSet.{u}, Set.Finite {i | i ∈ s} ∧ s ⊆ a ∧ s ⊆ X ∧
    ZFSet.pair a (ZFSet.pair n (ZFSet.pair k s)) ∈ R

/-- One family beats every branch at all closure points where the rules are total.
The function defining the closure points may depend on the branch. -/
def EscapeIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ R ∈ M, ∃ g ∈ funsIn M (aleph1In M) (omegaFunsIn M),
    ∀ X ∈ M, X ⊆ aleph1In M →
      ∃ b ∈ M, ZFSet.IsFunc (aleph1In M) (aleph1In M) b ∧
        ∀ a ∈ aleph1In M, (∀ i ∈ a, apply b i ∈ a) →
          (∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, Offers R X a n k) →
          ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, n ∉ N ∧
            ∃ k ∈ ZFSet.omega, Offers R X a n k ∧ k ∈ apply (apply g a) n

end TopologyByExample.Forcing.CohenEscape
