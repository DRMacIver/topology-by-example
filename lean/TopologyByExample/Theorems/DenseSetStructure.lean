/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DenseSetProducts
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.BaireIsolated
import Mathlib.Tactic.TypeStar

/-!
# Isolated points, partition topologies and separation

Having no nowhere dense singleton characterises partition topologies. In
particular it gives a restriction on factors of nodec products that needs no
separation axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A nonempty T₁⁄₂ space always has a closed point. -/
theorem THalfSpace.hasClosedPoint [Nonempty X] (h : THalfSpace X) : HasClosedPoint X := by
  by_cases he : ∃ x : X, IsClosed ({x} : Set X)
  · exact ⟨he⟩
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun x ↦
    (h x).resolve_right (fun hx ↦ he ⟨x, hx⟩)
  exact hasClosedPoint_of_t1Space

/-- In the absence of isolated points T₁⁄₂ gives T₁. -/
theorem THalfSpace.t1 (h : THalfSpace X) (hi : ¬ HasIsolatedPoint X) : T1Space X :=
  ⟨fun x ↦ (h x).resolve_left fun hx ↦ hi ⟨x, hx⟩⟩

/-- In a door space all dense sets are open. -/
theorem SubmaximalSpace.of_door [DoorSpace X] : SubmaximalSpace X := by
  intro A hd
  rcases DoorSpace.out A with ho | hc
  · exact ho
  rw [← hc.closure_eq, hd.closure_eq]
  exact isOpen_univ

/-- A partition topology has no nonempty nowhere dense subsets. -/
theorem PartitionTopologySpace.empty_of_nowhereDense [PartitionTopologySpace X] {A : Set X}
    (ha : IsNowhereDense A) : A = ∅ := by
  have ho : IsOpen (closure A) := isClosed_compl_iff.mp
    (PartitionTopologySpace.closed _ isClosed_closure.isOpen_compl)
  exact eq_empty_of_subset_empty (subset_closure.trans (ho.interior_eq.symm.trans ha).le)

/-- A space with a partition topology is nodec. -/
theorem NodecSpace.of_partition [PartitionTopologySpace X] : NodecSpace X := by
  intro A ha
  rw [PartitionTopologySpace.empty_of_nowhereDense ha]
  exact isClosed_empty

/-- If the space is not a partition topology, it has a nowhere dense singleton. -/
theorem PartitionTopologySpace.of_no_nowhereDense_singletons
    (h : ∀ y : Y, ¬ IsNowhereDense ({y} : Set Y)) : PartitionTopologySpace Y := by
  refine ⟨fun U hu ↦ isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)⟩
  have hn : closure ({y} : Set Y) ∈ 𝓝 y := by
    by_contra hh
    apply h y
    exact isNowhereDense_iff_forall_notMem_nhds.mpr (by rintro _ rfl; exact hh)
  exact mem_of_superset hn (closure_minimal (singleton_subset_iff.mpr hy) hu.isClosed_compl)

/-- The other factor of a nodec product with a nondiscrete factor is a partition topology. -/
theorem NodecSpace.product_constraint :
    NodecSpace (X × Y) → DiscreteTopology X ∨ PartitionTopologySpace Y := by
  intro h
  refine or_iff_not_imp_left.mpr fun hx ↦ ?_
  exact PartitionTopologySpace.of_no_nowhereDense_singletons fun _ hy ↦
    hx (h.discrete_of_nowhereDense hy)

/-- Distinct singletons witness resolvability in an indiscrete space. -/
theorem ResolvableSpace.of_indiscrete [IndiscreteTopology X] [Nontrivial X] :
    ResolvableSpace X := by
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  have hd (z : X) : Dense ({z} : Set X) := dense_indiscrete (singleton_nonempty z)
  exact ⟨_, _, hd x, hd y, disjoint_singleton.mpr hne⟩

/-- Locally countable Baire T_D spaces have dense isolated points. -/
theorem DenseIsolatedPoints.of_baire_locallyCountable [TDSpace X] [LocallyCountableSpace X]
    [BaireSpace X] : DenseIsolatedPoints X :=
  TDSpace.dense_isolated_of_baire_locallyCountable

namespace OpenExtension

/-- The open extension is nodec precisely for a partition topology on the base. -/
theorem nodec_iff : NodecSpace (OpenExtension X) ↔ PartitionTopologySpace X := by
  constructor
  · intro h
    apply PartitionTopologySpace.of_no_nowhereDense_singletons
    intro x hx
    have he := h _ (isEmbedding_some.isInducing.isNowhereDense_image hx)
    rw [image_singleton] at he
    exact point_ne_some x (point_mem_of_isClosed he (singleton_nonempty _))
  intro h A ha
  have hn : IsNowhereDense (some ⁻¹' A) := by
    rw [IsNowhereDense, ← isOpenMap_some.preimage_closure_eq_closure_preimage continuous_some,
      ← isOpenMap_some.preimage_interior_eq_interior_preimage continuous_some,
      show interior (closure A) = ∅ from ha, preimage_empty]
  have he := PartitionTopologySpace.empty_of_nowhereDense hn
  refine isClosed_iff.mpr ⟨he.symm ▸ isClosed_empty, ?_⟩
  rintro ⟨z, hz⟩
  cases z with
  | point => exact hz
  | coe x => exact (eq_empty_iff_forall_notMem.mp he x hz).elim

end OpenExtension

end TopologyByExample
