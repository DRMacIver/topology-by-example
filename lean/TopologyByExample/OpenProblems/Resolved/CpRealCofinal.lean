/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.OmegaOne

/-!
# A closure point of uncountable cofinality below the successor of the continuum

Build an increasing chain of length ω₁, taking each new point above all
earlier points and above the image of every earlier initial segment.
Every countable subset below the supremum is bounded by a stage of the chain.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpReal

open ClosedOrdinalCPlus

/-- A function from the successor of the continuum into itself admits
a closure point of uncountable cofinality strictly below the top. -/
public theorem clubpoint (F : CPlus → CPlus) :
    ∃ a : CPlus, (∀ b < a, F b < a) ∧
      ∀ S : Set CPlus, S.Countable → S ⊆ Iio a → ∃ b < a, ∀ x ∈ S, x < b := by
  have step (i : OmegaOne) (u : ∀ j : OmegaOne, j < i → CPlus) :
      ∃ b : CPlus, ∀ j (h : j < i), u j h < b ∧ ∀ x ≤ u j h, F x < b := by
    have := (OmegaOne.countable_Iio i).to_subtype
    let v (j : Iio i) := u j j.property
    have hb (j : Iio i) : BddAbove (F '' Iic (v j)) :=
      CPlus.bddAbove_of_card_le_continuum (mk_image_le.trans (CPlus.card_Iic_le_continuum _))
    choose w hw using hb
    obtain ⟨d, hd⟩ := CPlus.bddAbove_of_countable
      ((countable_range v).union (countable_range w))
    obtain ⟨b, hdb⟩ := exists_gt d
    refine ⟨b, fun j h ↦ ⟨lt_of_le_of_lt (hd (Or.inl ⟨⟨j, h⟩, rfl⟩)) hdb, ?_⟩⟩
    exact fun x hx ↦ (hw ⟨j, h⟩ ⟨x, hx, rfl⟩).trans_lt
      ((hd (Or.inr (mem_range_self (⟨j, h⟩ : Iio i)))).trans_lt hdb)
  choose nextStage hn using step
  let γ : OmegaOne → CPlus := wellFounded_lt.fix nextStage
  have jump (i j : OmegaOne) (h : j < i) :
      γ j < γ i ∧ ∀ x ≤ γ j, F x < γ i := by
    have e : γ i = nextStage i (fun k _ ↦ γ k) := WellFounded.fix_eq _ _ i
    rw [e]
    exact hn i _ j h
  have hle : #OmegaOne ≤ 𝔠 := by
    change #(Ordinal.omega 1).ToType ≤ _
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  have bd := CPlus.bddAbove_of_card_le_continuum (mk_range_le (f := γ) |>.trans hle)
  let a := sSup (range γ)
  have below (i) : γ i < a := by
    obtain ⟨j, hj⟩ := exists_gt i
    exact (jump j i hj).1.trans_le (le_csSup bd (mem_range_self j))
  have cover (x : CPlus) (hx : x < a) : ∃ i, x < γ i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := exists_lt_of_lt_csSup (range_nonempty γ) hx
    exact ⟨i, hi⟩
  refine ⟨a, fun x hx ↦ ?_, fun S hS hs ↦ ?_⟩
  · obtain ⟨i, hi⟩ := cover x hx
    obtain ⟨j, hj⟩ := exists_gt i
    exact ((jump j i hj).2 x hi.le).trans (below j)
  · have := hS.to_subtype
    choose idx hi using fun x : S ↦ cover x (hs x.property)
    obtain ⟨j, hj⟩ := OmegaOne.bddAbove_of_countable (countable_range idx)
    obtain ⟨k, hk⟩ := exists_gt j
    exact ⟨γ k, below k, fun x hx ↦ (hi ⟨x, hx⟩).trans
      (jump k _ ((hj (mem_range_self _)).trans_lt hk)).1⟩

end TopologyByExample.OpenProblems.Resolved.CpReal
