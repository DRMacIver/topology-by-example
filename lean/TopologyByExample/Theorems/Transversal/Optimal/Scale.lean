/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Optimal.Cardinals
public import TopologyByExample.Theorems.Transversal.Hitting.Cofinite

/-!
# A cofinite scale of size ℵ₂

Only the comparison on the diagonal of the table is needed. Outside a
countable set of labels, the corresponding functions eventually dominate
the lower function obtained from the successful comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.Forcing.RowBounds

open CardinalCharacteristics Alpha.RowGraphs

private def column (g : Index → ℕ → ℕ) (s : Index) : ℕ → ℕ :=
  rising fun n ↦ max n (g s n)

private theorem le_column (g : Index → ℕ → ℕ) (s : Index) :
    g s ≤ᶠ[atTop] column g s :=
  Eventually.of_forall fun n ↦ (le_max_right n _).trans (le_rising (fun i ↦ max i (g s i)) n)

variable {b : ℕ → Index} {e : Index → ℕ → Index} {g : Index → ℕ → ℕ}

/-- Lifting the functions to increasing enumerations still yields
ℵ₂ distinct functions. -/
private theorem cardinal_columns (hg : Bounds b e g) : #(range (column g)) = ℵ_ 2 := by
  apply (mk_range_le.trans_eq mk_index).antisymm
  by_contra! h
  let F (f : range (column g)) := {s | g s ≤ᶠ[atTop] f.val}
  have hc : #(⋃ f, F f) < ℵ_ 2 := by
    apply (card_iUnion_lt_iff_forall_of_isRegular regular_index h).mpr
    intro f
    exact (le_aleph0_iff_set_countable.mpr (hg.countable_dominated f.val)).trans_lt
      (aleph0_lt_aleph_one.trans (aleph_lt_aleph.mpr one_lt_two))
  have he : (⋃ f, F f) = Set.univ :=
    eq_univ_of_forall fun s ↦ mem_iUnion.mpr ⟨⟨_, mem_range_self s⟩, le_column g s⟩
  rw [he, mk_univ, mk_index] at hc
  exact (lt_irrefl _) hc

/-- For each test there is an increasing function exceeding it infinitely
often and eventually dominated by all but countably many columns. -/
private theorem below_columns (hg : Bounds b e g) {z : ℕ → ℕ} (hz : StrictMono z) :
    ∃ t : ℕ → ℕ, StrictMono t ∧ {n | z n < t n}.Infinite ∧
      {x ∈ range (column g) | ¬ t ≤ᶠ[atTop] x}.Countable := by
  classical
  obtain ⟨d, hd⟩ := hg (fun n _ ↦ z n + 1)
  choose a ha A hA using hd
  let w := (range a).indicator fun i ↦ z i + 1
  refine ⟨rising w, rising_strict w, ?_, ?_⟩
  · intro hf
    obtain ⟨m, hm⟩ := hf.bddAbove
    apply (ha m).not_ge
    apply hm
    exact lt_of_lt_of_le (show z (a m) < w (a m) by
      rw [show w (a m) = _ from indicator_of_mem (mem_range_self m) _]
      exact Nat.lt_succ_self _) (le_rising w _)
  have hc := countable_iUnion fun m ↦ (A m).finite_toSet.countable
  apply (hc.image (column g)).mono
  rintro _ ⟨⟨s, rfl⟩, hn⟩
  by_contra h
  apply hn
  filter_upwards [eventually_ge_atTop (z (d s) + 1)] with n hn'
  apply Nat.add_le_add_left
  apply Finset.sup_le
  intro i hi
  by_cases him : i ∈ range a
  · rw [show w i = z i + 1 from indicator_of_mem him _]
    by_cases he : d s ≤ i
    · obtain ⟨m, rfl⟩ := him
      have hs : s ∉ A m := fun h' ↦ h ⟨s, mem_iUnion.mpr ⟨m, h'⟩, rfl⟩
      exact ((hA m s he hs).2 _ (.inl rfl)).trans
        ((le_max_right _ _).trans (Finset.le_sup (f := fun i ↦ max i (g s i)) hi))
    exact ((Nat.succ_le_succ (hz.monotone (not_le.mp he).le)).trans hn').trans
      ((le_max_left n _).trans (Finset.le_sup (f := fun i ↦ max i (g s i))
        (Finset.mem_range.mpr (Nat.lt_succ_self n))))
  rw [show w i = 0 from indicator_of_notMem him _]
  exact Nat.zero_le _

/-- The table of bounds gives a cofinite scale of size ℵ₂ even without
any assumption on the continuum. -/
theorem Principle.scale (h : Principle) :
    ∃ X : Set (ℕ → ℕ), #X = ℵ_ 2 ∧ CofiniteScale X := by
  have hb := h.boundingNumber_eq
  obtain ⟨b, -, e, -, g, hg⟩ := h
  refine ⟨_, cardinal_columns hg, ?_, ?_, fun _ hz ↦ ?_⟩
  · rw [hb, cardinal_columns hg]
    exact (aleph_lt_aleph.mpr one_lt_two).le
  · rintro _ ⟨s, rfl⟩
    exact rising_strict _
  obtain ⟨t, ht, hi, hc⟩ := below_columns hg hz
  exact ⟨t, ht, hi, hc.le_aleph0.trans_lt aleph0_lt_boundingNumber⟩

/-- With the continuum bound, this is as large as possible. -/
theorem Hypothesis.scale (h : Hypothesis) :
    ∃ X : Set (ℕ → ℕ), #X = 𝔠 ∧ CofiniteScale X := by
  rw [h.continuum_eq]
  exact h.1.scale

end TopologyByExample.Forcing.RowBounds
