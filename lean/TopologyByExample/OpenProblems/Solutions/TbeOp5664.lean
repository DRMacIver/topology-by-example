/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

/-!
# TBE-OP-5664: the homeomorphism orbits of Misra's space `E₀` are not all open

We prove `¬ FrontierMined.PartialMatchMisraE0HasOpenOrbits`. A homeomorphism cannot send a row
point to a cell: cells are isolated, while a row point is not, since an open set containing the
row point `row α` contains all but countably many cells of that row, and there are uncountably
many. So the orbit of a row point contains no cell; it therefore cannot be open, as an open set
containing a row point contains cells of its row. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5664

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.MisraE0

/-- TBE-OP-5664 fails: in Misra's space `E₀` the orbit of a row point is not open. -/
theorem disproved : ¬FrontierMined.PartialMatchMisraE0HasOpenOrbits := by
  rintro ⟨h⟩
  have hO := h (row ⊥)
  have hrow : row ⊥ ∈ {y : TopologyByExample.MisraE0 | ∃ g : _ ≃ₜ _, g (row ⊥) = y} :=
    ⟨Homeomorph.refl _, rfl⟩
  have hL : {β | cell false ⊥ β ∉
      {y : TopologyByExample.MisraE0 | ∃ g : _ ≃ₜ _, g (row ⊥) = y}}.Countable :=
    hO.1 ⊥ hrow false
  have hall : ∀ β : OmegaOne, cell false ⊥ β ∉
      {y : TopologyByExample.MisraE0 | ∃ g : _ ≃ₜ _, g (row ⊥) = y} := by
    rintro β ⟨g, hg⟩
    have hopen : IsOpen ({row ⊥} : Set TopologyByExample.MisraE0) := by
      have : ({row ⊥} : Set TopologyByExample.MisraE0) = g ⁻¹' {cell false ⊥ β} := by
        ext x
        simp only [Set.mem_singleton_iff, Set.mem_preimage]
        exact ⟨fun hx ↦ hx ▸ hg, fun hx ↦ g.injective (hx.trans hg.symm)⟩
      rw [this]
      exact (isOpen_singleton_cell false ⊥ β).preimage g.continuous
    have h2 : {γ | cell false ⊥ γ ∉ ({row ⊥} : Set TopologyByExample.MisraE0)}.Countable :=
      hopen.1 ⊥ rfl false
    refine Set.not_countable_univ (h2.mono fun γ _ ↦ ?_)
    simp
  refine Set.not_countable_univ (hL.mono fun β _ ↦ hall β)

end TopologyByExample.OpenProblems.Solutions.TbeOp5664
