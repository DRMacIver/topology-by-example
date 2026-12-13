/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.TbeOp5605

/-!
# TBE-OP-5603: the Erdős norm-graph extension is not countable dense homogeneous

`ErdosNormExtension` is second countable (hence separable), and neither `point` nor `ofErdos 0` is
isolated (if either singleton were open it would be clopen, contradicting
`ErdosNormExtension.zero_mem_of_isClopen`). Taking any countable dense set `D₀`, both
`D₁ = insert point D₀` and `D₂ = D₀ \ {point, ofErdos 0}` are countable dense subsets. By
`TbeOp5605.image_point_mem_pair`, every autohomeomorphism maps `point` into `{point, ofErdos 0}`,
so no autohomeomorphism can carry `D₁` onto `D₂`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5603

open TopologyByExample TopologyByExample.OpenProblems Set TopologicalSpace
open ErdosNormExtension

private theorem not_isOpen_singleton_point :
    ¬IsOpen ({point} : Set ErdosNormExtension) := fun hopen ↦
  (ofErdos_ne_point 0) (zero_mem_of_isClopen ⟨isClosed_singleton, hopen⟩ rfl)

private theorem not_isOpen_singleton_zero :
    ¬IsOpen ({ofErdos 0} : Set ErdosNormExtension) := fun hopen ↦ by
  have hcl : IsClopen ({ofErdos 0}ᶜ : Set ErdosNormExtension) :=
    ⟨hopen.isClosed_compl, isClosed_singleton.isOpen_compl⟩
  exact zero_mem_of_isClopen hcl (ofErdos_ne_point 0).symm rfl

/-- TBE-OP-5603: `ErdosNormExtension` is not countable dense homogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchErdosNormExtensionHasCountableDenseHomogeneous := by
  intro hcdh
  obtain ⟨D₀, hD₀c, hD₀d⟩ := SeparableSpace.exists_countable_dense (α := ErdosNormExtension)
  let D₁ : Set ErdosNormExtension := insert point D₀
  let D₂ : Set ErdosNormExtension := D₀ \ {point, ofErdos 0}
  have hD₁c : D₁.Countable := hD₀c.insert point
  have hD₁d : Dense D₁ := hD₀d.mono (subset_insert point D₀)
  have hD₂c : D₂.Countable := hD₀c.mono sdiff_subset
  have hD₂d : Dense D₂ := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    have hU'o : IsOpen (U \ {point, ofErdos 0}) :=
      hUo.sdiff (isClosed_singleton.union isClosed_singleton)
    have hU'ne : (U \ {point, ofErdos 0}).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      have hUsub : U ⊆ {point, ofErdos 0} := sdiff_eq_empty.1 hemp
      obtain ⟨u, huU⟩ := hUne
      rcases hUsub huU with rfl | rfl
      · apply not_isOpen_singleton_point
        have heq : ({point} : Set ErdosNormExtension) = U \ {ofErdos 0} := by
          ext z
          simp only [mem_singleton_iff, mem_sdiff]
          refine ⟨fun hz ↦ ⟨hz ▸ huU, hz ▸ (ofErdos_ne_point 0).symm⟩, fun ⟨hzU, hzne⟩ ↦ ?_⟩
          exact (hUsub hzU).resolve_right hzne
        rw [heq]
        exact hUo.sdiff isClosed_singleton
      · apply not_isOpen_singleton_zero
        have heq : ({ofErdos 0} : Set ErdosNormExtension) = U \ {point} := by
          ext z
          simp only [mem_singleton_iff, mem_sdiff]
          refine ⟨fun hz ↦ ⟨hz ▸ huU, hz ▸ ofErdos_ne_point 0⟩, fun ⟨hzU, hzne⟩ ↦ ?_⟩
          exact (hUsub hzU).resolve_left hzne
        rw [heq]
        exact hUo.sdiff isClosed_singleton
    obtain ⟨y, hyU', hyD₀⟩ := hD₀d.inter_open_nonempty _ hU'o hU'ne
    exact ⟨y, hyU'.1, hyD₀, hyU'.2⟩
  obtain ⟨h, hh⟩ := hcdh.out D₁ D₂ hD₁c hD₁d hD₂c hD₂d
  have hmem : h point ∈ D₂ := hh ▸ ⟨point, mem_insert point D₀, rfl⟩
  rcases TbeOp5605.image_point_mem_pair h with hp | h0
  · exact hmem.2 (Or.inl hp)
  · exact hmem.2 (Or.inr h0)

end TopologyByExample.OpenProblems.Solutions.TbeOp5603
