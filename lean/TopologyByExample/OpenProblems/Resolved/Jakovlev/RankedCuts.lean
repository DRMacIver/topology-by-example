/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.Prod.Lex.Basic

/-!
# Countable families of initial segments for a ranked space

Order the points in columns of length ω₁ indexed by ordinals below ω₂.
At a column of countable cofinality use an increasing sequence of closed
initial segments of earlier columns. At other columns use the union of all
earlier columns. A countable set reaching a column for the first time meets
each such cut in a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LongRanked

/-- Index of a column. -/
abbrev Col := (Order.succ (ℵ₁ : Cardinal.{0})).ord.ToType

/-- Index of a point in the recursion. -/
abbrev Stage := Col ×ₗ OmegaOne

/-- Column of a point. -/
abbrev col (x : Stage) := (ofLex x).1

theorem col_mono : Monotone col := by
  intro x y h
  exact (Prod.Lex.le_iff.mp h).elim le_of_lt fun he ↦ he.1.le

/-- An infinite countable set first reaching column a. -/
def Reaches (a : Col) (T : Set Stage) : Prop :=
  T.Countable ∧ T.Infinite ∧ (∀ y ∈ T, col y ≤ a) ∧
    ∀ b < a, {y ∈ T | col y ≤ b}.Finite

theorem mk_col : #Col = Order.succ ℵ₁ := mk_ord_toType _

theorem mk_col_interval (a : Col) : #(Iio a) ≤ ℵ₁ :=
  Order.lt_succ_iff.mp ((mk_Iio_lt a (by rw [mk_col, Ordinal.type_toType])).trans_eq mk_col)

theorem exists_reaches {A : Set Stage} (ha : A.Infinite) :
    ∃ (a : Col) (T : Set Stage), T ⊆ A ∧ Reaches a T := by
  let e := ha.natEmbedding
  let B := range fun n ↦ (e n).val
  have hb : B ⊆ A := range_subset_iff.mpr fun n ↦ (e n).property
  have hc : B.Countable := countable_range _
  have hi : B.Infinite := infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  have hbdd : BddAbove (col '' B) := by
    by_contra h
    rw [not_bddAbove_iff] at h
    have he : ⋃ b : B, Iio (col b.val) = univ := by
      refine eq_univ_of_forall fun z ↦ ?_
      obtain ⟨_, ⟨y, hy, rfl⟩, hz⟩ := h z
      exact mem_iUnion.mpr ⟨⟨y, hy⟩, hz⟩
    have hle : #(⋃ b : B, Iio (col b.val)) ≤ ℵ₁ :=
      (mk_iUnion_le _).trans (mul_le_of_le aleph0_lt_aleph_one.le
        ((le_aleph0_iff_set_countable.mpr hc).trans aleph0_lt_aleph_one.le)
        (ciSup_le' fun _ ↦ mk_col_interval _))
    rw [he, mk_univ, mk_col] at hle
    exact (Order.lt_succ _).not_ge hle
  obtain ⟨a, ha, hm⟩ := wellFounded_lt.has_min {a | {y ∈ B | col y ≤ a}.Infinite} (by
    obtain ⟨a, had⟩ := hbdd
    exact ⟨a, hi.mono fun y hy ↦ ⟨hy, had (mem_image_of_mem _ hy)⟩⟩)
  refine ⟨a, _, (sep_subset B _).trans hb, hc.mono (sep_subset B _), ha, fun _ h ↦ h.2,
    fun b hba ↦ ?_⟩
  by_contra h
  have hi' : {y ∈ {y ∈ B | col y ≤ a} | col y ≤ b}.Infinite := h
  apply hm b _ hba
  apply Set.Infinite.mono _ hi'
  rintro _ ⟨⟨hy, -⟩, hb'⟩
  exact ⟨hy, hb'⟩

/-- The countable initial segments assigned to columns. -/
structure Cuts where
  /-- The columns in a cut. -/
  part : Col → ℕ → Set Col
  /-- All earlier columns occur. -/
  cover : ∀ a b, b < a → ∃ n, b ∈ part a n
  /-- Cuts end before their own column. -/
  below : ∀ a n, part a n ⊆ Iio a
  /-- Each cut is principal or consists of all earlier columns. -/
  shape : ∀ a n, (∃ b, part a n = Iic b) ∨ part a n = Iio a
  /-- A set first reaching the column barely meets each cut. -/
  sparse : ∀ a T, Reaches a T → ∀ n, {y ∈ T | col y ∈ part a n}.Finite

theorem exists_cuts : Nonempty Cuts := by
  classical
  have hex (a : Col) : ∃ p : ℕ → Set Col,
      (∀ b < a, ∃ n, b ∈ p n) ∧ (∀ n, p n ⊆ Iio a) ∧
      (∀ n, (∃ b, p n = Iic b) ∨ p n = Iio a) ∧
      ∀ T, Reaches a T → ∀ n, {y ∈ T | col y ∈ p n}.Finite := by
    by_cases h : ∃ T, Reaches a T ∧ {y ∈ T | col y ∈ Iio a}.Infinite
    · obtain ⟨T, ht, hi⟩ := h
      obtain ⟨f, hf⟩ := (ht.1.mono (sep_subset T _)).exists_eq_range hi.nonempty
      have hfa (n : ℕ) : col (f n) < a :=
        (show f n ∈ {y ∈ T | col y ∈ Iio a} from hf.ge (mem_range_self n)).2
      refine ⟨fun n ↦ Iic (col (f n)), ?_, fun n ↦ Iic_subset_Iio.mpr (hfa n),
        fun _ ↦ .inl ⟨_, rfl⟩, fun _ hT n ↦ hT.2.2.2 _ (hfa n)⟩
      intro b hb
      obtain ⟨x, hx, hn⟩ := hi.exists_notMem_finite (ht.2.2.2 b hb)
      obtain ⟨n, rfl⟩ := hf.le hx
      exact ⟨n, (not_le.mp fun h ↦ hn ⟨hx.1, h⟩).le⟩
    · exact ⟨fun _ ↦ Iio a, fun _ hb ↦ ⟨0, hb⟩, fun _ ↦ Subset.rfl, fun _ ↦ .inr rfl,
        fun T ht _ ↦ by_contra fun hi ↦ h ⟨T, ht, hi⟩⟩
  choose p hc hb hsh hs using hex
  exact ⟨p, hc, hb, hsh, hs⟩

namespace Cuts

variable (c : Cuts) {a b d : Col} {n : ℕ}

theorem down (h : b ∈ c.part a n) (hd : d ≤ b) : d ∈ c.part a n := by
  rcases c.shape a n with ⟨e, he⟩ | he
  · rw [he] at h ⊢
    exact hd.trans h
  · rw [he] at h ⊢
    exact hd.trans_lt h

theorem lift_cut (hba : b ≤ a) (hn : b ∉ c.part a n) :
    ∃ m, c.part a n ⊆ c.part b m := by
  rcases hba.lt_or_eq with h | rfl
  · rcases c.shape a n with ⟨d, hd⟩ | hd
    · rw [hd] at hn ⊢
      obtain ⟨m, hm⟩ := c.cover _ _ (not_le.mp hn)
      exact ⟨m, fun _ he ↦ c.down hm he⟩
    · exact (hn (hd.ge h)).elim
  · exact ⟨n, Subset.rfl⟩

end Cuts

end TopologyByExample.OpenProblems.Resolved.LongRanked
