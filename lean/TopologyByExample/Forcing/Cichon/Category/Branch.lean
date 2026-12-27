/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Growth
public import TopologyByExample.Forcing.Cichon.Category.Tables

/-!
# Following a sequence of predicted tables

Read the table on the current stem, accepting only extensions whose code
fits in the next budget. This keeps the construction defined even if many
guesses are inaccurate. At each coordinate use the first stem which reaches
it, with zero as the default if no stem does.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory

open Point

/-- Accept a proposed extension when it fits the next budget. -/
def advance (s : Word) (m z : ℕ) : Word :=
  let t := lookup z (pack s)
  if s <+: t ∧ pack t < m then t else s

/-- Stems chosen using the budgets from f and tables from u. -/
def history (f u : ℕ → ℕ) : ℕ → Word
  | 0 => []
  | n + 1 => advance (history f u n) (capacity f (n + 1)) (u n)

theorem history_prefix (f u : ℕ → ℕ) {i j : ℕ} (h : i ≤ j) :
    history f u i <+: history f u j := by
  induction j, h using Nat.le_induction with
  | base => exact List.prefix_refl _
  | succ j _ ih =>
    rw [history]
    unfold advance
    dsimp only
    split
    next h => exact ih.trans h.1
    exact ih

theorem history_lt (f u : ℕ → ℕ) (n : ℕ) : pack (history f u n) < capacity f n := by
  induction n with
  | zero => rw [history, capacity]; omega
  | succ n ih =>
    rw [history]
    unfold advance
    dsimp only
    split
    next h => exact h.2
    exact ih.trans (capacity_mono f (Nat.lt_succ_self n))

/-- A Baire real extending every chosen stem. -/
def branch (f u : ℕ → ℕ) (i : ℕ) : ℕ :=
  (history f u (first (fun n => i < (history f u n).length))).getD i 0

theorem begins_history (f u : ℕ → ℕ) (n : ℕ) :
    Begins (branch f u) (history f u n) := by
  intro i hi
  let p (m : ℕ) := i < (history f u m).length
  have hn : p n := hi
  have hle := first_le (p := p) hn
  have hlt := first_spec (p := p) ⟨_, hn⟩
  unfold branch
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt, Option.getD_some]
  exact (history_prefix f u hle).getElem hlt

theorem enters {c : Code} (hc : c.Dense) (f u : ℕ → ℕ) (n : ℕ)
    (hcost : c.cost (capacity f n) ≤ capacity f (n + 1))
    (hu : u n = c.table (capacity f n)) :
    c (capacity f n) (history f u (n + 1)) := by
  obtain ⟨hp, h, ht⟩ := Code.table_spec hc (history_lt f u n)
  rw [history, hu]
  unfold advance
  dsimp only
  rw [ite_eq_left ⟨hp, ht.trans_le hcost⟩]
  exact h

variable {B : Type u} [CompleteBooleanAlgebra B] {f u : Point B → ℕ → ℕ}

theorem readable_history (hf : ∀ n, Readable (fun w => f w n))
    (hu : ∀ n, Readable (fun w => u w n)) (n : ℕ) :
    Readable (fun w => history (f w) (u w) n) := by
  induction n with
  | zero => simp only [history]; exact Readable.const _
  | succ n ih =>
    simp only [history]
    exact (ih.pair (readable_capacity hf (n + 1))).map₂ (hu n) fun p => advance p.1 p.2

theorem readable_branch (hf : ∀ n, Readable (fun w => f w n))
    (hu : ∀ n, Readable (fun w => u w n)) (i : ℕ) :
    Readable (fun w => branch (f w) (u w) i) := by
  have hi : Readable (fun w => first (fun n => i < (history (f w) (u w) n).length)) :=
    Readable.first fun n => (readable_history hf hu n).test fun s => i < s.length
  exact hi.bind (fun n w => (history (f w) (u w) n).getD i 0)
    (fun n => (readable_history hf hu n).map fun s => s.getD i 0)

end TopologyByExample.Forcing.BooleanCategory
