/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Ordinal.Basic

/-!
# Distinct labels with one additional reservation at each stage

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.SequenceApex

open Cardinal

variable {A J L : Type}

/-- Each option uses the label of its first coordinate and also reserves a
second label. The two labels of a single option may coincide. -/
def Large (p : A → L) (R : Set (A × L)) : Prop :=
  ∀ B : Set L, #B < 𝔠 → ∃ z ∈ R, p z.1 ∉ B ∧ z.2 ∉ B

/-- Realise at most continuum many requirements by choices such that no
later pair of labels meets an earlier one. No assumption on the
cofinality of the continuum is needed. -/
theorem distinct {p : A → L} {R : J → Set (A × L)}
    (hc : #J ≤ 𝔠) (h : ∀ i, Large p (R i)) :
    ∃ g : J → A × L, (∀ i, g i ∈ R i) ∧ Injective (fun i ↦ p (g i).1) ∧
      ∀ i j, p (g i).1 = (g j).2 → i = j := by
  classical
  obtain ⟨r, hr, ho⟩ := exists_ord_eq J
  let used (z : A × L) := ({p z.1, z.2} : Set L)
  have step (i : J) (g : ∀ j, r j i → A × L) :
      ∃ z ∈ R i, ∀ j (hj : r j i), Disjoint (used z) (used (g j hj)) := by
    let f (j : {j // r j i}) := g j.val j.property
    let B := range (fun j ↦ p (f j).1) ∪ range fun j ↦ (f j).2
    have hj := (card_typein_lt (r := r) i ho).trans_le hc
    have hb : #B < 𝔠 := (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      (mk_range_le.trans_lt hj) (mk_range_le.trans_lt hj))
    obtain ⟨z, hz, hp, hs⟩ := h i B hb
    refine ⟨z, hz, fun j hj ↦ ?_⟩
    have sub : used (g j hj) ⊆ B := by
      rintro y (hy | hy)
      · exact Or.inl ⟨⟨j, hj⟩, hy.symm⟩
      exact Or.inr ⟨⟨j, hj⟩, (show y = _ from hy).symm⟩
    refine disjoint_left.mpr fun y hy hn ↦ ?_
    rcases hy with hy | hy
    · exact hp (hy ▸ sub hn)
    exact hs ((show y = _ from hy) ▸ sub hn)
  choose c hc hdis using step
  let g : J → A × L := hr.wf.fix c
  have hg (i : J) : g i = c i fun j _ ↦ g j := hr.wf.fix_eq c i
  have sep {i j : J} (hij : r j i) : Disjoint (used (g i)) (used (g j)) :=
    hg i ▸ hdis i (fun j _ ↦ g j) j hij
  have unique {i j : J} (he : p (g i).1 ∈ used (g j)) : i = j := by
    have hi : p (g i).1 ∈ used (g i) := Or.inl rfl
    rcases trichotomous_of r i j with h | h | h
    · exact (disjoint_left.mp (sep h) he hi).elim
    · exact h
    exact (disjoint_left.mp (sep h) hi he).elim
  exact ⟨g, fun i ↦ hg i ▸ hc i _, fun _ _ he ↦ unique (Or.inl he),
    fun _ _ he ↦ unique (Or.inr he)⟩

end TopologyByExample.SequenceApex
