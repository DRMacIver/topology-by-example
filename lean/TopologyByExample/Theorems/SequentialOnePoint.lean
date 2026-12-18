/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.OnePoint
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Sequences

/-!
# One-point compactification of a Lindelöf sequential space

A closed noncompact set in a Lindelöf space contains a sequence eventually
outside every compact set. This sequence converges to infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- One-point compactification preserves sequentiality for Lindelöf spaces. -/
theorem sequential_onePoint_of_lindelof [LindelofSpace X] [SequentialSpace X] :
    SequentialSpace (OnePoint X) := by
  classical
  constructor
  intro A ha
  let S := (OnePoint.some : X → OnePoint X) ⁻¹' A
  have hs : IsClosed S := (ha.preimage continuous_coe.seqContinuous).isClosed
  by_cases hi : ∞ ∈ A
  · exact (isClosed_iff_of_mem hi).mpr hs
  refine (isClosed_iff_of_notMem hi).mpr ⟨hs, isCompact_iff_finite_subcover.mpr ?_⟩
  intro ι U ho hc
  obtain ⟨I, hI, hcov⟩ := hs.isLindelof.elim_countable_subcover U ho hc
  have := hI.to_subtype
  obtain ⟨F, hF⟩ := exists_seq_tendsto (atTop : Filter (Finset I))
  by_contra hn
  have miss (n : ℕ) : ∃ x ∈ S, ∀ i ∈ F n, x ∉ U i.val := by
    by_contra! h
    refine hn ⟨(F n).image Subtype.val, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, hu⟩ := h x hx
    exact mem_iUnion₂.mpr ⟨i.val, Finset.mem_image_of_mem _ hi, hu⟩
  choose x hx he using miss
  apply hi
  refine ha (x := fun n ↦ ↑(x n)) hx (tendsto_nhds.mpr fun V hv hv' ↦ ?_)
  have hk := ((isOpen_iff_of_mem hv').mp hv).2.inter_right hs
  obtain ⟨G, hg⟩ := hk.elim_finite_subcover (fun i : I ↦ U i.val) (fun i ↦ ho i.val) (by
    intro y hy
    obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (hcov hy.2)
    exact mem_iUnion.mpr ⟨⟨i, hi⟩, hu⟩)
  filter_upwards [hF.eventually (eventually_ge_atTop G)] with n hn
  by_contra h
  obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (hg ⟨h, hx n⟩)
  exact he n i (hn hi) hu

end TopologyByExample
