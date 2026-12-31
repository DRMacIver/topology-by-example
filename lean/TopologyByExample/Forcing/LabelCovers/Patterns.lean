/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Cube
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof

/-!
# Finite patterns from a right-separated sequence

Above any countable bound some later point has an active coordinate
above the bound. Otherwise the tail of the sequence can use only
countably many distinct separating patterns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Set

variable {X H : ZFSet.{0}}

/-- A sequence separated from the remaining tail on finitely many coordinates. -/
def Separated (p : OmegaOne → cube X H) (F : OmegaOne → Finset OmegaOne) : Prop :=
  ∀ i j, i < j → ¬ ∀ d ∈ F i, (p i).val d = (p j).val d

theorem separated (hn : ¬HereditarilyLindelofSpace (cube X H)) :
    ∃ p : OmegaOne → cube X H, ∃ F, Separated p F := by
  obtain ⟨p, U, ho, hp, he⟩ :=
    OpenProblems.Solutions.MooreLSpace.exists_rightSeparated_of_not_hereditarilyLindelofSpace' hn
  have h (i) : ∃ s : Finset OmegaOne, ∀ j, i < j →
      ¬ ∀ d ∈ s, (p i).val d = (p j).val d := by
    obtain ⟨V, hv, hV⟩ := isOpen_induced_iff.mp (ho i)
    have hi := hp i
    rw [← hV] at hi
    obtain ⟨s, A, ha, hs⟩ := isOpen_pi_iff.mp hv _ hi
    refine ⟨s, fun j hj h ↦ he i j hj ?_⟩
    rw [← hV]
    exact hs (fun d hd ↦ (h d hd) ▸ (ha d hd).2)
  choose F hf using h
  exact ⟨p, F, hf⟩

variable {p : OmegaOne → cube X H} {F : OmegaOne → Finset OmegaOne}

theorem Separated.above (hs : Separated p F) (a : OmegaOne) :
    ∃ i > a, ∃ d > a, (p i).val d = true := by
  by_contra! hn
  let f (i : OmegaOne) := (fun d ↦ (d, (p i).val d)) '' ((F i : Set OmegaOne) ∩ Iic a)
  have hc : (f '' Ioi a).Countable := by
    refine (countable_ofPred_finite_subset
      ((OmegaOne.countable_Iic a).prod (countable_univ (α := Bool)))).mono ?_
    rintro _ ⟨i, -, rfl⟩
    exact ⟨((F i).finite_toSet.inter_of_left _).image _,
      image_subset_iff.mpr fun _ hd ↦ ⟨hd.2, mem_univ _⟩⟩
  have eq {i j} (hi : a < i) (hj : a < j) (e : f i = f j) : j ≤ i := by
    apply le_of_not_gt
    intro hij
    refine hs i j hij fun d hd ↦ ?_
    rcases le_or_gt d a with h | h
    · have hm : (d, (p i).val d) ∈ f j := e ▸ mem_image_of_mem _ (show
        d ∈ (F i : Set OmegaOne) ∩ Iic a from ⟨hd, h⟩)
      obtain ⟨v, -, he⟩ := hm
      obtain ⟨rfl, h⟩ := Prod.mk.inj he
      exact h.symm
    · exact (Bool.eq_false_iff.mpr (hn i hi d h)).trans
        (Bool.eq_false_iff.mpr (hn j hj d h)).symm
  have hco : (Ioi a).Countable :=
    countable_of_injective_of_countable_image
      (fun _ hi _ hj e ↦ le_antisymm (eq hj hi e.symm) (eq hi hj e)) hc
  exact not_countable_univ (α := OmegaOne) (by
    simpa using (OmegaOne.countable_Iic a).union hco)


theorem Separated.thin (hs : Separated p F) :
    ∃ i d : OmegaOne → OmegaOne, StrictMono i ∧ StrictMono d ∧
      ∀ j, (p (i j)).val (d j) = true := by
  let Q := OmegaOne × OmegaOne
  have aux (j : OmegaOne) (g : ∀ k, k < j → Q) :
      ∃ q : Q, (p q.1).val q.2 = true ∧ ∀ k (hk : k < j),
        (g k hk).1 < q.1 ∧ (g k hk).2 < q.2 := by
    have := (OmegaOne.countable_Iio j).to_subtype
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable
      (countable_range (fun k : Iio j ↦ max (g _ k.property).1 (g _ k.property).2))
    obtain ⟨i, hi, d, hd, he⟩ := hs.above a
    refine ⟨(i, d), he, fun k hk ↦ ?_⟩
    have hg := ha (mem_range_self (⟨k, hk⟩ : Iio j))
    exact ⟨(le_max_left _ _).trans_lt (hg.trans_lt hi), (le_max_right _ _).trans_lt
      (hg.trans_lt hd)⟩
  choose f hf using aux
  let s : OmegaOne → Q := WellFounded.fix (r := (· < ·)) wellFounded_lt f
  have h (j) : (p (s j).1).val (s j).2 = true ∧
      ∀ k, k < j → (s k).1 < (s j).1 ∧ (s k).2 < (s j).2 := by
    have he : s j = f j fun k _ ↦ s k := WellFounded.fix_eq _ _ j
    rw [he]
    exact hf j (fun k _ ↦ s k)
  exact ⟨fun j ↦ (s j).1, fun j ↦ (s j).2, fun _ _ he ↦ ((h _).2 _ he).1,
    fun _ _ he ↦ ((h _).2 _ he).2, fun j ↦ (h j).1⟩

end TopologyByExample.Forcing.LabelCovers
