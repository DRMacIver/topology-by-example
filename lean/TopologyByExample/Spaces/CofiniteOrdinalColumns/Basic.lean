/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Tactic.TypeStar

/-!
# Cofinite families of well-ordered columns

Each open set restricts to an initial segment on each column.
A nonempty one must also contain all but finitely many whole columns.
There is no infinite discrete subspace and no Lindelöf neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteOrdinalColumns


/-- Positions in the columns, with the block index compared first. -/
abbrev Rank := ℕ ×ₗ OmegaOne

/-- Column n consists of the first n+1 blocks. -/
@[ext] structure Space where
  /-- Index of the column. -/
  col : ℕ
  /-- Position in that column. -/
  rank : Rank
  /-- No block comes after the block with the index of the column. -/
  bound : (ofLex rank).1 ≤ col

/-- A point of the final block in a given column. -/
def last (n : ℕ) (a : OmegaOne) : Space := ⟨n, toLex (n, a), le_rfl⟩

/-- The final block contains a copy of the countable ordinals. -/
theorem last_injective (n : ℕ) : Function.Injective (last n) :=
  fun _ _ h ↦ congrArg (fun x ↦ (ofLex x.rank).2) h

instance : Nontrivial Space := (last_injective 0).nontrivial

instance : TopologicalSpace Space where
  IsOpen U :=
    (∀ x ∈ U, ∀ y, y.col = x.col → y.rank ≤ x.rank → y ∈ U) ∧
      (U.Nonempty → ∃ n : ℕ, ∀ y, n ≤ y.col → y ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ _ ↦ trivial, fun _ ↦ ⟨0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun x hx y hy h ↦ ⟨hu.1 x hx.1 y hy h, hv.1 x hx.2 y hy h⟩, ?_⟩
    rintro ⟨x, hx, hx'⟩
    obtain ⟨m, hm⟩ := hu.2 ⟨x, hx⟩
    obtain ⟨n, hn⟩ := hv.2 ⟨x, hx'⟩
    exact ⟨max m n, fun y hy ↦ ⟨hm y ((le_max_left _ _).trans hy),
      hn y ((le_max_right _ _).trans hy)⟩⟩
  isOpen_sUnion S h := by
    constructor
    · intro x hx y hy hi
      obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hx
      exact mem_sUnion.mpr ⟨_, hu, (h _ hu).1 x hm y hy hi⟩
    rintro ⟨x, hx⟩
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := (h _ hu).2 ⟨x, hm⟩
    exact ⟨n, fun y hy ↦ mem_sUnion.mpr ⟨_, hu, hn y hy⟩⟩

/-- Every nonempty open set contains a tail of whole columns. -/
theorem tail {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ n : ℕ, ∀ y, n ≤ y.col → y ∈ U := ho.2 hn

/-- Restrict just one column to the initial segment through r. -/
def below (n : ℕ) (r : Rank) : Set Space := {y | y.col ≠ n ∨ y.rank ≤ r}

/-- Each one-column restriction is open. -/
theorem open_below (n : ℕ) (r : Rank) : IsOpen (below n r) := by
  refine ⟨?_, fun _ ↦ ⟨n + 1, fun y hy ↦ Or.inl (Nat.ne_of_gt hy)⟩⟩
  intro x hx y hy h
  exact Or.imp (fun hn he ↦ hn (hy.symm.trans he)) (h.trans ·) hx

/-- The columns are closed. -/
theorem closed_column (n : ℕ) : IsClosed {y : Space | y.col = n} :=
  ⟨fun _ hx _ hy _ he ↦ hx (hy.symm.trans he),
    fun _ ↦ ⟨n + 1, fun _ hy ↦ Nat.ne_of_gt hy⟩⟩

/-- Specialisation is comparison within one column. -/
theorem specializes_iff {x y : Space} : x ⤳ y ↔ x.col = y.col ∧ x.rank ≤ y.rank := by
  constructor
  · intro h
    have he : x.col = y.col := (h.mem_closed (closed_column x.col) rfl).symm
    have hs : x ∈ below y.col y.rank := h.mem_open (open_below _ _) (Or.inr le_rfl)
    exact ⟨he, hs.resolve_left (not_not.mpr he)⟩
  exact fun h ↦ specializes_iff_forall_open.mpr fun _ ho hy ↦ ho.1 y hy x h.1 h.2

instance : T0Space Space := by
  refine ⟨fun x y h ↦ ?_⟩
  have h1 := specializes_iff.mp h.specializes
  have h2 := specializes_iff.mp h.symm.specializes
  exact Space.ext h1.1 (le_antisymm h1.2 h2.2)

/-- A discrete subspace occupies only finitely many columns, at one point per column. -/
theorem noInfiniteDiscrete : NoInfiniteDiscreteSubspace Space := by
  refine ⟨fun D hd ↦ ?_⟩
  have he := isDiscrete_iff_forall_mem_exists_isOpen.mp hd
  have hfit {x y : Space} (hx : x ∈ D) (hy : y ∈ D) (h : x ⤳ y) : x = y := by
    obtain ⟨U, ho, hU⟩ := he y hy
    have hm : y ∈ U := (show y ∈ U ∩ D by rw [hU]; exact rfl).1
    exact (show x ∈ ({y} : Set Space) by rw [← hU]; exact ⟨h.mem_open ho hm, hx⟩)
  have hi : InjOn Space.col D := by
    intro x hx y hy heq
    rcases le_total x.rank y.rank with h | h
    · exact hfit hx hy (specializes_iff.mpr ⟨heq, h⟩)
    exact (hfit hy hx (specializes_iff.mpr ⟨heq.symm, h⟩)).symm
  rcases D.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact finite_empty
  obtain ⟨U, ho, hU⟩ := he x hx
  obtain ⟨n, hn⟩ := tail ho ⟨x, (show x ∈ U ∩ D by rw [hU]; exact rfl).1⟩
  refine (finite_image_iff hi).mp (((finite_Iio n).insert x.col).subset ?_)
  rintro _ ⟨y, hy, rfl⟩
  rcases lt_or_ge y.col n with hl | hl
  · exact mem_insert_of_mem _ hl
  have h : y = x := show y ∈ ({x} : Set Space) by rw [← hU]; exact ⟨hn y hl, hy⟩
  exact Or.inl (congrArg Space.col h)

/-- No set containing a whole column can be Lindelöf. -/
theorem not_lindelof_of_column {S : Set Space} {n : ℕ} (h : ∀ y : Space, y.col = n → y ∈ S) :
    ¬ IsLindelof S := by
  intro hs
  let U (a : OmegaOne) := below n (toLex (n, a))
  have hc : S ⊆ ⋃ a, U a := by
    intro y _
    refine mem_iUnion.mpr ⟨(ofLex y.rank).2, ?_⟩
    by_cases hy : y.col = n
    · refine Or.inr (Prod.Lex.le_iff.mpr ?_)
      rcases y.bound.lt_or_eq with hlt | heq
      · exact Or.inl (hlt.trans_eq hy)
      exact Or.inr ⟨heq.trans hy, le_rfl⟩
    exact Or.inl hy
  obtain ⟨s, ht, he⟩ := isLindelof_iff_countable_subcover.mp hs U (fun _ ↦ open_below _ _) hc
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ht
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨a, ha, hm⟩ := mem_iUnion₂.mp (he (h (last n c) rfl))
  have hle : toLex (n, c) ≤ toLex (n, a) := hm.resolve_left (fun hn ↦ hn rfl)
  exact hc.not_ge (((Prod.Lex.toLex_le_toLex.mp hle).resolve_left (lt_irrefl n)).2.trans (hb ha))

/-- Every neighbourhood contains a whole column. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace Space := by
  intro h
  obtain ⟨S, hs, hl⟩ := h.out (last 0 ⊥)
  obtain ⟨U, hu, ho, hm⟩ := mem_nhds_iff.mp hs
  obtain ⟨n, hn⟩ := tail ho ⟨_, hm⟩
  exact not_lindelof_of_column (n := n) (fun y hy ↦ hu (hn y hy.ge)) hl

end TopologyByExample.CofiniteOrdinalColumns
