/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CoreCompactNetwork
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Compact subspaces of spaces with a σ-locally finite network

Hereditary separability of the compact subspaces gives a local countability
test for open families and a closure test for countable tightness. Separable
neighbourhoods also turn a weak Lindelöf cover into a countable dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A compact subspace meets only countably many network elements after empty traces
are discarded, so every subspace of it is separable. -/
theorem SigmaLocallyFiniteNetwork.hereditarilySeparable_of_isCompact
    [SigmaLocallyFiniteNetwork X] {K : Set X} (hk : IsCompact K) :
    HereditarilySeparableSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : SigmaLocallyFiniteNetwork K := SigmaLocallyFiniteNetwork.of_isInducing
    (f := ((↑) : K → X)) IsInducing.subtypeVal
  have : CountableNetwork K := SigmaLocallyFiniteNetwork.countable_of_lindelof
  exact CountableNetwork.hereditarilySeparable

/-- Countable neighbourhoods are separable. -/
theorem LocallyCountableSpace.exists_separable_nhds [LocallyCountableSpace X] (x : X) :
    ∃ V ∈ 𝓝 x, SeparableSpace V := by
  obtain ⟨V, hx, hc⟩ := LocallyCountableSpace.out x
  have : Countable V := hc
  exact ⟨V, hx, inferInstance⟩

/-- Under weak local compactness, a σ-locally finite network gives separable neighbourhoods. -/
theorem exists_separable_nhds_of_weaklyLocallyCompact_network [WeaklyLocallyCompactSpace X]
    [SigmaLocallyFiniteNetwork X] (x : X) : ∃ V ∈ 𝓝 x, SeparableSpace V := by
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  have := SigmaLocallyFiniteNetwork.hereditarilySeparable_of_isCompact hk
  exact ⟨K, hx, CompactHausdorff.hereditarilySeparable_separable⟩

/-- Point-countable open refinements are locally countable in the presence of separable
neighbourhoods. -/
theorem MetaLindelofSpace.paraLindelof_of_separable_nhds [h : MetaLindelofSpace X]
    (hl : ∀ x : X, ∃ V ∈ 𝓝 x, SeparableSpace V) : ParaLindelofSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨K, hx, hs⟩ := hl x
  obtain ⟨D, hd, hD⟩ := exists_countable_dense K
  refine ⟨K, hx, (hd.biUnion fun y _ ↦ hp y.val).mono ?_⟩
  rintro v ⟨hv', y, hy, hyK⟩
  obtain ⟨z, hz, hzD⟩ := hD.inter_open_nonempty _
    (((hv 0).isOpen v hv').preimage continuous_subtypeVal) ⟨⟨y, hyK⟩, hy⟩
  exact mem_iUnion₂.mpr ⟨z, hzD, hv', hz⟩

/-- Local countability turns meta-Lindelöfness into para-Lindelöfness. -/
theorem paraLindelof_of_locallyCountable [LocallyCountableSpace X] [MetaLindelofSpace X] :
    ParaLindelofSpace X :=
  MetaLindelofSpace.paraLindelof_of_separable_nhds LocallyCountableSpace.exists_separable_nhds

/-- Compact neighbourhoods with a σ-locally finite network suffice for this transfer. -/
theorem paraLindelof_of_weaklyLocallyCompact_network [WeaklyLocallyCompactSpace X]
    [SigmaLocallyFiniteNetwork X] [MetaLindelofSpace X] : ParaLindelofSpace X :=
  MetaLindelofSpace.paraLindelof_of_separable_nhds
    exists_separable_nhds_of_weaklyLocallyCompact_network

/-- Neighbourhoods way below the whole space suffice for the same transfer. -/
theorem paraLindelof_of_coreCompact_network [CoreCompactSpace X]
    [SigmaLocallyFiniteNetwork X] [MetaLindelofSpace X] : ParaLindelofSpace X :=
  MetaLindelofSpace.paraLindelof_of_separable_nhds exists_separable_nhds_of_coreCompact_network

/-- Countably many separable neighbourhoods with dense union witness separability. -/
theorem WeaklyLindelofSpace.separable_of_separable_nhds [WeaklyLindelofSpace X]
    (hl : ∀ x : X, ∃ V ∈ 𝓝 x, SeparableSpace V) : SeparableSpace X := by
  choose V hv hs using hl
  obtain ⟨s, hc, hd⟩ := WeaklyLindelofSpace.elim (fun x ↦ interior (V x))
    (fun _ ↦ isOpen_interior) fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hv x)⟩
  have : Countable s := hc
  apply hd.isSeparable_iff.mp
  rw [← iUnion_subtype (· ∈ s) (fun x ↦ interior (V x.val))]
  exact IsSeparable.iUnion fun x ↦ (IsSeparable.of_subtype (V x.val)).mono interior_subset

/-- A weakly Lindelöf locally countable space is separable. -/
theorem separable_of_weaklyLindelof_locallyCountable [WeaklyLindelofSpace X]
    [LocallyCountableSpace X] : SeparableSpace X :=
  WeaklyLindelofSpace.separable_of_separable_nhds LocallyCountableSpace.exists_separable_nhds

/-- A weakly Lindelöf weakly locally compact space with a σ-locally finite network is separable. -/
theorem separable_of_weaklyLindelof_weaklyLocallyCompact_network [WeaklyLindelofSpace X]
    [WeaklyLocallyCompactSpace X] [SigmaLocallyFiniteNetwork X] : SeparableSpace X :=
  WeaklyLindelofSpace.separable_of_separable_nhds
    exists_separable_nhds_of_weaklyLocallyCompact_network

/-- A weakly Lindelöf core-compact space with a σ-locally finite network is separable. -/
theorem separable_of_weaklyLindelof_coreCompact_network [WeaklyLindelofSpace X]
    [CoreCompactSpace X] [SigmaLocallyFiniteNetwork X] : SeparableSpace X :=
  WeaklyLindelofSpace.separable_of_separable_nhds exists_separable_nhds_of_coreCompact_network

/-- In a compactly coherent space it suffices to check countable tightness on
compact subspaces. -/
theorem countablyTight_of_compact_tests [CompactlyCoherentSpace X]
    (ht : ∀ K : Set X, IsCompact K → CountablyTightSpace K) : CountablyTightSpace X := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  let B := {y | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  have hAB : A ⊆ B := fun y hy ↦
    ⟨{y}, singleton_subset_iff.mpr hy, countable_singleton _, subset_closure rfl⟩
  suffices IsClosed B from closure_minimal hAB this hx
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  obtain ⟨D, hD, hd, hyd⟩ := (ht K hk).out _ _ hy
  choose C hCA hC hcl using fun d : D ↦ show (d.val : X) ∈ B from hD d.property
  have : Countable D := hd
  refine ⟨⋃ d, C d, iUnion_subset hCA, countable_iUnion hC, ?_⟩
  rw [closure_subtype] at hyd
  refine closure_minimal ?_ isClosed_closure hyd
  rintro _ ⟨d, hd', rfl⟩
  exact closure_mono (subset_iUnion C ⟨d, hd'⟩) (hcl ⟨d, hd'⟩)

/-- A compactly coherent space with a σ-locally finite network has countable tightness. -/
theorem countablyTight_of_compactlyCoherent_network [CompactlyCoherentSpace X]
    [SigmaLocallyFiniteNetwork X] : CountablyTightSpace X :=
  countablyTight_of_compact_tests fun _ hk ↦ by
    have := SigmaLocallyFiniteNetwork.hereditarilySeparable_of_isCompact hk
    exact CompactHausdorff.hereditarilySeparable_countablyTight

end TopologyByExample
