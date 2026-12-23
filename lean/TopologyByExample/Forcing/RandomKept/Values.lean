/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Strings

/-!
# Tests with values

A test consists of a finite list of binary strings, which gives a clopen subset of the Cantor space,
and of a finite list of triples `(q, s, v)`. The triples assign to each level `q` and each point the
finite set of all numbers `v` for which there is a triple `(q, s, v)` such that `s` is an initial
segment of the point.

Let rows of tests be given, some of which are decided by a condition. An index consists of a list of
thresholds, one for each row under consideration, and of a list of finite sets, which are the
prescribed values for the first levels. A string is hit if the decided tests show that each point
in its interval belongs to one of the clopen sets, from the thresholds on, or has a union of values
different from the prescribed one. We prove the combinatorial properties of this relation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.RandomKept

open PartitionTight

/-- A finite list of strings and a finite list of triples of a level, a string and a value. -/
abbrev Test : Type := List Str × List (ℕ × Str × ℕ)

/-- The values of the test at the level `q` which are given by initial segments of `w`. -/
def fib (t : Test) (q : ℕ) (w : Str) : Set ℕ := {v | ∃ s, (q, s, v) ∈ t.2 ∧ s <+: w}

/-- A list of thresholds, increased by one, where zero stands for a row which is not considered, and
a list of prescribed values. -/
abbrev Index : Type := List ℕ × List (List ℕ)

variable {dec dec' : ℕ → ℕ → Test → Prop} {ν ν' : List ℕ} {σ σ' : List (List ℕ)} {w w' : Str}
  {q n : ℕ}

/-- The union of the values at the level `q` of the decided tests in the considered rows. -/
def Vals (dec : ℕ → ℕ → Test → Prop) (ν : List ℕ) (q : ℕ) (w : Str) : Set ℕ :=
  {v | ∃ e n m t, ν[e]? = some (n + 1) ∧ n ≤ m ∧ m ≤ q ∧ dec e m t ∧ v ∈ fib t q w}

/-- All tests which are needed for the values at the level `q` are decided, and the string is not
shorter than their strings. -/
def Long (dec : ℕ → ℕ → Test → Prop) (ν : List ℕ) (q : ℕ) (w : Str) : Prop :=
  ∀ e n m, ν[e]? = some (n + 1) → n ≤ m → m ≤ q →
    ∃ t, dec e m t ∧ ∀ q' s v, (q', s, v) ∈ t.2 → s.length ≤ w.length

/-- The decided tests show that the points in the interval of `w` belong to one of the clopen sets
or do not have the prescribed values. -/
def Hit (dec : ℕ → ℕ → Test → Prop) (j : Index) (w : Str) : Prop :=
  (∃ e n m t s, j.1[e]? = some (n + 1) ∧ n ≤ m ∧ dec e m t ∧ s ∈ t.1 ∧ s <+: w) ∨
    ∃ q l, j.2[q]? = some l ∧ Long dec j.1 q w ∧ ¬ ∀ v, v ∈ l ↔ v ∈ Vals dec j.1 q w

/-- Each place has at most one decided test. -/
def Unique (dec : ℕ → ℕ → Test → Prop) : Prop := ∀ e m t t', dec e m t → dec e m t' → t = t'

/-- More decided tests. -/
theorem Hit.mono (hu : Unique dec') (h : ∀ e m t, dec e m t → dec' e m t) {j : Index}
    (hw : Hit dec j w) : Hit dec' j w := by
  rcases hw with ⟨e, n, m, t, s, h1, h2, h3, h4⟩ | ⟨q, l, h1, h2, h3⟩
  · exact .inl ⟨e, n, m, t, s, h1, h2, h _ _ _ h3, h4⟩
  · refine .inr ⟨q, l, h1, fun e n m h4 h5 h6 ↦ ?_, ?_⟩
    · obtain ⟨t, h7, h8⟩ := h2 e n m h4 h5 h6
      exact ⟨t, h _ _ _ h7, h8⟩
    · have : Vals dec j.1 q w = Vals dec' j.1 q w := by
        refine Set.Subset.antisymm (fun v ⟨e, n, m, t, h4, h5, h6, h7, h8⟩ ↦
          ⟨e, n, m, t, h4, h5, h6, h _ _ _ h7, h8⟩) ?_
        rintro v ⟨e, n, m, t, h4, h5, h6, h7, h8⟩
        obtain ⟨t', h9, -⟩ := h2 e n m h4 h5 h6
        obtain rfl := hu _ _ _ _ (h _ _ _ h9) h7
        exact ⟨e, n, m, t', h4, h5, h6, h9, h8⟩
      rwa [← this]

private theorem vals_eq (hu : Unique dec) (hw : w <+: w') (h : Long dec ν q w) :
    Vals dec ν q w = Vals dec ν q w' := by
  refine Set.Subset.antisymm (fun v ⟨e, n, m, t, h4, h5, h6, h7, s, h8, h9⟩ ↦
    ⟨e, n, m, t, h4, h5, h6, h7, s, h8, h9.trans hw⟩) ?_
  rintro v ⟨e, n, m, t, h4, h5, h6, h7, s, h8, h9⟩
  obtain ⟨t', h10, h11⟩ := h e n m h4 h5 h6
  obtain rfl := hu _ _ _ _ h10 h7
  exact ⟨e, n, m, t', h4, h5, h6, h7, s, h8,
    List.prefix_of_prefix_length_le h9 hw (h11 _ _ _ h8)⟩

/-- Longer strings. -/
theorem Hit.extend (hu : Unique dec) {j : Index} (h : Hit dec j w) (hw : w <+: w') :
    Hit dec j w' := by
  rcases h with ⟨e, n, m, t, s, h1, h2, h3, h4, h5⟩ | ⟨q, l, h1, h2, h3⟩
  · exact .inl ⟨e, n, m, t, s, h1, h2, h3, h4, h5.trans hw⟩
  · refine .inr ⟨q, l, h1, fun e n m h4 h5 h6 ↦ ?_, vals_eq hu hw h2 ▸ h3⟩
    obtain ⟨t, h7, h8⟩ := h2 e n m h4 h5 h6
    exact ⟨t, h7, fun q' s v hs ↦ (h8 q' s v hs).trans hw.length_le⟩

/-- The second index extends the first one: rows and prescribed values are added, and the thresholds
of the new rows are not smaller than the number of the old prescribed values. -/
structure Ext (j j' : Index) : Prop where
  rows : j.1 <+: j'.1
  values : j.2 <+: j'.2
  new : ∀ e n, j.1.length ≤ e → j'.1[e]? = some (n + 1) → j.2.length ≤ n

/-- Extension is transitive. -/
theorem Ext.trans {j j' j'' : Index} (h : Ext j j') (h' : Ext j' j'') : Ext j j'' := by
  refine ⟨h.rows.trans h'.rows, h.values.trans h'.values, fun e n h1 h2 ↦ ?_⟩
  rcases Nat.lt_or_ge e j'.1.length with h3 | h3
  · refine h.new e n h1 ?_
    rw [List.getElem?_eq_getElem h3]
    exact (List.prefix_iff_getElem?.mp h'.rows e h3).symm.trans h2
  · exact h.values.length_le.trans (h'.new e n h3 h2)

/-- Extension is reflexive. -/
theorem Ext.refl (j : Index) : Ext j j :=
  ⟨List.prefix_rfl, List.prefix_rfl, fun e n h1 h2 ↦ by
    rw [List.getElem?_eq_none h1] at h2
    exact (Option.some_ne_none _ h2.symm).elim⟩

private theorem get_prefix {α : Type*} {l l' : List α} (h : l <+: l') {i : ℕ} {a : α}
    (ha : l[i]? = some a) : l'[i]? = some a := by
  obtain ⟨hi, rfl⟩ := List.getElem?_eq_some_iff.mp ha
  exact List.prefix_iff_getElem?.mp h i hi

private theorem vals_ext {j j' : Index} (h : Ext j j') (hq : q < j.2.length) :
    Vals dec j'.1 q w = Vals dec j.1 q w := by
  refine Set.Subset.antisymm ?_ fun v ⟨e, n, m, t, h1, h2⟩ ↦
    ⟨e, n, m, t, get_prefix h.rows h1, h2⟩
  rintro v ⟨e, n, m, t, h1, h2, h3, h4⟩
  refine ⟨e, n, m, t, ?_, h2, h3, h4⟩
  rcases Nat.lt_or_ge e j.1.length with h5 | h5
  · rw [List.getElem?_eq_getElem h5]
    exact (List.prefix_iff_getElem?.mp h.rows e h5).symm.trans h1
  · have := h.new e n h5 h1
    omega

private theorem long_ext {j j' : Index} (h : Ext j j') (hq : q < j.2.length) :
    Long dec j'.1 q w ↔ Long dec j.1 q w := by
  refine ⟨fun hl e n m h1 ↦ hl e n m (get_prefix h.rows h1), fun hl e n m h1 h2 h3 ↦ ?_⟩
  rcases Nat.lt_or_ge e j.1.length with h5 | h5
  · refine hl e n m ?_ h2 h3
    rw [List.getElem?_eq_getElem h5]
    exact (List.prefix_iff_getElem?.mp h.rows e h5).symm.trans h1
  · have := h.new e n h5 h1
    omega

/-- Strings which are hit for an index are hit for all extensions of the index. -/
theorem Hit.ext {j j' : Index} (h : Hit dec j w) (he : Ext j j') : Hit dec j' w := by
  rcases h with ⟨e, n, m, t, s, h1, h2⟩ | ⟨q, l, h1, h2, h3⟩
  · exact .inl ⟨e, n, m, t, s, get_prefix he.rows h1, h2⟩
  · have hq := (List.getElem?_eq_some_iff.mp h1).1
    refine .inr ⟨q, l, get_prefix he.values h1, (long_ext he hq).mpr h2, ?_⟩
    rwa [vals_ext he hq]

/-- **A new row.** If the row `ν.length` is added with a threshold which is not smaller than the
number of prescribed values, then only the clopen sets of this row are added. -/
theorem Hit.new_row (hn : σ.length ≤ n) (h : Hit dec (ν ++ [n + 1], σ) w) :
    Hit dec (ν, σ) w ∨ Hit dec (List.replicate ν.length 0 ++ [n + 1], []) w := by
  have he : Ext (ν, σ) (ν ++ [n + 1], σ) := by
    refine ⟨List.prefix_append _ _, List.prefix_rfl, fun e n' h1 h2 ↦ ?_⟩
    dsimp only at h1 h2
    rw [List.getElem?_append_right h1] at h2
    obtain ⟨_, h3⟩ := List.getElem?_eq_some_iff.mp h2
    simp only [List.getElem_singleton] at h3
    dsimp only
    omega
  rcases h with ⟨e, n', m, t, s, h1, h2⟩ | ⟨q, l, h1, h2, h3⟩
  · dsimp only at h1
    rcases Nat.lt_or_ge e ν.length with h3 | h3
    · rw [List.getElem?_append_left h3] at h1
      exact .inl (.inl ⟨e, n', m, t, s, h1, h2⟩)
    · refine .inr (.inl ⟨e, n', m, t, s, ?_, h2⟩)
      dsimp only
      rw [List.getElem?_append_right h3] at h1
      rwa [List.getElem?_append_right (by simpa using h3), List.length_replicate]
  · have hq := (List.getElem?_eq_some_iff.mp h1).1
    refine .inl (.inr ⟨q, l, h1, (long_ext he hq).mp h2, ?_⟩)
    rwa [vals_ext he hq] at h3

/-- All candidates for a value. -/
def cands (b : ℕ) : List (List ℕ) := (List.range b).sublists

/-- **All values at the next level.** If the string is hit for all possible values at the next
level, then it is hit without prescribing a value there. -/
theorem Hit.of_forall {b : ℕ}
    (hb : ∀ e m t s v, dec e m t → (σ.length, s, v) ∈ t.2 → v < b)
    (h : ∀ l ∈ cands b, Hit dec (ν, σ ++ [l]) w) : Hit dec (ν, σ) w := by
  classical
  let l := (List.range b).filter (· ∈ Vals dec ν σ.length w)
  have hv (v : ℕ) : v ∈ l ↔ v ∈ Vals dec ν σ.length w := by
    simp only [l, List.mem_filter, List.mem_range, decide_eq_true_eq, and_iff_right_iff_imp]
    rintro ⟨e, n, m, t, -, -, -, h1, s, h2, -⟩
    exact hb e m t s v h1 h2
  rcases h l (List.mem_sublists.mpr List.filter_sublist) with h1 | ⟨q, l', h1, h2, h3⟩
  · exact .inl h1
  · dsimp only at h1
    rcases Nat.lt_trichotomy q σ.length with h4 | rfl | h4
    · rw [List.getElem?_append_left h4] at h1
      exact .inr ⟨q, l', h1, h2, h3⟩
    · rw [List.getElem?_append_right le_rfl] at h1
      simp only [Nat.sub_self, List.getElem?_cons_zero, Option.some.injEq] at h1
      exact (h3 (h1 ▸ hv)).elim
    · rw [List.getElem?_eq_none (by simp; omega)] at h1
      exact (Option.some_ne_none _ h1.symm).elim

end TopologyByExample.Forcing.RandomKept
