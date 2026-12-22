/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianHSpace
public import TopologyByExample.Theorems.DendriteComponents
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.SparseTwin058
public import Mathlib.Topology.ExtremallyDisconnected
import TopologyByExample.Theorems.ConnectednessExtremes
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.StoneComponents
import Mathlib.Tactic.TypeStar

/-!
# Weakly contractible components

An open connected component of an extremally disconnected quasi-sober
space has a generic point. In a normal P-space each component is
ultraconnected, and maps from compact sequential spaces into it are
nullhomotopic. Both criteria give vanishing of all positive homotopy
groups without assuming that the whole space is connected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Maps from sequential spaces to P-spaces pull back principal upper sets
in the specialisation preorder to open sets. -/
theorem PSpace.isOpen_specializes [PSpace X] {Y : Type*} [TopologicalSpace Y]
    [SequentialSpace Y] {f : Y → X} (hf : Continuous f) (x : X) :
    IsOpen {y | f y ⤳ x} := by
  apply isClosed_compl_iff.mp
  refine IsSeqClosed.isClosed ?_
  intro u y hu hy hx
  have ht : Tendsto (f ∘ u) atTop (𝓝 (f y)) := (hf.tendsto y).comp hy
  obtain ⟨V, ho, hv, -, hs⟩ := PSpace.exists_isOpen_specializes (countable_range (f ∘ u))
    isOpen_univ (mem_univ (f y))
  obtain ⟨n, hn⟩ := (ht.eventually (ho.mem_nhds hv)).exists
  exact hu n ((hs _ (mem_range_self n) hn).trans hx)

/-- Maps from compact sequential domains into a nonempty ultraconnected P-space contract. -/
theorem PSpace.nullhomotopic_of_ultraconnected [PSpace X] [UltraconnectedSpace X]
    [Nonempty X] {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [SequentialSpace Y]
    (f : C(Y, X)) : f.Nullhomotopic := by
  classical
  let U (x : X) := {y | f y ⤳ x}
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U
    (PSpace.isOpen_specializes f.continuous) fun y _ ↦ mem_iUnion.mpr ⟨f y, specializes_rfl⟩
  have aux (t : Finset X) : ∃ p : X, ∀ x ∈ t, x ⤳ p := by
    induction t using Finset.induction_on with
    | empty => exact ⟨Classical.arbitrary X, by simp⟩
    | @insert x t _ ih =>
      obtain ⟨q, hq⟩ := ih
      obtain ⟨p, hxp, hqp⟩ := UltraconnectedSpace.exists_specializes x q
      refine ⟨p, fun y hy ↦ ?_⟩
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact hxp
      exact (hq y hy).trans hqp
  obtain ⟨p, hp⟩ := aux s
  refine ⟨p, SpecializationContractions.homotopic_of_specializes fun y ↦ ?_⟩
  obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp (hs (mem_univ y))
  exact (show f y ⤳ x from hy).trans (hp x hx)

/-- Spheres are compact sequential domains in every finite dimension. -/
theorem PSpace.weakContractible_of_ultraconnected [PSpace X] [UltraconnectedSpace X]
    [Nonempty X] : LocalHomotopy.WeakContractible X :=
  ⟨inferInstance, fun _ f ↦ PSpace.nullhomotopic_of_ultraconnected f⟩

/-- A normal P-space has ultraconnected components. -/
theorem PSpace.ultraconnected_connectedComponent [PSpace X] [NormalSpace X] (x : X) :
    UltraconnectedSpace (connectedComponent x) := by
  have : NormalSpace (connectedComponent x) :=
    isClosed_connectedComponent.isClosedEmbedding_subtypeVal.normalSpace
  have : PreconnectedSpace (connectedComponent x) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent
  have : StronglyConnectedSpace (connectedComponent x) := PSpace.stronglyConnectedSpace
  exact ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace

/-- Path components agree with connected components in a normal P-space,
and all are weakly contractible. -/
theorem PSpace.weakContractible_pathComponent [PSpace X] [NormalSpace X] (x : X) :
    LocalHomotopy.WeakContractible (pathComponent x) := by
  have := PSpace.ultraconnected_connectedComponent x
  have : Nonempty (connectedComponent x) := ⟨⟨x, mem_connectedComponent⟩⟩
  have hp : IsPathConnected (connectedComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mpr PathPreconnectedSpace.pathConnectedSpace
  rw [Subset.antisymm (pathComponent_subset_component x)
    (hp.subset_pathComponent mem_connectedComponent)]
  exact PSpace.weakContractible_of_ultraconnected

/-- Each component of an extremally disconnected quasi-sober space with
open components has a generic point. -/
theorem genericPoint_connectedComponent_of_quasiSober [QuasiSober X]
    [ExtremallyDisconnected X] (h : LocalHomotopy.OpenComponents X) (x : X) :
    ∃ e, IsGenericPoint e (connectedComponent x) := by
  have := StoneComponents.locally_connected h
  exact QuasiSober.sober (isIrreducible_connectedComponent_of_extremallyDisconnected x)
    isClosed_connectedComponent

/-- Intersecting an open neighbourhood with its component gives an open
neighbourhood that contracts to the generic point of the component. -/
theorem localContractible_of_quasiSober_extremallyDisconnected [QuasiSober X]
    [ExtremallyDisconnected X] (h : LocalHomotopy.OpenComponents X) :
    LocalHomotopy.LocalContractible X := by
  intro x U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨e, he⟩ := genericPoint_connectedComponent_of_quasiSober h x
  let W := connectedComponent x ∩ V
  have hw : IsOpen W := (LocalHomotopy.components_iff.mp h x).inter ho
  have hew : e ∈ W := ⟨he.mem, (he.specializes mem_connectedComponent).mem_open ho hx⟩
  have : HasGenericPoint W :=
    ⟨⟨e, hew⟩, fun z ↦ (subtype_specializes_iff _ _).mpr (he.specializes z.property.1)⟩
  exact ⟨W, hw.mem_nhds ⟨mem_connectedComponent, hx⟩, hw, inter_subset_right.trans hv,
    HasGenericPoint.contractible⟩

/-- With all components open, path components are contractible as well. -/
theorem contractible_pathComponent_of_quasiSober [QuasiSober X] [ExtremallyDisconnected X]
    (h : LocalHomotopy.OpenComponents X) (x : X) : ContractibleSpace (pathComponent x) := by
  obtain ⟨e, he⟩ := genericPoint_connectedComponent_of_quasiSober h x
  have : HasGenericPoint (connectedComponent x) :=
    ⟨⟨e, he.mem⟩, fun y ↦ (subtype_specializes_iff _ _).mpr (he.specializes y.property)⟩
  have hc : ContractibleSpace (connectedComponent x) := HasGenericPoint.contractible
  have hp : IsPathConnected (connectedComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  rw [Subset.antisymm (pathComponent_subset_component x)
    (hp.subset_pathComponent mem_connectedComponent)]
  exact hc

/-- Contractibility of each path component implies weak contractibility there. -/
theorem weakContractible_pathComponent_of_quasiSober [QuasiSober X] [ExtremallyDisconnected X]
    (h : LocalHomotopy.OpenComponents X) (x : X) :
    LocalHomotopy.WeakContractible (pathComponent x) := by
  have := contractible_pathComponent_of_quasiSober h x
  exact LocalHomotopy.weakContractible_of_contractible

namespace LocalHomotopy

variable (h : ∀ x : X, WeakContractible (pathComponent x))
include h

/-- Weakly contractible path components give trivial fundamental groups. -/
theorem subsingleton_fundamentalGroup_of_weak_components (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  have := subsingleton_homotopyGroup_of_weak_pathComponent (h x) 1 one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).symm.injective.subsingleton

/-- Weakly contractible path components give finite fundamental groups. -/
theorem finiteFundamentalGroup_of_weak_components : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := subsingleton_fundamentalGroup_of_weak_components h x; infer_instance⟩

/-- Weakly contractible path components give torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroup_of_weak_components : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (subsingleton_fundamentalGroup_of_weak_components h x).elim _ _⟩

/-- Weakly contractible path components imply asphericity. -/
theorem aspherical_of_weak_components : AsphericalSpace X :=
  ⟨fun x n hn ↦ subsingleton_homotopyGroup_of_weak_pathComponent (h x) n (by omega)⟩

end LocalHomotopy

end TopologyByExample
