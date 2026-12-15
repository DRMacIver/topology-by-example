/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder

/-!
# Solutions to `TBE-OP-7000`, `7669`, `7755`, `7990`, `7998`, `8099`, `8116`, `8330`, `8543`, `8724`

Every extremally disconnected linearly ordered topological space is discrete
(`TopologyByExample.discreteTopology_of_extremallyDisconnected_orderTopology`), and every discrete
space is locally arc-connected, paracompact, Baire, locally compact, hereditarily paracompact,
metacompact, anticompact, a P-space, scattered, and submetrizable. This refutes all ten frontier
statements in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpExtremallyDisconnectedOrder

private theorem locallyInjectivelyPathConnected_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : LocallyInjectivelyPathConnectedSpace X :=
  ⟨fun x _ _ hxU ↦ ⟨{x}, isOpen_discrete _, rfl, singleton_subset_iff.mpr hxU, inferInstance⟩⟩

private theorem paracompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : ParacompactSpace X := by
  refine ⟨fun α s _ hcov ↦ ?_⟩
  have hmem : ∀ x : X, ∃ a : α, x ∈ s a := fun x ↦ by
    have : x ∈ ⋃ a, s a := hcov ▸ mem_univ x
    exact mem_iUnion.mp this
  let f : X → α := fun x ↦ (hmem x).choose
  refine ⟨α, fun a ↦ {x | f x = a}, fun _ ↦ isOpen_discrete _, ?_, ?_, ?_⟩
  · rw [eq_univ_iff_forall]
    intro x
    exact mem_iUnion.mpr ⟨f x, rfl⟩
  · intro x
    refine ⟨{x}, isOpen_discrete {x} |>.mem_nhds rfl, (Set.finite_singleton (f x)).subset ?_⟩
    rintro a ⟨y, hy1, hy2⟩
    rw [mem_singleton_iff] at hy2
    subst hy2
    exact mem_singleton_iff.mpr hy1.symm
  · intro a
    refine ⟨a, fun x hx ↦ ?_⟩
    rw [← hx]
    exact (hmem x).choose_spec

private theorem hereditarilyParacompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : HereditarilyParacompactSpace X :=
  ⟨fun S ↦ @paracompact_of_discrete S _ inferInstance⟩

private theorem metacompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : MetacompactSpace X := by
  refine ⟨fun U _ hcov ↦ ⟨range (fun x : X ↦ ({x} : Set X)),
    fun _ _ ↦ isOpen_discrete _, ?_, ?_, ?_⟩⟩
  · ext x
    simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_singleton_iff, mem_univ, iff_true]
    exact ⟨x, rfl⟩
  · intro x
    refine (Set.finite_singleton (⟨{x}, x, rfl⟩ : range (fun y : X ↦ ({y} : Set X)))).subset ?_
    rintro ⟨_, ⟨y, rfl⟩⟩ hy
    have hxy : x = y := mem_singleton_iff.mp hy
    subst hxy
    rfl
  · rintro _ ⟨x, rfl⟩
    have hx : x ∈ ⋃₀ U := by rw [hcov]; trivial
    rcases mem_sUnion.mp hx with ⟨u, huU, hxu⟩
    exact ⟨u, huU, singleton_subset_iff.mpr hxu⟩

private theorem anticompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : AnticompactSpace X :=
  ⟨fun _ hs ↦ hs.finite_of_discrete⟩

private theorem pSpace_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : PSpace X :=
  ⟨fun s _ ↦ isOpen_discrete s⟩

private theorem scattered_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : ScatteredSpace X := by
  refine ⟨fun s hs ↦ Set.eq_empty_iff_forall_notMem.mpr fun x hxs ↦ ?_⟩
  have hacc : AccPt x (𝓟 s) := hs x hxs
  have h1 : ({x} : Set X) ∈ 𝓝[≠] x := nhdsWithin_le_nhds ((isOpen_discrete {x}).mem_nhds rfl)
  have h2 : ({x}ᶜ : Set X) ∈ 𝓝[≠] x := self_mem_nhdsWithin
  have hempty : (∅ : Set X) ∈ 𝓝[≠] x ⊓ 𝓟 s := by
    have h3 : ({x} ∩ {x}ᶜ : Set X) ∈ 𝓝[≠] x := inter_mem h1 h2
    rw [inter_compl_self] at h3
    exact mem_inf_of_left h3
  exact @Filter.empty_notMem _ (𝓝[≠] x ⊓ 𝓟 s) hacc hempty

private theorem submetrizable_of_discrete {X : Type*} [τ : TopologicalSpace X]
    [DiscreteTopology X] : SubmetrizableSpace X :=
  ⟨τ, le_rfl, inferInstance⟩

/-- Refutation of `TBE-OP-7000`: every extremally disconnected LOTS is discrete, hence locally
arc-connected. -/
theorem not_curated100Frontier7000 : ¬ Curated100Frontier7000 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnected_of_discrete) _)

/-- Refutation of `TBE-OP-7669`: every extremally disconnected LOTS is discrete, hence
paracompact. -/
theorem not_curated100Frontier7669 : ¬ Curated100Frontier7669 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot paracompact_of_discrete

/-- Refutation of `TBE-OP-7755`: every extremally disconnected LOTS is discrete, hence Baire. -/
theorem not_curated100Frontier7755 : ¬ Curated100Frontier7755 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7990`: every extremally disconnected LOTS is discrete, hence locally
compact. -/
theorem not_curated100Frontier7990 : ¬ Curated100Frontier7990 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7998`: every extremally disconnected LOTS is discrete, hence hereditarily
paracompact. -/
theorem not_curated100Frontier7998 : ¬ Curated100Frontier7998 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot hereditarilyParacompact_of_discrete

/-- Refutation of `TBE-OP-8099`: every extremally disconnected LOTS is discrete, hence
metacompact. -/
theorem not_curated100Frontier8099 : ¬ Curated100Frontier8099 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot metacompact_of_discrete

/-- Refutation of `TBE-OP-8116`: every extremally disconnected LOTS is discrete, hence
anticompact. -/
theorem not_curated100Frontier8116 : ¬ Curated100Frontier8116 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot anticompact_of_discrete

/-- Refutation of `TBE-OP-8330`: every extremally disconnected LOTS is discrete, hence a
P-space. -/
theorem not_curated100Frontier8330 : ¬ Curated100Frontier8330 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot pSpace_of_discrete

/-- Refutation of `TBE-OP-8543`: every extremally disconnected LOTS is discrete, hence
scattered. -/
theorem not_curated100Frontier8543 : ¬ Curated100Frontier8543 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot scattered_of_discrete

/-- Refutation of `TBE-OP-8724`: every extremally disconnected LOTS is discrete, hence
submetrizable. -/
theorem not_curated100Frontier8724 : ¬ Curated100Frontier8724 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot submetrizable_of_discrete

end TopologyByExample.OpenProblems.Solutions.TbeOpExtremallyDisconnectedOrder
