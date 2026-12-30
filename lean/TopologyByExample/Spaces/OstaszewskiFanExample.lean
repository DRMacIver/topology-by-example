/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OstaszewskiFanContraction
public import TopologyByExample.Theorems.OstaszewskiFanFixedPoint
public import TopologyByExample.Theorems.OstaszewskiFanSequences
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Theorems.MediumCluster5MainClosuresHelpers
import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Analysis.Real.Cardinality

/-!
# The compact fan over Ostaszewski's space

Under diamond this compact Hausdorff space is completely normal,
contractible and sequentially compact. A closed copy of the compactified
base prevents sequentiality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open Ostaszewski OrdinalCombinatorics CompactHausdorff MediumCluster5MainClosures
open Cardinal hiding univ

/-- The compact fan over Ostaszewski's space. -/
abbrev Space (h : Diamond) := Fan (OstaszewskiSpace h)

variable (h : Diamond)

theorem base_uncountable : ¬Countable (OstaszewskiSpace h) := by
  intro hc
  have hl := Cardinal.mk_le_aleph0 (α := OstaszewskiSpace h)
  rw [cardinal_ostaszewskiSpace] at hl
  exact Cardinal.aleph0_lt_aleph_one.not_ge hl

theorem nontrivial : Nontrivial (Space h) := by
  obtain ⟨x⟩ : Nonempty (OstaszewskiSpace h) := by
    by_contra! he
    exact base_uncountable h inferInstance
  exact ⟨_, _, OnePoint.coe_ne_infty (x, (⟨1, zero_lt_one, le_rfl⟩ : Height))⟩

theorem hausdorff : T2Space (Space h) := fan_t2

theorem completelyNormal : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace_onePoint_prod_Ioc

theorem hereditarilySeparable : HereditarilySeparableSpace (Space h) :=
  onePoint_hereditarilySeparable_iff.mpr product_hereditarilySeparable_of_secondCountable_right

theorem sequentiallyCompact : SeqCompactSpace (Space h) :=
  seqCompact_iff.mpr (seqCompactSpace_ostaszewskiCompact h)

theorem not_sequential : ¬SequentialSpace (Space h) :=
  fun h' ↦ not_sequentialSpace_ostaszewskiCompact h (sequential_iff.mp h')

theorem not_radial : ¬RadialSpace (Space h) :=
  fun _ ↦ not_radialSpace_ostaszewskiCompact h radial

theorem contraction : ContractibleSpace (Space h) := contractible

theorem fixed : FixedPointProperty (Space h) := fixedPoint

theorem arcConnected : InjectivelyPathConnectedSpace (Space h) :=
  injectivelyPathConnectedSpace_onePoint_prod_Ioc

theorem no_dispersion : ¬HasCountableDispersionSet (Space h) :=
  not_hasCountableDispersionSet_onePoint_prod_Ioc (base_uncountable h)

theorem not_locallyConnected : ¬LocallyConnectedSpace (Space h) := by
  apply not_locallyConnectedSpace_onePoint_prod_Ioc
  intro hc
  have : DiscreteTopology (OstaszewskiSpace h) :=
    discreteTopology_of_totallyDisconnected_locallyConnected
  exact base_uncountable h
    (separableSpace_iff_countable.mp hereditarilySeparable_separable)

theorem cardinal : #(Space h) = 𝔠 := by
  obtain ⟨x⟩ : Nonempty (OstaszewskiSpace h) := by
    by_contra! he
    exact base_uncountable h inferInstance
  apply le_antisymm
  · refine (Cardinal.mk_le_of_surjective (fold_surjective (X := OstaszewskiSpace h))).trans ?_
    rw [Cardinal.mk_prod, Cardinal.mk_unitInterval, Cardinal.lift_id, Cardinal.lift_id]
    exact (mul_le_mul_left (cardinalityAtMostContinuum_ostaszewskiCompact h) 𝔠).trans_eq
      (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)
  · rw [← Cardinal.mk_unitInterval]
    exact Cardinal.mk_le_of_injective (closed_ray x).injective

end TopologyByExample.OstaszewskiFan
