/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NFoldCells.CellOds
public import TopologyByExample.OpenProblems.Opit2Ch18To37

/-!
# Disjoint ods from an embedded m-cell in the n-fold hyperspace

The Vietoris subbasis converts the given embedding to a continuous family
of compact sets. The forward cell criterion applies in all positive sizes,
including the case of fewer cube dimensions than allowed components.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NFoldCellsExample

open NFoldCells

/-- The underlying set family of a continuous map into the n-fold hyperspace
varies continuously in both Vietoris tests. -/
theorem varies {P X : Type*} [TopologicalSpace P] [TopologicalSpace X] {n : ℕ}
    {e : P → Opit2Ch18To37.NFoldHyperspace X n} (he : Continuous e) :
    Varies fun p ↦ (e p).val.val := by
  have h : Continuous (fun p ↦ (e p).val) := continuous_subtypeVal.comp he
  constructor
  · intro U hu
    have ho : IsOpen {K : VietorisHyperspace X | K.val ⊆ U} :=
      isOpen_generateFrom_of_mem (Or.inl ⟨U, hu, rfl⟩)
    exact ho.preimage h
  · intro U hu
    have ho : IsOpen {K : VietorisHyperspace X | (K.val ∩ U).Nonempty} :=
      isOpen_generateFrom_of_mem (Or.inr ⟨U, hu, rfl⟩)
    exact ho.preimage h

/-- TBE-OP-2047, the implication from an m-cell to at most n disjoint ods. -/
theorem cell_criterion : Opit2Ch18To37.IllanesMCellInNFoldHyperspaceFromDisjointOds := by
  rintro X τ n m hn hm hX ⟨e, he⟩
  have : CompactSpace X := hX.1.2.1
  have : T2Space X := hX.1.2.2.2
  have hi : Injective (fun p ↦ (e p).val.val) :=
    fun _ _ h ↦ he.injective (Subtype.ext (Subtype.ext h))
  exact disjointOds_of_cell hn hm (varies he.continuous) hi
    (fun p ↦ (e p).val.property.1) (fun p ↦ (e p).val.property.2) (fun p ↦ (e p).property)

end TopologyByExample.OpenProblems.Solutions.NFoldCellsExample
