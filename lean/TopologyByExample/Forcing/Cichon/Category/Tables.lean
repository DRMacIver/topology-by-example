/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Search
public import TopologyByExample.Forcing.Cichon.Category.Words

/-!
# Tables of extensions for dense sets of words

A finite table gives, for each stem of index below m, an extension
entering the m-th dense set. Its cost is bounded uniformly on initial
segments by a monotone function. Both the table and the cost can be
computed from Boolean names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory

open Point

/-- Read one row of a coded finite table. -/
def lookup (z i : ℕ) : Word := (unpack (List Word) z).getD i []

namespace Code

/-- An extension of the word of index i chosen from the m-th dense set. -/
def answer (c : Code) (m i : ℕ) : Word :=
  select fun t => unpack Word i <+: t ∧ c m t

theorem answer_spec {c : Code} (hc : c.Dense) (m i : ℕ) :
    unpack Word i <+: c.answer m i ∧ c m (c.answer m i) :=
  select_spec (hc m (unpack Word i))

/-- Code of the finite table for all input words of index less than m. -/
def table (c : Code) (m : ℕ) : ℕ :=
  pack (List.ofFn fun i : Fin m => c.answer m i)

theorem lookup_table (c : Code) {m i : ℕ} (h : i < m) :
    lookup (c.table m) i = c.answer m i := by
  unfold lookup table
  rw [unpack_pack, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (by simpa using h)]
  simp only [List.getElem_ofFn, Option.getD_some]

/-- A bound on the output indices of one table. -/
def tableCost (c : Code) (k : ℕ) : ℕ :=
  (Finset.range k).sup fun i => pack (c.answer k i) + 1

/-- A monotone bound on the indices returned by tables up to and including stage m. -/
def cost (c : Code) (m : ℕ) : ℕ :=
  (Finset.range (m + 1)).sup c.tableCost

theorem cost_mono (c : Code) : Monotone c.cost := by
  intro m n h
  exact Finset.sup_le fun k hk =>
    Finset.le_sup (f := c.tableCost) ((Finset.range_mono (Nat.succ_le_succ h)) hk)

theorem answer_lt (c : Code) {m i : ℕ} (h : i < m) : pack (c.answer m i) < c.cost m := by
  refine Nat.lt_of_succ_le ?_
  exact le_trans (Finset.le_sup (f := fun i => pack (c.answer m i) + 1)
    (Finset.mem_range.mpr h))
    (Finset.le_sup (f := c.tableCost) (Finset.mem_range.mpr (Nat.lt_succ_self m)))

theorem table_spec {c : Code} (hc : c.Dense) {s : Word} {m : ℕ} (h : pack s < m) :
    s <+: lookup (c.table m) (pack s) ∧ c m (lookup (c.table m) (pack s)) ∧
      pack (lookup (c.table m) (pack s)) < c.cost m := by
  rw [lookup_table c h]
  have h' := answer_spec hc m (pack s)
  rw [unpack_pack] at h'
  exact ⟨h'.1, h'.2, c.answer_lt h⟩

variable {B : Type u} [CompleteBooleanAlgebra B] {c : Point B → Code}

theorem Named.answer (h : Named c) (m i : ℕ) :
    Readable (fun w => (c w).answer m i) :=
  readable_select (p := fun w t => unpack Word i <+: t ∧ c w m t)
    fun t => (Represented.const _).conj (h m t)

theorem Named.table (h : Named c) (m : ℕ) :
    Readable (fun w => (c w).table m) := by
  have hr : Readable (fun w => fun i : Fin m => (c w).answer m i) :=
    Readable.function fun i => h.answer m i
  exact hr.map fun f => pack (List.ofFn f)

theorem Named.cost (h : Named c) (m : ℕ) :
    Readable (fun w => (c w).cost m) :=
  readable_sup (f := fun w k => (Finset.range k).sup fun i => pack ((c w).answer k i) + 1)
    (fun k => readable_sup (f := fun w i => pack ((c w).answer k i) + 1)
      (fun i => (h.answer k i).map fun x => pack x + 1) _) _

end Code

end TopologyByExample.Forcing.BooleanCategory
