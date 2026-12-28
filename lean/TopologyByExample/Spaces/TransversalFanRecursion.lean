/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanStep

/-!
# A sequence of selections with finite intersections

At every ordinal below ω₂ use the local thinning theorem on
that initial segment. Repeated empty sets cause no difficulty.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Thinning

open Set Cardinal SetTheory

variable {X : Type} (B : Second → Set X)

/-- An initial segment of a sequence, in the form used by well-founded recursion. -/
def earlier (A : Second → Set X) (a : Second) (j : Iio a) : Set X := A j.val

/-- Select a good subset whenever one exists. -/
def selectOne (a : Second) (P : Iio a → Set X) : Set X := by
  classical
  exact if h : ∃ A, Good (B a) P A then h.choose else ∅

/-- Recursively choose the thinned sets, one for each enumerated target. -/
def selected : Second → Set X :=
  wellFounded_lt.fix fun a f ↦ selectOne B a fun j ↦ f j.val j.property

theorem selected_good (hma : MartinsAxiomKappa ℵ₁) (a : Second) :
    Good (B a) (earlier (selected B) a) (selected B a) := by
  have hw : WellFounded ((· < ·) : Second → Second → Prop) := wellFounded_lt
  induction a using hw.induction with
  | h a ih =>
    have hf (i j : Iio a) (he : i ≠ j) :
        (earlier (selected B) a i ∩ earlier (selected B) a j).Finite := by
      rcases lt_or_gt_of_ne he with hij | hji
      · rw [inter_comm]
        exact (ih j.val (mem_Iio.mp j.property)).apart ⟨i.val, hij⟩
      exact (ih i.val (mem_Iio.mp i.property)).apart ⟨j.val, hji⟩
    have hh := next_exists hma (B a) hf
    have he : selected B a = selectOne B a (earlier (selected B) a) := by
      unfold selected
      rw [WellFounded.fix_eq]
      rfl
    rw [he]
    unfold selectOne
    rw [dite_eq_left hh]
    exact hh.choose_spec

theorem selected_pairwise (hma : MartinsAxiomKappa ℵ₁) :
    (range (selected B)).Pairwise fun A D ↦ (A ∩ D).Finite := by
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
  rcases lt_or_gt_of_ne (show i ≠ j from fun h ↦ hne (congrArg _ h)) with h | h
  · rw [inter_comm]
    exact (selected_good B hma j).apart ⟨i, h⟩
  exact (selected_good B hma i).apart ⟨j, h⟩

theorem selected_captures (hma : MartinsAxiomKappa ℵ₁) (a : Second)
    (h : ¬(B a).Countable) : ∃ A ∈ range (selected B), ¬(B a ∩ A).Countable := by
  have hg := selected_good B hma a
  rcases hg.capture h with hl | ⟨j, hj⟩
  · exact ⟨_, mem_range_self a, fun hc ↦
      hl (hc.mono (subset_inter hg.subset Subset.rfl))⟩
  exact ⟨_, mem_range_self j.val, hj⟩

end TopologyByExample.TransversalFans.Thinning
