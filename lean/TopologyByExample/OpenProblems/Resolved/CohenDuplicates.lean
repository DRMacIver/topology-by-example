/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Model
import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Profiles
import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Profiles
import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Spaces.SmallEfimovDuplicate
import TopologyByExample.Theorems.CountablyTightSquare

/-!
# Non-ccc compacta in the Cohen model

Duplicate the interval-valued and binary branch examples. Both duplicates
fail the countable chain condition, and the first has positive dimension.
Squaring the duplicates preserves these features and destroys complete
normality, without introducing any injective convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved

open CompactHausdorff CompactProfiles Forcing.SmallSplitting

/-- A completely normal disconnected example of positive dimension. -/
public theorem op5865_of_cohen (h : CohenHypothesis) :
    CompactProfile0011000000100000010000000000 := by
  obtain ⟨X, _, _, _, hc, hn, _, _, hz, -⟩ := IntervalSplitting.op5933 h
  have ht : ¬ SeqCompactSpace X := by
    intro _
    have := finite_of_seqCompact_not_hasNontrivialConvergentSequence hn
    exact hz inferInstance
  obtain ⟨Y, t, hk, hT, hy, hcc, hct, hs, hp, he, hd⟩ := small_compact_duplicate hc ht hn
  exact ⟨Y, t, hk, hT, hy, hcc, hct, hs, hp, mt he.mp hz, hd⟩

/-- A disconnected example of positive dimension failing complete normality. -/
public theorem op5862_of_cohen (h : CohenHypothesis) :
    CompactProfile0011000000100000000000000000 := by
  obtain ⟨X, _, _, _, hc, hcc, _, hn, -, hz, hd⟩ := op5865_of_cohen h
  have : Infinite X := not_finite_iff_infinite.mp fun _ ↦
    hcc fun S _ _ ↦ S.toFinite.countable
  obtain ⟨ht, hs, hp⟩ := countablyTight_square_without_convergent_sequences hn
  exact ⟨X × X, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_prod hc hc,
    not_countableChainCondition_of_surjective continuous_fst Prod.fst_surjective hcc,
    ht, hs, hp, fun _ ↦ hz (zeroDimensionalSpace_of_prod_left (Y := X)),
    fun _ ↦ hd (preconnectedSpace_of_surjective (X := X × X)
      Prod.fst_surjective continuous_fst)⟩

/-- A zero-dimensional example failing complete normality. -/
public theorem op5864_of_cohen (h : CohenHypothesis) :
    CompactProfile0011000000100000000010000000 := by
  obtain ⟨X, _, _, _, hc, ht, hn, _, _, hz⟩ := op5935 h
  obtain ⟨Y, _, _, _, hy, hcc, _, hs, -, he, -⟩ := small_compact_duplicate hc ht hn
  have := he.mpr hz
  have : Infinite Y := not_finite_iff_infinite.mp fun _ ↦
    hcc fun S _ _ ↦ S.toFinite.countable
  obtain ⟨hct, hn', hp⟩ := countablyTight_square_without_convergent_sequences hs
  exact ⟨Y × Y, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_prod hy hy,
    not_countableChainCondition_of_surjective continuous_fst Prod.fst_surjective hcc,
    hct, hn', hp, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved
