/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.UpperChain.Transfer
public import TopologyByExample.Theorems.DowkerTransfers

/-!
# Compact generation, pseudoradiality and quasi-sobriety of the closed extension

A radially closed set containing the new point is the whole space, as is
any closed set containing it. All other cases reduce to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.ClosedExtension

variable {X : Type*} [TopologicalSpace X]

/-- A compact test detects both the trace on the old space and the generic point. -/
theorem generated (h : CompactlyGeneratedSpace X) :
    CompactlyGeneratedSpace (ClosedExtension X) := by
  apply compactlyGeneratedSpace_of_isOpen
  intro U hu
  refine isOpen_iff.mpr ⟨CompactlyGeneratedSpace.isOpen' ?_, ?_⟩
  · intro K _ _ _ g hg
    exact hu _ _ (continuous_some.comp hg)
  · rintro ⟨z, hz⟩
    exact generalization_of_compact_tests hu (point_specializes z) hz

/-- Pseudoradiality is preserved and reflected by the closed extension. -/
theorem pseudo_iff : RadialMore.Pseudo (ClosedExtension X) ↔ RadialMore.Pseudo X := by
  refine ⟨fun _ ↦ RadialMore.Pseudo.of_closedEmbedding isClosedEmbedding_some, fun h ↦ ?_⟩
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp (isOpen_iff.mpr ⟨?_, ?_⟩)⟩
  · rw [preimage_compl]
    exact (h.out _ (ha.preimage continuous_some)).isOpen_compl
  · rintro ⟨z, hz⟩ hp
    exact hz (ha.mem (I := ℕ) (fun _ ↦ hp)
      (tendsto_const_nhds.mono_right (point_specializes z).nhds_le_nhds))

/-- Quasi-sobriety is preserved and reflected by the closed extension. -/
theorem quasiSober_iff : QuasiSober (ClosedExtension X) ↔ QuasiSober X := by
  refine ⟨fun _ ↦ isClosedEmbedding_some.quasiSober, fun _ ↦ ?_⟩
  constructor
  intro C hi hc
  by_cases hp : point ∈ C
  · refine ⟨point, (isGenericPoint_iff_forall_closed hc hp).mpr ?_⟩
    exact fun _ hz hzp z _ ↦ (point_specializes z).mem_closed hz hzp
  have sub : C ⊆ range some := by
    rw [range_some]
    exact subset_compl_comm.mp (singleton_subset_iff.mpr hp)
  have hir : IsIrreducible (some ⁻¹' C) := by
    refine ⟨?_, ?_⟩
    · obtain ⟨z, hz⟩ := hi.nonempty
      obtain ⟨x, rfl⟩ := sub hz
      exact ⟨x, hz⟩
    intro U V hu hv
    obtain ⟨u, hou, rfl⟩ := isEmbedding_some.isInducing.isOpen_iff.mp hu
    obtain ⟨v, hov, rfl⟩ := isEmbedding_some.isInducing.isOpen_iff.mp hv
    rintro ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
    obtain ⟨z, hz, hzu, hzv⟩ := hi.2 _ _ hou hov ⟨some x, hx, hxu⟩ ⟨some y, hy, hyv⟩
    obtain ⟨a, rfl⟩ := sub hz
    exact ⟨a, hz, hzu, hzv⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hir (hc.preimage continuous_some)
  refine ⟨some x, (isGenericPoint_iff_forall_closed hc hx.mem).mpr ?_⟩
  intro Z hz hzx y hy
  obtain ⟨a, rfl⟩ := sub hy
  exact (hx.mem_closed_set_iff (hz.preimage continuous_some)).mp hzx hy

end TopologyByExample.ClosedExtension
