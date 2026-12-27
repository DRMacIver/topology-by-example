/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerTheorem
public import TopologyByExample.Spaces.SplitPowerStudy

/-!
# Martin's axiom and split Cantor powers

At the first uncountable cardinal Martin's axiom gives a compact
separable countable dense homogeneous space of uncountable tightness.
The continuum hypothesis prevents the same power from being
countable dense homogeneous.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal SetTheory SplitPower

variable (A : SplitSet) (I : Type)

theorem split_small (hi : #I < 𝔠) (hma : MartinsAxiomSigmaCentredFull) :
    CountableDenseHomogeneousSpace (I → A.Point) :=
  below_continuum (schedulable A.saturated A.oscillates A.lambda) hi hma

theorem split_first (hi : #I = ℵ₁) (hma : MartinsAxiomKappa ℵ₁) :
    CountableDenseHomogeneousSpace (I → A.Point) :=
  cdh_ma (schedulable A.saturated A.oscillates A.lambda) aleph0_lt_aleph_one.le
    hi.le (small_one hi) hma

theorem split_iff (hma : MartinsAxiomSigmaCentredFull) :
    CountableDenseHomogeneousSpace (I → A.Point) ↔ #I ≠ 𝔠 := by
  constructor
  · exact fun h hi ↦ A.no_cdh I hi h
  intro h
  rcases lt_or_gt_of_ne h with hi | hi
  · exact split_small A I hi hma
  constructor
  intro D _ hD hd
  exact (A.not_separable I hi ⟨D, hD, hd⟩).elim

theorem witness (hma : MartinsAxiomKappa ℵ₁) :
    CountableDenseHomogeneousSpace (FirstIndex → A.Point) ∧
      SeparableSpace (FirstIndex → A.Point) ∧ ¬CountablyTightSpace (FirstIndex → A.Point) :=
  ⟨split_first A _ mk_first hma, A.small_separable _ (small_one mk_first), A.no_tight _⟩

end TopologyByExample.MartinPower
