/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.AtLevel

/-!
# Ordinal variables and the first tag

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Record Forcing

variable {L A : Type} [LinearOrder L] {f : Table L} {a : A → L}
    {v : List (A → Record L)} {x : A → Record L}

theorem syntax_mark_iff (t : Record L) :
    syntaxRel [t, base (naming.symm firstTag), t] ↔ ∃ a : L, t = mark a := by
  rw [syntax_iff, name, naming.symm.injective.eq_iff]
  constructor
  · intro h
    induction t using cases_record with
    | hb c => simp [points] at h
    | hm a k l hl =>
      have hc : mark a = make a k l hl := (List.cons.inj h.2).1
      exact ⟨_, hc.symm⟩
  · rintro ⟨i, rfl⟩
    exact ⟨rfl, rfl⟩

theorem read_marker (hx : x ∈ v) : Reads (Before f a) v (fun i ↦ ∃ b, x i = mark b) := by
  let c := naming.symm firstTag
  apply Reads.remove_name c (fun _ ↦ base_lt_mark _ _)
  let y : A → Record L := fun _ ↦ base c
  have hs : [x, y, x] ⊆ y :: v := by simp [hx]
  exact (read_rel (M := Before f a) 0 hs).congr fun i ↦ syntax_mark_iff (x i)

theorem read_markers {p : List (A → Record L)} (hp : p ⊆ v) :
    Reads (Before f a) v (fun i ↦ ∀ t ∈ values p i, ∃ b, t = mark b) := by
  induction p with
  | nil => simpa using read_const (M := Before f a) (v := v) True
  | cons x p ih =>
    obtain ⟨hx, hp⟩ := List.cons_subset.mp hp
    exact ((read_marker hx).and (ih hp)).congr fun _ ↦ by simp

variable [WellFoundedLT L]

theorem number_mem {o : Ordinal.{0}} {a : L} (h : o < number a) :
    ∃ b < a, number b = o := by
  obtain ⟨b, rfl⟩ := Ordinal.typein_surj (α := L) (· < ·)
    (h.trans (Ordinal.typein_lt_type (α := L) (· < ·) a))
  exact ⟨b, number_lt.mp h, rfl⟩

theorem read_ordinal_mem (hf : Complete f) (hx : x ∈ v) :
    Reads (Before f a) v (fun i ↦ (f (x i)).value ∈ (number (a i)).toZFSet) := by
  let R (i : A) (t : Record L) := (∃ b, t = mark b) ∧ (f (x i)).value = (f t).value
  have h : Reads (Before f a) v (fun i ↦ ∃ t < mark (a i), R i t) := by
    apply read_exists (R := R)
    intro B g u y e hy _
    exact (read_marker (f := f) (a := a ∘ g) hy).and (read_eq_val (e.mem hx) hy)
  apply h.congr
  intro i
  constructor
  · rintro ⟨t, ht, ⟨b, rfl⟩, he⟩
    rw [he, hf.value_mark, Ordinal.toZFSet_mem_toZFSet_iff]
    exact number_lt.mpr (mark_lt_mark.mp ht)
  · intro hy
    obtain ⟨o, ho, he⟩ := Ordinal.mem_toZFSet_iff.mp hy
    obtain ⟨b, hb, rfl⟩ := number_mem ho
    exact ⟨mark b, mark_lt_mark.mpr hb, ⟨b, rfl⟩, by rw [hf.value_mark]; exact he.symm⟩

end TopologyByExample.Approachability
