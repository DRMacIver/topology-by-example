/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorFanPoles
public import TopologyByExample.Spaces.CantorFanGroup
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Theorems.SparseTwin022

/-!
# Compact connected fans with and without countable dense sets

Indexing the binary cube by the reals gives a separable space.
For a cube indexed by all subsets of the reals the cardinality of
even one level exceeds the bound for separable Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.CantorFan

open Cardinal

variable (s : Bool)

theorem separable : SeparableSpace (Space ℝ s) := by
  let := CantorCubeContinuum.separableSpace
  exact (surjective ℝ s).denseRange.separableSpace (continuous_join ℝ s)

theorem nonseparable : ¬SeparableSpace (Space (Set ℝ) s) := by
  intro h
  have hu : #(Space (Set ℝ) s) ≤ 2 ^ 𝔠 :=
    cardinalityAtMostTwoToContinuum_of_separable_t2
  have hc := (mk_le_of_injective (slice_injective (Set ℝ) s (middle_ne s))).trans hu
  rw [mk_arrow, lift_uzero, lift_uzero, mk_set, mk_real, mk_fintype, Fintype.card_bool] at hc
  exact (cantor _).not_ge hc

theorem real_not_cdh : ¬CountableDenseHomogeneousSpace (Space ℝ s) :=
  let := separable s
  not_cdh ℝ s

local instance : Uncountable (Set ℝ) := singleton_injective.uncountable

theorem large_not_metrizable : ¬MetrizableSpace (Space (Set ℝ) s) := not_metrizable _ _

theorem large_not_open : ¬OpenOrbitsSpace (Space (Set ℝ) s) := not_open _ _

theorem large_uncountable : ¬CountableHomeomorphismGroup (Space (Set ℝ) s) := uncountable _ _

end TopologyByExample.CantorFan
