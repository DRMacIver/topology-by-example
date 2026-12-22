/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartitionActions
public import TopologyByExample.Theorems.PartitionLocal
public import TopologyByExample.Theorems.PartitionSingletons
public import TopologyByExample.Theorems.PseudoProperties

/-!
# Partition topologies with blocks of a common cardinality

Over a discrete set of infinite size `d`, take indiscrete fibres of a fixed
positive size `a`. All points are in the same homeomorphism orbit. The union
has cardinality `max d a`, and there are either `d` singleton blocks or none.
These counts and the common block size determine the tests below.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

namespace TopologyByExample.PartitionModels

/-- Tests for a partition into `d` blocks of size `a`, where `d` is infinite. -/
structure UniformProfile (Y : Type) [TopologicalSpace Y] (d a : Cardinal.{0}) : Prop where
  /-- The block decomposition. -/
  blocks : ∃ (X : Type) (_ : TopologicalSpace X) (p : Y → X),
    DiscreteTopology X ∧ #X = d ∧ IndiscreteFibres (fun _ ↦ a) p
  /-- All open sets are closed. -/
  partition : PartitionTopologySpace Y
  /-- Infinitely many open sets. -/
  opens : ¬Finite (Opens Y)
  /-- Every pair of points lies in one orbit. -/
  homogeneous : HomogeneousSpace Y
  /-- The size of the union. -/
  size : #Y = max d a
  /-- Distinguishability of all points. -/
  t0 : T0Space Y ↔ a = 1
  /-- The countable base test. -/
  second : SecondCountableTopology Y ↔ d ≤ ℵ₀
  /-- The weight bound. -/
  weight : WeightAtMostContinuum Y ↔ d ≤ 𝔠
  /-- Existence of isolated points. -/
  isolated : HasIsolatedPoint Y ↔ a = 1
  /-- There is a fixed-point-free homeomorphism. -/
  fixed : ¬HomeomorphismFixedPointProperty Y
  /-- Limit point compactness. -/
  limit : (∀ D : Set Y, D.Infinite → ∃ y, AccPt y (𝓟 D)) ↔ a ≠ 1
  /-- Countable extent. -/
  extent : (∀ D : Set Y, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) ↔ a ≠ 1 ∨ d ≤ ℵ₀
  /-- Large closed discrete subsets. -/
  large : (∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) ↔ a = 1 ∧ 𝔠 ≤ d
  /-- Finiteness of each block. -/
  locallyFinite : LocallyFiniteSpace Y ↔ a < ℵ₀
  /-- Countability of each block. -/
  locallyCountable : LocallyCountableSpace Y ↔ a ≤ ℵ₀
  /-- Local injective path connectedness. -/
  localPaths : LocallyInjectivelyPathConnectedSpace Y ↔ a = 1 ∨ 𝔠 ≤ a
  /-- A countable dispersion set can remove all but one point of each block. -/
  dispersion : HasCountableDispersionSet Y ↔ a = 1 ∨ a ≤ ℵ₀ ∧ d ≤ ℵ₀
  /-- There is only one orbit. -/
  orbits : FinitelyManyOrbitsSpace Y

private theorem selected (X : Type) (P : Prop) [Decidable P] :
    #{_x : X // P} = if P then #X else 0 := by
  change #({_x : X | P} : Set X) = _
  by_cases hp : P <;> simp [hp]

/-- Realise an infinite family of equipotent nonempty blocks. -/
theorem uniform_blocks (d a : Cardinal.{0}) (hd : ℵ₀ ≤ d) (ha : 1 ≤ a) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), UniformProfile Y d a := by
  classical
  let X := d.out
  have hX : #X = d := mk_out d
  have : Infinite X := infinite_iff.mpr (hd.trans hX.ge)
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  have : PartitionTopologySpace X := PartitionTopologySpace.of_discrete
  have : LocallyFiniteSpace X := LocallyFiniteSpace.of_discrete
  have : LocallyCountableSpace X := LocallyFiniteSpace.locally_countable
  obtain ⟨x⟩ : Nonempty X := inferInstance
  obtain ⟨Y, t, p, h⟩ := IndiscreteFibres.exists_with_sizes (fun _ : X ↦ a)
    (fun _ ↦ zero_lt_one.trans_le ha)
  refine ⟨Y, t, ⟨X, inferInstance, p, inferInstance, hX, h⟩,
    PartitionTopologySpace.of_inducing h.inducing, fun ho ↦ (h.finiteOpens_iff.mp ho).false,
    ⟨fun y z ↦ (h.partition_orbit_iff y z).mpr rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_⟩
  · refine le_antisymm ((h.cardinality_le (hd.trans (le_max_left d a))).mpr
      ⟨hX.le.trans (le_max_left _ _), fun _ ↦ le_max_right _ _⟩) ?_
    exact max_le (hX.ge.trans (mk_le_of_surjective h.surjective)) (h.fibre_le x)
  · rw [h.t0_iff, forall_const]
  · rw [h.second_iff, ← mk_le_aleph0_iff, hX]
  · rw [h.weight_iff, hX]
  · rw [h.endpoints.1]
    exact ⟨fun ⟨_, _, he⟩ ↦ he, fun he ↦ ⟨x, isOpen_discrete _, he⟩⟩
  · rw [h.partition_hfpp, selected, hX]
    split
    · exact (one_lt_aleph0.trans_le hd).ne'
    · exact zero_ne_one
  · rw [h.partition_lpc, selected, hX]
    by_cases he : a = 1 <;> simp [he, not_lt_of_ge hd, aleph0_pos]
  · rw [h.partition_extent, selected, hX]
    by_cases he : a = 1 <;> simp [he]
  · rw [h.partition_closed_discrete, selected, hX]
    by_cases he : a = 1 <;> simp [he, not_le_of_gt continuum_pos]
  · rw [h.locallyFinite_iff, and_iff_right (inferInstance : LocallyFiniteSpace X), forall_const]
  · rw [h.locallyCountable_iff, and_iff_right (inferInstance : LocallyCountableSpace X),
      forall_const]
  · rw [h.partition_paths, forall_const]
    by_cases he : a = 1 <;> simp [he]
  · rw [h.partition_dispersion, forall_const, selected, hX]
    by_cases he : a = 1 <;> simp [he, one_le_aleph0]
  · exact h.partition_orbits.mpr ((finite_singleton a).subset fun _ ⟨_, he⟩ ↦ he.symm)

end TopologyByExample.PartitionModels
