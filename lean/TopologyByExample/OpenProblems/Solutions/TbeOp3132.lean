/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Theorems.MillerConeBlowUpBlocks

/-!
# A countable Sokolov space without a point-countable π-base

A countable dense subspace of the real-indexed Cantor cube suffices. Each nonempty
open subset projects onto both values at all but finitely many coordinates. Therefore a
countable family cannot refine the coordinate cylinders. On a countable space every
point-countable family of nonempty sets is countable.

Sakai gave the negative answer in *A monotonically retractable realcompact space which is
not Lindelöf* (2018), Remark 2.4, using a countable nonmetrizable group. The proof below
works directly with the product topology.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3132

open Set Topology QagtPartQ2

private theorem countable_sokolov (X : Type) [TopologicalSpace X] [T35Space X]
    [Countable X] : IsSokolovSpace X := by
  refine ⟨inferInstance, fun F _ ↦ ⟨id, continuous_id, ?_, fun _ _ hp ↦ hp⟩⟩
  refine ⟨range (fun a : range (id : X → X) ↦ ({a} : Set _)), countable_range _, ?_⟩
  intro U _ x hx
  exact ⟨{x}, ⟨x, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩

private theorem finite_coordinates {D : Set CantorContinuumCube} (hd : Dense D)
    {P : Set D} (hP : IsOpen P) (hne : P.Nonempty) :
    ∃ s : Finset ℝ, ∀ i ∉ s, ∀ b : Bool, ∃ x ∈ P, x.val i = b := by
  classical
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.mp hP
  obtain ⟨x, hx⟩ := hne
  obtain ⟨s, V, hV, hs⟩ := isOpen_pi_iff.mp hU x.val hx
  refine ⟨s, fun i hi b ↦ ?_⟩
  let W := U ∩ (fun z : CantorContinuumCube ↦ z i) ⁻¹' {b}
  have hopen : IsOpen W := hU.inter ((isOpen_discrete _).preimage (continuous_apply i))
  have hW : W.Nonempty := by
    refine ⟨Function.update x.val i b, hs ?_, ?_⟩
    · intro j hj
      have hne : j ≠ i := fun h ↦ hi (h ▸ hj)
      simpa [Function.update_of_ne hne] using (hV j hj).2
    · simp
  obtain ⟨z, hz, hzD⟩ := dense_iff_inter_open.mp hd W hopen hW
  exact ⟨⟨z, hzD⟩, hz.1, hz.2⟩

/-- A countable dense subspace of a real-indexed Cantor cube answers Tkachuk's
question about point-countable π-bases negatively. -/
theorem disproved : ¬ TkachukSokolovHasPointCountablePiBase := by
  classical
  intro h
  let D := range CantorContinuumCube.ratStep
  have hd : Dense D := CantorContinuumCube.denseRange_ratStep
  have : Countable D := (countable_range _).to_subtype
  obtain ⟨P, hopen, href, hpc⟩ := h D (countable_sokolov D)
  have hall : P.Countable := by
    apply (countable_iUnion fun x : D ↦ hpc x).mono
    intro U hU
    obtain ⟨x, hx⟩ := (hopen U hU).2
    exact mem_iUnion.mpr ⟨x, hU, hx⟩
  let : Countable P := hall.to_subtype
  choose s hs using fun U : P ↦ finite_coordinates hd (hopen _ U.property).1 (hopen _ U.property).2
  have hc : (⋃ U : P, (s U : Set ℝ)).Countable := countable_iUnion fun U ↦ (s U).countable_toSet
  obtain ⟨i, hi⟩ := Set.nonempty_compl.mpr (fun heq ↦ not_countable_univ (α := ℝ) (heq ▸ hc))
  let V := (fun z : D ↦ z.val i) ⁻¹' {true}
  have hV : IsOpen V :=
    (isOpen_discrete _).preimage ((continuous_apply i).comp continuous_subtypeVal)
  have hne : V.Nonempty := by
    have ho : IsOpen ((fun z : CantorContinuumCube ↦ z i) ⁻¹' {true}) :=
      (isOpen_discrete _).preimage (continuous_apply i)
    obtain ⟨z, hz, hzD⟩ := dense_iff_inter_open.mp hd _ ho ⟨fun _ ↦ true, rfl⟩
    exact ⟨⟨z, hzD⟩, hz⟩
  obtain ⟨U, hU, hUV⟩ := href V hV hne
  let q : P := ⟨U, hU⟩
  obtain ⟨z, hz, hz0⟩ := hs q i (fun hmem ↦ hi (mem_iUnion.mpr ⟨q, hmem⟩)) false
  have hz1 : z.val i = true := hUV hz
  simp_all

end TopologyByExample.OpenProblems.Solutions.TbeOp3132
