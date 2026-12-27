/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinitePathThreshold
public import TopologyByExample.Theorems.TorontoPartitionNumber
public import TopologyByExample.Theorems.SmallSpacePaths

/-!
# Partitions of the interval and the compact partition number

The minimum size of a compact partition of Baire space is ℵ₁ precisely
when there is a partition of the interval into ℵ₁ nonempty closed sets.
Under Martin's axiom for σ-centred posets it is the continuum. This
extends the homotopy conclusions for Toronto spaces to all cardinalities
at most the continuum under the same hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

namespace CardinalCharacteristics

/-- The compact partition number takes its smallest possible value exactly
when the interval admits a partition into ℵ₁ nonempty closed sets. -/
theorem compactPartitionNumber_eq_aleph_one_iff :
    compactPartitionNumber = ℵ₁ ↔ IntervalAlephOnePartition := by
  let X := _root_.CofiniteTopology OmegaOne
  let : TopologicalSpace X := inferInstanceAs (TopologicalSpace (_root_.CofiniteTopology OmegaOne))
  have : HasCofiniteTopology X := HasCofiniteTopology.canonical
  have : T1Space X := HasCofiniteTopology.t1
  have hx : #X = ℵ₁ := CofiniteOrdinals.omega_one_cardinality
  have ht : TotallyPathDisconnectedSpace X ↔ ℵ₁ < compactPartitionNumber := by
    simpa only [hx, lift_id] using
      (HasCofiniteTopology.totallyPathDisconnected_iff_lt_compactPartitionNumber (X := X))
  refine ⟨fun he ↦ by_contra fun hn ↦ ?_, fun hp ↦ ?_⟩
  · exact he.not_gt (ht.mp (SmallSpaces.totallyPathDisconnected_of_not_partition hn hx.le))
  have hn : ¬Countable X := fun h ↦ aleph0_lt_aleph_one.not_ge
    (hx.ge.trans (mk_le_aleph0_iff.mpr h))
  exact le_antisymm (le_of_not_gt fun h ↦
    HasCofiniteTopology.not_totallyPathDisconnected hp hn (ht.mpr h))
    (aleph_one_le_boundingNumber.trans
      (boundingNumber_le_dominatingNumber.trans dominatingNumber_le_compactPartitionNumber))

/-- The compact partition number reaches the continuum under Martin's
axiom for σ-centred posets. -/
theorem compactPartitionNumber_eq_continuum_of_ma
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull) : compactPartitionNumber = 𝔠 := by
  apply le_antisymm compactPartitionNumber_le_continuum
  by_contra! h
  let X := _root_.CofiniteTopology compactPartitionNumber.out
  let : TopologicalSpace X := inferInstanceAs
    (TopologicalSpace (_root_.CofiniteTopology compactPartitionNumber.out))
  have : HasCofiniteTopology X := HasCofiniteTopology.canonical
  have hx : #X = compactPartitionNumber :=
    (mk_congr _root_.CofiniteTopology.of.symm).trans (mk_out _)
  have ht := HasCofiniteTopology.totallyPathDisconnected hMA (hx.trans_lt h)
  have hlt := HasCofiniteTopology.totallyPathDisconnected_iff_lt_compactPartitionNumber.mp ht
  exact hx.not_lt (by simpa only [lift_id] using hlt)

end CardinalCharacteristics

open CardinalCharacteristics

namespace TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

/-- Under Martin's axiom for σ-centred posets an infinite path connected
Toronto space of cardinality at most the continuum is contractible. -/
theorem contractible_of_le_continuum_of_ma [PathPreconnectedSpace X]
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull) (hi : ¬Finite X) (h : #X ≤ 𝔠) :
    ContractibleSpace X := by
  have := not_finite_iff_infinite.mp hi
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  exact contractible_of_le_compactPartitionNumber
    (by simpa [compactPartitionNumber_eq_continuum_of_ma hMA] using h)

/-- Under Martin's axiom for σ-centred posets every Toronto space of
cardinality at most the continuum is semilocally simply connected. -/
theorem semiSimple_of_le_continuum_of_ma (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (h : #X ≤ 𝔠) : LocalHomotopy.SemiSimple X :=
  semiSimple_of_le_compactPartitionNumber
    (by simpa [compactPartitionNumber_eq_continuum_of_ma hMA] using h)

/-- Under Martin's axiom for σ-centred posets every Toronto space of
cardinality at most the continuum has finitely generated fundamental groups. -/
theorem fg_of_le_continuum_of_ma (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (h : #X ≤ 𝔠) : FinitelyGeneratedFundamentalGroupSpace X :=
  fg_of_semiSimple (semiSimple_of_le_continuum_of_ma hMA h)

end TorontoSpace

end TopologyByExample
