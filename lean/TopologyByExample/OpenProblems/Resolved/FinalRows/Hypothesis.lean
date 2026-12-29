/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Lists

/-!
# Prescribing columns and meeting tests on rows

The number of columns is at least the number of subsets of the first
uncountable ordinal. Countable patterns occur in fresh columns. Countable
families of accessible lists impose simultaneous tests on all rows outside
a countable exceptional set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y F B L r x p q : ZFSet.{u}} {hy : Y ∈ V}

/-- Finite assignments of accessible lists to distinct rows. -/
def assignments (V : Set ZFSet.{u}) [TransitiveModel V] (Y : ZFSet.{u}) :=
  finPartialFunsIn V (aleph1In V) (lists V (patterns V Y))

/-- Column `i` records the bits of the graph `w` on pairs of rows and integers. -/
def Records (F i w : ZFSet.{u}) : Prop :=
  ∀ a ∈ w, ZFSet.pair (ZFSet.pair (fst (fst a)) (ZFSet.pair i (snd (fst a)))) (snd a) ∈ F

/-- A binary matrix with dense rows, arbitrary countable column patterns,
and simultaneous tests on tails of the set of rows. -/
def MatrixIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ I ∈ V, HasInjectionIn V (powersetIn V (aleph1In V)) I ∧
    ∃ F ∈ V, ZFSet.IsFunc (ZFSet.prod (aleph1In V) (ZFSet.prod I ZFSet.omega)) (zfNat 2) F ∧
      (∀ s ∈ patterns V (ZFSet.prod I ZFSet.omega), ∃ r ∈ aleph1In V, Contains F r s) ∧
      (∀ J ∈ cntSubsetsIn V (aleph1In V),
        ∀ w ∈ funsIn V (ZFSet.prod J ZFSet.omega) (zfNat 2),
          ∀ B ∈ cntSubsetsIn V I, ∃ i ∈ I, i ∉ B ∧ Records F i w) ∧
      ∀ A ∈ cntSubsetsIn V (lists V (patterns V (ZFSet.prod I ZFSet.omega))),
        ∃ E ∈ cntSubsetsIn V (aleph1In V),
          Valid (assignments V (ZFSet.prod I ZFSet.omega)) F {ZFSet.pair E A}

end TopologyByExample.Forcing.FinalRows
