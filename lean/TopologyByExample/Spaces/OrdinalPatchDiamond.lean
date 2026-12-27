/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchGuess
public import TopologyByExample.Spaces.OrdinalPatchDiagonal
public import TopologyByExample.Spaces.OrdinalPatchIndependent
public import TopologyByExample.Spaces.OrdinalPatchOrdinary

/-!
# An ordinal refinement under diamond

The row and patch recursions applied to diamond give a locally countable,
locally compact space of countable extent with a Gδ diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches

open Set Filter Topology Construction

namespace System

variable (P : System)

/-- An enumeration of predecessors with independent neighbourhoods. -/
def Labelled : Prop :=
  ∃ F : Rows, ∀ a i, ∃ V ∈ 𝓝[P.patch a] a, Independent F i V

/-- Every uncountable set contains a cofinal sequence below the endpoint
of a patch, with the entire sequence inside the patch. -/
def Ladders : Prop :=
  ∀ A : Set OmegaOne, ¬A.Countable →
    ∃ a, ∃ L : Ladder a, range L.seq ⊆ P.patch a ∩ A

theorem catches_of_ladders (h : P.Ladders) : P.Catches := by
  intro A ha
  obtain ⟨a, L, hl⟩ := h A ha
  exact ⟨a, (infinite_range_of_injective L.inc.injective).mono hl⟩

theorem diagonal (h : P.Labelled) : IsGδ (Set.diagonal P.Space) := by
  obtain ⟨F, hf⟩ := h
  exact diagonal_of_rows P hf

theorem refined_of_labelled (h : P.Labelled) : ¬P.Ordinary :=
  fun ho ↦ P.not_pseudocompact_of_diagonal (P.diagonal h) (P.pseudocompact_iff.mpr ho)

end System

theorem from_guesses (D : OmegaOne → Set OmegaOne) (F : Rows)
    (hg : Guesses F D) (hc : ∀ a, Compatible F a (D a) (F a)) :
    ∃ P : System, P.Labelled ∧ P.Ladders := by
  obtain ⟨K, hk⟩ := patches hc
  have hco (a) (x) (hx : x ∈ K a) : 𝓝[K a] x = 𝓝[K x] x := by
    rcases (mem_Iic.mp ((hk a).1.bounded hx)).eq_or_lt with rfl | hlt
    · rfl
    exact (hk a).1.coherent x hlt hx
  let P : System := ⟨K, fun a ↦ (hk a).1.mem, fun a ↦ (hk a).1.bounded,
    fun a ↦ (hk a).1.compact, hco⟩
  refine ⟨P, ⟨F, fun a ↦ (hk a).1.independent⟩, fun A ha ↦ ?_⟩
  obtain ⟨a, hp, hs⟩ := hg A ha
  obtain ⟨L, hl, hu⟩ := (hk a).2 hp
  exact ⟨a, L, subset_inter hu (hl.trans hs)⟩

theorem exists_of_diamond (hd : OrdinalCombinatorics.Diamond) :
    ∃ P : System, P.Labelled ∧ P.Ladders := by
  obtain ⟨d⟩ := hd
  obtain ⟨F, hf⟩ := rows (candidates d)
  exact from_guesses _ F (diamond_guesses d F) hf

/-- A system produced by the two recursions under diamond. -/
def chosen (hd : OrdinalCombinatorics.Diamond) : System :=
  (exists_of_diamond hd).choose

theorem chosen_labelled (hd : OrdinalCombinatorics.Diamond) : (chosen hd).Labelled :=
  (exists_of_diamond hd).choose_spec.1

theorem chosen_ladders (hd : OrdinalCombinatorics.Diamond) : (chosen hd).Ladders :=
  (exists_of_diamond hd).choose_spec.2

end TopologyByExample.OrdinalPatches
