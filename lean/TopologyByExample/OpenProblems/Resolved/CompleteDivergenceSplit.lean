/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Basic
public import Mathlib.Order.WellFounded

/-!
# Simultaneous extension of finite lists at a binary split

In a variant of A. Dow's construction in *Compact C-closed spaces need not be sequential*,
Theorem 3.1, each split uses an ordered list of tests. A singleton can change the colour
at one natural number while a finite set of exit colours is prescribed. The extension is
uniform in the still undecided outcomes of earlier splits.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Dow.Split

variable {ι : Type*}

/-- Tests on natural numbers or levels, in order of priority. -/
abbrev Stem (ι : Type*) := List ((ℕ ⊕ ι) × Bool)

open Classical in
/-- The first successful test determines the output. -/
noncomputable def read (m : ℕ ⊕ ι → Prop) : Stem ι → Option Bool
  | [] => none
  | (t, b) :: l => if m t then some b else read m l

/-- A singleton matches just its number, a level matches when its bit disagrees. -/
def natural (k : ℕ) (d : ι → Prop) : ℕ ⊕ ι → Prop
  | .inl n => n = k
  | .inr j => d j

/-- An exit matches its own level and possibly later levels, but never a singleton. -/
def exit (r : ι → ι → Prop) (i : ι) (d : ι → Prop) : ℕ ⊕ ι → Prop
  | .inl _ => False
  | .inr j => i = j ∨ r i j ∧ d j

/-- Later entries cannot change an established answer. -/
theorem read_append (m : ℕ ⊕ ι → Prop) (s t : Stem ι) :
    read m (s ++ t) = (read m s).or (read m t) := by
  induction s with
  | nil => rfl
  | cons a s ih =>
    rcases a with ⟨x, b⟩
    by_cases h : m x <;> simp [read, h, ih]

/-- The read depends only on tests appearing in the stem. -/
theorem read_congr {m n : ℕ ⊕ ι → Prop} {s : Stem ι}
    (h : ∀ a ∈ s, m a.1 ↔ n a.1) : read m s = read n s := by
  induction s with
  | nil => rfl
  | cons a s ih =>
    rcases a with ⟨x, b⟩
    have he : m x ↔ n x := h _ List.mem_cons_self
    simp only [read, ih fun a ha ↦ h a (List.mem_cons_of_mem _ ha)]
    by_cases hx : m x
    · rw [ite_eq_left hx, ite_eq_left (he.mp hx)]
    · rw [ite_eq_right hx, ite_eq_right (mt he.mpr hx)]

/-- No test in the current list matches. -/
theorem read_none {m : ℕ ⊕ ι → Prop} {s : Stem ι} (h : ∀ a ∈ s, ¬m a.1) :
    read m s = none := by
  induction s with
  | nil => rfl
  | cons a s ih =>
    rcases a with ⟨x, b⟩
    have he : ¬m x := h _ List.mem_cons_self
    simp only [read, ite_eq_right he, ih fun a ha ↦ h a (List.mem_cons_of_mem _ ha)]

/-- Request exits in well-founded order. The output does not depend on any of the
intermediate disagreement predicates. -/
theorem prescribe {r : ι → ι → Prop} (hr : WellFounded r) (b : ι → Bool) (F : Finset ι) :
    ∃ t : Stem ι, (∀ a ∈ t, ∃ i ∈ F, a = (.inr i, b i)) ∧
      ∀ i ∈ F, ∀ d : ι → Prop, read (exit r i d) t = some (b i) := by
  classical
  induction F using Finset.strongInductionOn with
  | _ F ih =>
    by_cases hF : F.Nonempty
    · let i := hr.min (↑F : Set ι) hF
      have hi : i ∈ F := hr.min_mem _ hF
      obtain ⟨t, ht, h⟩ := ih (F.erase i) (Finset.erase_ssubset hi)
      refine ⟨(.inr i, b i) :: t, ?_, ?_⟩
      · intro a ha
        rcases List.mem_cons.mp ha with rfl | ha
        · exact ⟨i, hi, rfl⟩
        obtain ⟨j, hj, rfl⟩ := ht a ha
        exact ⟨j, (Finset.mem_erase.mp hj).2, rfl⟩
      · intro j hj d
        by_cases he : j = i
        · subst j
          simp [read, exit]
        have hn : ¬r j i := hr.not_lt_min _ hj
        simp [read, exit, he, hn, h j (Finset.mem_erase.mpr ⟨he, hj⟩) d]
    · exact ⟨[], by simp, fun i hi ↦ (hF ⟨i, hi⟩).elim⟩

/-- Force a new bit on a natural number and realize any simultaneous compatible exit
requests. A single suffix works in all earlier generics satisfying the old decisions. -/
theorem simultaneous {r : ι → ι → Prop} (hr : WellFounded r)
    (s : Stem ι) (k : ℕ) (e : Bool) (b : ι → Bool) (F : Finset ι) :
    ∃ t : Stem ι, (∀ a ∈ t, a = (.inl k, e) ∨ ∃ i ∈ F, a = (.inr i, b i)) ∧
      (∀ d, read (natural k d) s = none → read (natural k d) (s ++ t) = some e) ∧
      ∀ i ∈ F, ∀ d, (∀ c, read (exit r i d) s = some c → c = b i) →
        read (exit r i d) (s ++ t) = some (b i) := by
  obtain ⟨t, ht, h⟩ := prescribe hr b F
  refine ⟨(.inl k, e) :: t, fun a ha ↦ (List.mem_cons.mp ha).imp_right (ht a), ?_, ?_⟩
  · intro d hd
    rw [read_append, hd]
    simp [read, natural]
  · intro i hi d hd
    rw [read_append, read, ite_eq_right (show ¬exit r i d (.inl k) from id), h i hi d]
    cases he : read (exit r i d) s with
    | none => rfl
    | some c => rw [hd c he]; rfl

end TopologyByExample.OpenProblems.Resolved.Dow.Split
