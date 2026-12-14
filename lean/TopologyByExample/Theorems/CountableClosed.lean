/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Spaces in which every countable subset is closed

Every countable subspace is discrete, so an infinite compact set would
contain a closed infinite discrete subspace. Also every convergent sequence
is eventually constant. In a first countable space this would make every
point isolated.

The Lindelöf obstructions use a separate hypothesis, the existence of a
closed uncountable discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosed

variable {X : Type*}

/-- The countability obstruction for an uncountable space. -/
theorem notCountable [Uncountable X] : ¬Countable X :=
  not_countable_iff.mpr inferInstance

variable [TopologicalSpace X]

/-- An uncountable closed discrete subspace rules out the Lindelöf property. -/
theorem notLindelof (S : Set X) (hs : IsClosed S) [DiscreteTopology S] [Uncountable S] :
    ¬LindelofSpace X :=
  fun _ ↦ notCountable (X := S) (hs.isLindelof.countable inferInstance)

/-- The same obstruction rules out hereditary Lindelöfness. -/
theorem notHereditarilyLindelof (S : Set X) (hs : IsClosed S) [DiscreteTopology S]
    [Uncountable S] : ¬HereditarilyLindelofSpace X :=
  fun _ ↦ notLindelof S hs inferInstance

variable (hc : ∀ s : Set X, s.Countable → IsClosed s)
include hc

/-- A compact set cannot contain a countably infinite closed discrete subset. -/
theorem anticompact : AnticompactSpace X := by
  constructor
  intro K hk
  by_contra hi
  obtain ⟨D, hsub, hd, hinf⟩ := Set.Infinite.exists_subset_countable_infinite hi
  apply hinf
  apply (hk.of_isClosed_subset (hc D hd) hsub).finite
  exact isDiscrete_iff_forall_mem_exists_isClosed.mpr fun s hs ↦
    ⟨s, hc s (hd.mono hs), inter_eq_self_of_subset_left hs⟩

/-- Remove the values of the sequence other than the limit to obtain a neighbourhood. -/
theorem sequentiallyDiscrete : SequentiallyDiscreteSpace X := by
  constructor
  intro u x hu
  have ho := (hc (range u \ {x}) ((countable_range u).mono sdiff_subset)).isOpen_compl
  have hx : x ∈ (range u \ {x})ᶜ := fun h ↦ h.2 rfl
  filter_upwards [hu.eventually (ho.eventually_mem hx)] with n hn
  exact by_contra fun h ↦ hn ⟨mem_range_self n, h⟩

/-- An injective sequence cannot converge. -/
theorem noSequence : ¬HasNontrivialConvergentSequence X := by
  rintro ⟨u, x, hi, hu⟩
  have he := (sequentiallyDiscrete hc).eventually_eq_of_tendsto u x hu
  obtain ⟨n, hn⟩ := he.exists
  obtain ⟨m, hm, hnm⟩ := (he.and (eventually_gt_atTop n)).exists
  exact hnm.ne (hi (hn.trans hm.symm))

variable [Uncountable X]

/-- A countable union of compact sets would be countable. -/
theorem notSigmaCompact : ¬SigmaCompactSpace X := by
  intro h
  obtain ⟨K, hk, he⟩ := SigmaCompactSpace_iff_exists_compact_covering.mp h
  apply not_countable_univ (α := X)
  rw [← he]
  exact countable_iUnion fun n ↦ ((anticompact hc).finite_of_isCompact _ (hk n)).countable

/-- The entire space cannot be compact. -/
theorem notCompact : ¬CompactSpace X :=
  fun _ ↦ notSigmaCompact hc inferInstance

/-- Corson compact spaces are compact. -/
theorem notCorson : ¬CorsonCompactSpace X :=
  fun h ↦ notCompact hc h.out.1

/-- Dyadic spaces are compact. -/
theorem notDyadic : ¬DyadicSpace X :=
  fun h ↦ notCompact hc h.out.1

/-- A countable dense set would be closed and hence equal to the space. -/
theorem notSeparable : ¬SeparableSpace X := by
  intro h
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  exact not_countable_univ (α := X) (he.closure_eq ▸ (hc D hd).closure_eq.symm ▸ hd)

/-- In particular there is no countable basis. -/
theorem notSecondCountable : ¬SecondCountableTopology X :=
  fun _ ↦ notSeparable hc inferInstance

/-- Hereditary separability would imply separability of the entire space. -/
theorem notHereditarilySeparable : ¬HereditarilySeparableSpace X :=
  fun h ↦ notSeparable hc ((Homeomorph.separableSpace_iff (Homeomorph.Set.univ X)).mp (h.out univ))

variable (hd : ∀ x : X, ¬IsOpen ({x} : Set X))
include hd

/-- In a first countable space every singleton would be open. -/
theorem notFirstCountable : ¬FirstCountableTopology X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply hd x
  apply isClosed_compl_iff.mp
  apply IsSeqClosed.isClosed
  intro u y hu hy
  obtain ⟨n, hn⟩ := ((sequentiallyDiscrete hc).eventually_eq_of_tendsto u y hy).exists
  exact hn ▸ hu n

/-- Every metrizable space is first countable. -/
theorem notMetrizable : ¬MetrizableSpace X :=
  fun _ ↦ notFirstCountable hc hd inferInstance

/-- Complete metrizability implies metrizability. -/
theorem notCompletelyMetrizable : ¬IsCompletelyMetrizableSpace X :=
  fun _ ↦ notMetrizable hc hd inferInstance

/-- A σ-locally finite basis would give first countability. -/
theorem notSigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase X :=
  fun _ ↦ notFirstCountable hc hd inferInstance

end TopologyByExample.CountableClosed
