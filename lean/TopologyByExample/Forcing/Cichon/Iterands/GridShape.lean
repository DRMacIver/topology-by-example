/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Schedule
public import Mathlib.Order.Interval.Finset.Nat

/-!
# The finite grid cut out by the common root

For a schedule on arbitrary linearly ordered indices, keep only the cuts
needed by a fixed finite set of coordinates. Count root ages with weak
inequality and root rows with strict inequality. This choice recovers each
root coordinate's dependency window, including in the presence of ties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Preparation.Engine.Grid

variable {I A R : Type u}
variable (D : Schedule I A R) (r : Finset I)

section

variable [LinearOrder A]

/-- Number of root coordinates at the same or an earlier age. -/
def ageRank (i : I) : ℕ := (r.filter fun j => D.age j ≤ D.age i).card

theorem age_mono {i j : I} (h : D.age i ≤ D.age j) :
    ageRank D r i ≤ ageRank D r j := by
  refine Finset.card_le_card fun k hk => ?_
  obtain ⟨hm, he⟩ := Finset.mem_filter.mp hk
  exact Finset.mem_filter.mpr ⟨hm, he.trans h⟩

theorem ageRank_lt {i j : I} (hi : i ∈ r) :
    ageRank D r j < ageRank D r i ↔ D.age j < D.age i := by
  refine ⟨fun h => lt_of_not_ge fun h' => h.not_ge (age_mono D r h'), fun h => ?_⟩
  refine Finset.card_lt_card ⟨?_, ?_⟩
  · intro k hk
    obtain ⟨hm, he⟩ := Finset.mem_filter.mp hk
    exact Finset.mem_filter.mpr ⟨hm, he.trans h.le⟩
  · intro he
    exact h.not_ge (Finset.mem_filter.mp (he (Finset.mem_filter.mpr ⟨hi, le_rfl⟩))).2

end

section

variable [LinearOrder R]

/-- Number of root coordinates in strictly lower rows. -/
def rowRank (i : I) : ℕ := (r.filter fun j => D.row j < D.row i).card

theorem row_mono {i j : I} (h : D.row i ≤ D.row j) :
    rowRank D r i ≤ rowRank D r j := by
  refine Finset.card_le_card fun k hk => ?_
  obtain ⟨hm, he⟩ := Finset.mem_filter.mp hk
  exact Finset.mem_filter.mpr ⟨hm, he.trans_le h⟩

theorem rowRank_le {i j : I} (hi : i ∈ r) :
    rowRank D r j ≤ rowRank D r i ↔ D.row j ≤ D.row i := by
  refine ⟨fun h => ?_, row_mono D r⟩
  by_contra! h'
  refine h.not_gt (Finset.card_lt_card ⟨?_, ?_⟩)
  · intro k hk
    obtain ⟨hm, he⟩ := Finset.mem_filter.mp hk
    exact Finset.mem_filter.mpr ⟨hm, he.trans h'⟩
  · intro he
    exact (lt_irrefl _) (Finset.mem_filter.mp (he (Finset.mem_filter.mpr ⟨hi, h'⟩))).2

end

variable [LinearOrder A] [WellFoundedLT A] [LinearOrder R]

/-- Grid window with age cutoff a and row cutoff b. -/
def cut (a b : ℕ) : Window D.layout where
  region := {i | ageRank D r i < a ∧ rowRank D r i ≤ b}
  down hi _ hj := ⟨lt_of_le_of_lt (age_mono D r hj.1.le) hi.1, (row_mono D r hj.2).trans hi.2⟩

theorem mem_cut {a b : ℕ} {i : I} :
    i ∈ cut D r a b ↔ ageRank D r i < a ∧ rowRank D r i ≤ b := Iff.rfl

theorem cut_mono (a : ℕ) : Monotone (cut D r a) :=
  fun _ _ h _ hi => ⟨hi.1, hi.2.trans h⟩

theorem cut_le_succ (a : ℕ) : cut D r a ≤ cut D r (a + 1) :=
  fun _ _ hi => ⟨hi.1.trans (Nat.lt_succ_self _), hi.2⟩

theorem cut_inter (a : ℕ) (b c : ℕ) (h : b ≤ c) :
    cut D r a b = cut D r a c ⊓ cut D r (a + 1) b :=
  le_antisymm (le_inf (cut_mono D r a h) (cut_le_succ D r a b))
    fun _ hi => ⟨hi.1.1, hi.2.2⟩

theorem cut_before {i : I} (hi : i ∈ r) :
    D.layout.before i = cut D r (ageRank D r i) (rowRank D r i) :=
  SetLike.ext fun _ => (and_congr (ageRank_lt D r hi) (rowRank_le D r hi)).symm

theorem cut_zero : cut D r 0 = fun _ => ⊥ :=
  funext fun _ => bot_unique fun _ hi => (Nat.not_lt_zero _ hi.1).elim

theorem cut_full : cut D r (r.card + 1) r.card = ⊤ :=
  top_unique fun _ _ => ⟨Nat.lt_succ_of_le (Finset.card_filter_le _ _), Finset.card_filter_le _ _⟩

theorem newly_visible {a b : ℕ} {i : I} (hi : i ∈ cut D r (a + 1) b)
    (ho : i ∉ cut D r a b) (he : ∀ c ∈ Finset.range (r.card + 1), c < b →
      i ∉ cut D r (a + 1) c) : ageRank D r i = a ∧ rowRank D r i = b := by
  have ha : ¬ ageRank D r i < a := fun h => ho ⟨h, hi.2⟩
  have hm : rowRank D r i ∈ Finset.range (r.card + 1) :=
    Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.card_filter_le _ _))
  exact ⟨le_antisymm (Nat.le_of_lt_succ hi.1) (le_of_not_gt ha),
    le_antisymm hi.2 (le_of_not_gt fun h => he _ hm h ⟨hi.1, le_rfl⟩)⟩

end TopologyByExample.Forcing.Preparation.Engine.Grid
