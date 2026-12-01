/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order
public import Mathlib.Topology.Connected.Clopen

/-!
# Adjoining a dense open set preserves clopen sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample
variable {X : Type*} [t : TopologicalSpace X] {D U : Set X}

/-- A neighbourhood in the refined topology contains the trace on the dense set of
an original open neighbourhood. -/
theorem exists_open_trace_of_open_refinement
    (hU : @IsOpen X (t ⊓ generateFrom {D}) U) {x : X} (hx : x ∈ U) :
    ∃ V, IsOpen V ∧ x ∈ V ∧ V ∩ D ⊆ U := by
  have hn : U ∈ @nhds X (t ⊓ generateFrom {D}) x :=
    @IsOpen.mem_nhds X (t ⊓ generateFrom {D}) x U hU hx
  have hle : 𝓝 x ⊓ 𝓟 D ≤ @nhds X (t ⊓ generateFrom {D}) x := by
    rw [nhds_inf, nhds_generateFrom]
    by_cases hxD : x ∈ D <;> simp [hxD, Filter.mem_inf_principal]
  have hh := Filter.mem_inf_principal.mp (hle hn)
  obtain ⟨V, hVsub, hVo, hxV⟩ := mem_nhds_iff.mp hh
  exact ⟨V, hVo, hxV, fun z hz => hVsub hz.1 hz.2⟩

/-- Making a dense subset open creates no new clopen sets. -/
theorem isOpen_of_isClopen_dense_refinement (hD : Dense D)
    (hU : @IsClopen X (t ⊓ generateFrom {D}) U) : IsOpen U := by
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨V, hVo, hxV, hVU⟩ := exists_open_trace_of_open_refinement hU.2 hx
  refine ⟨V, ?_, hVo, hxV⟩
  intro y hy
  by_contra hyU
  obtain ⟨W, hWo, hyW, hWU⟩ :=
    exists_open_trace_of_open_refinement
      (@IsClosed.isOpen_compl X (t ⊓ generateFrom {D}) U hU.1) hyU
  obtain ⟨z, ⟨hzV, hzW⟩, hzD⟩ := hD.inter_open_nonempty (V ∩ W)
    (hVo.inter hWo) ⟨y, hy, hyW⟩
  exact hWU ⟨hzW, hzD⟩ (hVU ⟨hzV, hzD⟩)

/-- The clopen subsets are unchanged when a dense set is declared open. -/
theorem isClopen_dense_refinement_iff (hD : Dense D) :
    @IsClopen X (t ⊓ generateFrom {D}) U ↔ IsClopen U := by
  constructor
  · intro hU
    exact ⟨isOpen_compl_iff.mp (isOpen_of_isClopen_dense_refinement hD
      (@IsClopen.compl X (t ⊓ generateFrom {D}) U hU)),
      isOpen_of_isClopen_dense_refinement hD hU⟩
  · intro hU
    have ho : @IsOpen X (t ⊓ generateFrom {D}) U :=
      TopologicalSpace.le_def.mp inf_le_left U hU.isOpen
    have hc : @IsOpen X (t ⊓ generateFrom {D}) Uᶜ :=
      TopologicalSpace.le_def.mp inf_le_left Uᶜ hU.isClosed.isOpen_compl
    let : TopologicalSpace X := t ⊓ generateFrom {D}
    exact ⟨⟨hc⟩, ho⟩

/-- Declaring a dense subset open preserves connectedness. -/
theorem preconnectedSpace_dense_refinement [PreconnectedSpace X] (hD : Dense D) :
    @PreconnectedSpace X (t ⊓ generateFrom {D}) := by
  apply (@preconnectedSpace_iff_clopen X (t ⊓ generateFrom {D})).mpr
  intro U hU
  exact (preconnectedSpace_iff_clopen.mp inferInstance) U
    ((isClopen_dense_refinement_iff hD).mp hU)

end TopologyByExample
