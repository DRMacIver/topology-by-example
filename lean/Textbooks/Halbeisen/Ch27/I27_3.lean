/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.3: ranks below ω₁ and a condition whose branches meet the dense set

The item has two claims, both about an open dense set `D` of Laver conditions and a Laver condition `p` with
stem `s`. First, every node `t` of `p` extending `s` has rank `rk^p_D(t)` below `ω₁`. Second, there is a
condition `p̄` with `p ≤⁰ p̄` such that every branch through `p̄` has an initial segment `η|k` whose condition
`p̄_{η|k}` is `≤⁰` some member of `D`. Both are stated for the glossary's `laverRank`, `zeroLE`, `ptCond`,
`restrictSeq` and `IsBranchThrough`, with `ω₁` as `Ordinal.omega 1`. The ranks take values in
`WithTop Ordinal.{0}`, so the first claim is a strict comparison in that order.

Restored condition (glossary dropped list, `laverRank`): the book takes `D` to be open dense, so both claims
carry the hypothesis `hD : IsOpenDense D`. The rank is defined only on the nodes of `p`, so the first claim
quantifies over nodes `t ∈ p` extending the stem. The index `η|k` in the second claim is a node of `p̄`
because `η` is a branch through `p̄`. As in the book, `k` ranges over all of `ω`: for `k` below the length
of the stem, `η|k` is an initial segment of the stem and `p̄_{η|k} = p̄`, which is the book's own value and
the value of `ptCond` there.

The book's proof of the first claim relies on its Fact 27.2, which is not taken as a hypothesis here, since
the claim is stated for the glossary definition itself.

Not formalized: the book's proof steps are deferred to the proof stage; no part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 27.3, first claim. Let `D` be open dense and let `t` be a node of `p` extending the stem
of `p`. Then the rank of `t` is an ordinal below `ω₁`. -/
theorem laverRank_lt_omega_one (p : LaverCondition) (D : Set LaverCondition) (hD : IsOpenDense D)
    (t : List ℕ) (ht : t ∈ p) (hst : InitSeg p.stem t) :
    laverRank p D t < ((Ordinal.omega 1 : Ordinal.{0}) : WithTop Ordinal.{0}) := by
  sorry

/-- Halbeisen 27.3, second claim. Let `D` be open dense and let `p` be a Laver condition. Then there is a
condition `p̄` with `p ≤⁰ p̄` such that for every branch `η` through `p̄` there are some `k` and some
`q ∈ D` with `p̄_{η|k} ≤⁰ q`. -/
theorem exists_zeroLE_branch_ptCond_le_mem (p : LaverCondition) (D : Set LaverCondition)
    (hD : IsOpenDense D) :
    ∃ pbar : LaverCondition, zeroLE p pbar ∧
      ∀ η : ℕ → ℕ, IsBranchThrough pbar η →
        ∃ k : ℕ, ∃ q ∈ D, zeroLE (pbar.ptCond (restrictSeq η k)) q := by
  sorry

end Halbeisen
