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
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Spaces.SmallSeparablePullback
import TopologyByExample.Theorems.CountablyTightSquare

/-!
# Separable small compacta of uncountable spread

The zero-dimensional example comes from a pullback over the square of the
interval, followed by a square to destroy complete normality. Take its
product with the connected interval branch compactum and collapse a single
horizontal slice. The result is connected and still contains a copy of the
zero-dimensional example. Adjoining an isolated point gives a disconnected
example of positive dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved

open CompactHausdorff CompactProfiles Forcing.SmallSplitting

private theorem wide_square (h : CohenHypothesis) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ #X ≤ 𝔠 ∧
      SeparableSpace X ∧ CountablyTightSpace X ∧ ¬ HasNontrivialConvergentSequence X ∧
      ¬ CompletelyNormalSpace X ∧ ¬ CountableSpread X ∧ ZeroDimensionalSpace X := by
  obtain ⟨X, _, _, _, hc, ht, hn, -, _, _⟩ := op5935 h
  have := hereditarilySeparable_countablyTight (X := X)
  obtain ⟨Y, _, _, _, hy, _, _, hs, _, hw⟩ :=
    exists_small_separable_uncountable_spread hc ht hn
  have : Infinite Y := not_finite_iff_infinite.mp fun _ ↦
    hw ⟨fun _ _ ↦ Set.toFinite _ |>.countable⟩
  obtain ⟨hct, hn', hp⟩ := countablyTight_square_without_convergent_sequences hs
  have he : IsEmbedding (fun y : Y ↦ (y, y)) :=
    ⟨.of_comp (continuous_id.prodMk continuous_id) continuous_fst .id,
      fun _ _ h ↦ (Prod.mk.inj h).1⟩
  exact ⟨Y × Y, inferInstance, inferInstance, inferInstance, cardinalityAtMostContinuum_prod hy hy,
    inferInstance, hct, hn', hp, fun _ ↦ hw (countableSpread_of_embedding he), inferInstance⟩

/-- A separable zero-dimensional compactum failing hereditary separability
and complete normality. -/
public theorem op5926_of_cohen (h : CohenHypothesis) :
    CompactProfile0011011000100000000010000000 := by
  obtain ⟨X, t, hk, hT, hc, hs, ht, hn, hp, hw, hz⟩ := wide_square h
  exact ⟨X, t, hk, hT, hc, hs, ht, hn, hp,
    fun _ ↦ hw countableSpread_of_hereditarilySeparable, hz⟩

/-- The connected example obtained by collapsing one slice of a product
with the interval branch compactum. -/
public theorem op5925_of_cohen (h : CohenHypothesis) :
    CompactProfile0011011000100000000000000001 := by
  obtain ⟨X, _, _, _, hc, _, _, hn, hp, hw, -⟩ := wide_square h
  obtain ⟨C, _, _, _, hy, ht, hs, -, _, _⟩ := IntervalSplitting.op5934 h
  have : Infinite X := not_finite_iff_infinite.mp fun _ ↦
    hw ⟨fun _ _ ↦ Set.toFinite _ |>.countable⟩
  have : Nontrivial C := not_subsingleton_iff_nontrivial.mp fun _ ↦ ht inferInstance
  have := hereditarilySeparable_countablyTight (X := C)
  have := hereditarilySeparable_separable (X := C)
  obtain ⟨p, q, hne⟩ := exists_pair_ne C
  have he := PointedCone.isEmbedding_slice (X := X) p hne
  refine ⟨PointedCone X C q, inferInstance, PointedCone.compactSpace, PointedCone.t2Space,
    (mk_le_of_surjective PointedCone.quot_surjective).trans
      (cardinalityAtMostContinuum_prod hc hy),
    PointedCone.separableSpace, PointedCone.countablyTightSpace,
    PointedCone.not_hasNontrivialConvergentSequence hn hs,
    fun _ ↦ hp he.isInducing.completelyNormalSpace, ?_, PointedCone.preconnectedSpace⟩
  intro _
  have := countableSpread_of_hereditarilySeparable (X := PointedCone X C q)
  exact hw (countableSpread_of_embedding he)

/-- Adjoining an isolated point gives a disconnected example that is
not zero-dimensional. -/
public theorem op5924_of_cohen (h : CohenHypothesis) :
    CompactProfile0011011000100000000000000000 := by
  obtain ⟨X, _, _, _, hc, _, ht, hn, hp, hw, _⟩ := op5925_of_cohen h
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦
    hw countable_hereditarilySeparable
  refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hc, mk_le_aleph0.trans aleph0_le_continuum⟩,
    inferInstance, countablyTightSpace_sum_iff.mpr ⟨ht, sequential_countablyTight⟩,
    fun e ↦ (hasNontrivialConvergentSequence_sum_iff.mp e).elim hn
      finite_not_hasNontrivialConvergentSequence,
    fun e ↦ hp (completelyNormalSpace_sum_iff.mp e).1,
    fun e ↦ hw (hereditarilySeparableSpace_sum_iff.mp e).1, ?_, not_preconnectedSpace_sum⟩
  intro hz
  have := (zeroDimensionalSpace_sum_iff.mp hz).1
  exact not_subsingleton X subsingleton_of_preconnected_totallyDisconnected

end TopologyByExample.OpenProblems.Resolved
