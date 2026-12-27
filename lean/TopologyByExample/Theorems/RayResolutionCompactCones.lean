/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionGlobalArcs
public import TopologyByExample.Theorems.RayResolutionContraction
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Data.Finset.Order

/-!
# Compact subsets of arc connected ray spaces

In a nonempty arc connected ray space, a compact subset lies above
one label and hence in a contractible open subspace. In particular
every continuous map from a compact space is nullhomotopic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace ContinuousMap

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P]

/-- The rays at and above any one label form an open subspace. -/
theorem isOpen_above (p : P) : IsOpen {y : Space P | p ≤ y.label} := by
  let := Topology.upperSet P
  have : Topology.IsUpperSet P := ⟨rfl⟩
  exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    (IsUpperSet.Ici p)).preimage continuous_label

/-- The rays at and above any one label form a contractible subspace. -/
theorem contractible_above (p : P) : ContractibleSpace {y : Space P | p ≤ y.label} := by
  refine contractible_of_slide (x := ⟨p, 1, zero_lt_one⟩) le_rfl (fun _ h ↦ h) ?_
  intro t y hy
  change p ≤ (slide _ _ _).label
  unfold slide rise
  split_ifs
  · exact le_rfl
  · exact hy
  exact le_rfl

variable [Nonempty P] [ArcConnectedSpace (Space P)]

/-- A compact set in a nonempty arc connected ray space is supported
on labels above a common lower bound. -/
theorem exists_lower_of_compact {K : Set (Space P)} (hk : IsCompact K) :
    ∃ p, ∀ y ∈ K, p ≤ y.label := by
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover _ isOpen_above
    (fun y _ ↦ mem_iUnion.mpr ⟨y.label, le_rfl⟩)
  have h : Directed (· ≥ ·) (id : P → P) := arcConnectedSpace_iff.mp inferInstance
  obtain ⟨p, hp⟩ := h.finset_le F
  refine ⟨p, fun y hy ↦ ?_⟩
  obtain ⟨q, hq, hs⟩ := mem_iUnion₂.mp (hf hy)
  exact le_trans (hp q hq) hs

/-- Every compact set in a nonempty arc connected ray space is contained
in a contractible open subset. -/
theorem contractible_neighbourhood_of_compact {K : Set (Space P)} (hk : IsCompact K) :
    ∃ U : Set (Space P), K ⊆ U ∧ IsOpen U ∧ ContractibleSpace U := by
  obtain ⟨p, hp⟩ := exists_lower_of_compact hk
  exact ⟨_, fun _ hy ↦ hp _ hy, isOpen_above p, contractible_above p⟩

/-- All maps from compact spaces into a nonempty arc connected ray space
are nullhomotopic. -/
theorem nullhomotopic_of_compact {K : Type*} [TopologicalSpace K] [CompactSpace K]
    (f : C(K, Space P)) : f.Nullhomotopic := by
  obtain ⟨U, hu, -, hc⟩ := contractible_neighbourhood_of_compact (isCompact_range f.continuous)
  let g : C(K, U) := ⟨_, f.continuous.codRestrict (fun k ↦ hu (mem_range_self k))⟩
  exact ((id_nullhomotopic U).comp_left g).comp_right (ContinuousMap.subtypeVal U)

/-- Nonempty arc connected ray spaces are weakly contractible. -/
theorem weakContractible_of_arc : LocalHomotopy.WeakContractible (Space P) :=
  ⟨⟨⟨Classical.arbitrary P, 1, zero_lt_one⟩⟩, fun _ ↦ nullhomotopic_of_compact⟩

end TopologyByExample.RayResolution
