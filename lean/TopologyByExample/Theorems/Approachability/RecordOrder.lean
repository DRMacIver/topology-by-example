/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.AtLevel

/-!
# Reading comparisons at the top level

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Record

variable {L A : Type} [LinearOrder L] {f : Table L} {a : A → L}
    {v p r : List (A → Record L)} {x y : A → Record L}

theorem read_lex {T : Type} [LinearOrder T] {M : A → Frame T} {v p r : List (A → T)}
    (hp : p ⊆ v) (hr : r ⊆ v) :
    Reads M v (fun i ↦ List.Lex (· < ·) (values p i) (values r i)) := by
  induction p generalizing r with
  | nil =>
    cases r with
    | nil => simpa using read_const (M := M) (v := v) False
    | cons => simpa using read_const (M := M) (v := v) True
  | cons x p ih =>
    cases r with
    | nil => simpa using read_const (M := M) (v := v) False
    | cons y r =>
      obtain ⟨hx, hp⟩ := List.cons_subset.mp hp
      obtain ⟨hy, hr⟩ := List.cons_subset.mp hr
      exact ((read_lt hx hy).or ((read_eq hx hy).and (ih hp hr))).congr fun _ ↦
        Tuple.lex_head.symm

theorem read_shortlex {T : Type} [LinearOrder T] {M : A → Frame T} {v p r : List (A → T)}
    (hp : p ⊆ v) (hr : r ⊆ v) :
    Reads M v (fun i ↦ List.Shortlex (· < ·) (values p i) (values r i)) := by
  have h := read_const (M := M) (v := v) (p.length < r.length)
  have h' := read_const (M := M) (v := v) (p.length = r.length)
  exact (h.or (h'.and (read_lex hp hr))).congr fun _ ↦ by
    simp only [List.shortlex_def, values, List.length_map]

theorem AtLevel.comparison {k j : Tag} (hx : AtLevel a k p x) (hy : AtLevel a j r y)
    (i : A) :
    x i < y i ↔ k < j ∨ k = j ∧ List.Shortlex (· < ·) (values p i) (values r i) := by
  rw [lt_iff, hx.level, hy.level, hx.tag, hy.tag, hx.args, hy.args]
  have h := Tuple.map_lt_map (f := mark) (s := (x i).args) (t := (y i).args)
    (fun _ _ _ _ ↦ ⟨mark_lt_mark, mark_strict.injective.eq_iff⟩)
  rw [Tuple.lt_iff, Tuple.lt_iff] at h
  simp only [lt_self_iff_false, true_and, false_or, h]

theorem Described.lt (hx : Described a v x) (hy : Described a v y) :
    Reads (Before f a) v (fun i ↦ x i < y i) := by
  cases hx with
  | earlier hm hl =>
    cases hy with
    | earlier hn _ => exact read_lt hm hn
    | top _ hd => exact (read_const True).congr fun i ↦ iff_of_true trivial (hd.above i (hl i))
  | @top k p hp hd =>
    cases hy with
    | earlier _ hl =>
      exact (read_const False).congr fun i ↦ iff_of_false id (hd.above i (hl i)).not_gt
    | @top j r hr he =>
      have h := read_const (M := Before f a) (v := v) (k < j)
      exact (h.or ((read_const (k = j)).and (read_shortlex hp hr))).congr fun i ↦
        (hd.comparison he i).symm

theorem Described.eq (hx : Described a v x) (hy : Described a v y) :
    Reads (Before f a) v (fun i ↦ x i = y i) :=
  ((hx.lt hy).neg.and (hy.lt hx).neg).congr fun _ ↦ by
    rw [not_lt, not_lt, le_antisymm_iff, and_comm]

end TopologyByExample.Approachability
