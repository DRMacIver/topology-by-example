/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceStandard
public import TopologyByExample.Spaces.MooreTraceClosedSets
public import TopologyByExample.Spaces.MooreTraceLocal
public import Mathlib.Topology.Metrizable.Basic

/-!
# Integer extension of an uncountable discrete space

The singleton base already exhibits the trace construction as an almost
disjoint family of the first uncountable size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace Cardinals Topology TransversalFans.Thinning

/-- An uncountable discrete set of the smallest uncountable cardinality. -/
abbrev Atoms := WithDiscreteTopology First

theorem atoms_size : #Atoms = ℵ₁ :=
  (mk_congr (WithTopology.equiv First ⊥)).trans first_size

theorem atoms_large : Uncountable Atoms :=
  aleph0_lt_mk_iff.mp (aleph0_lt_aleph_one.trans_eq atoms_size.symm)

theorem atoms_nonempty : Nonempty Atoms := by
  have := atoms_large
  infer_instance

theorem atoms_weight : weight Atoms ≤ ℵ₁ := by
  refine (weight_le_iff aleph0_lt_aleph_one.le).mpr
    ⟨range (fun p : Atoms ↦ {p}), ?_, mk_range_le.trans atoms_size.le⟩
  exact isTopologicalBasis_of_isOpen_of_nhds (fun _ _ ↦ isOpen_discrete _)
    fun x U hx _ ↦ ⟨{x}, ⟨x, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩

theorem atoms_scattered : ScatteredSpace Atoms := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  obtain ⟨x, hx⟩ := hs
  exact ⟨x, hx, {x}, (isOpen_discrete _).mem_nhds rfl, inter_subset_left⟩

theorem atoms_moore : Develop.Moore Atoms :=
  ⟨⟨inferInstance, inferInstance⟩, Develop.metric⟩

/-- A trace extension with an uncountable discrete remainder. -/
def discreteExtension : Data Atoms := by
  have := atoms_nonempty
  exact standard atoms_weight

end TopologyByExample.MooreTraces
