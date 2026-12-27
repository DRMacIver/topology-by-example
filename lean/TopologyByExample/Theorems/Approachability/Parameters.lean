/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Syntax
public import TopologyByExample.Theorems.Approachability.Assignments

/-!
# Replacing parameters by their ordinal coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {L A : Type} [LinearOrder L] {M : Frame (Record L)}

/-- The first atomic predicate gives the syntax of a record. -/
structure Describes (M : Frame (Record L)) : Prop where
  rel : M.rel 0 = Record.syntaxRel
  label : M.label = Record.base
  mem : ∀ c, M.label c ∈ M.carrier

theorem Describes.single (h : Describes M) {v : List (A → Record L)} {x : A → Record L}
    (hx : x ∈ v) (p : Record L) {l : List (A → Record L)} (hl : l ⊆ v)
    (he : ∀ a, values l a = p.points) : Reads (fun _ ↦ M) v (fun a ↦ x a = p) := by
  let B := (_ : A) × M.carrier
  let y (b : B) := b.2.val
  let f : B → A := Sigma.fst
  let u := push (fun _ ↦ M) v
  have hf : Extends v f u := by simp [Extends, u, f, push]
  have hy : y ∈ u := List.mem_cons_self
  have hs : (x ∘ f) :: y :: l.map (· ∘ f) ⊆ u :=
    List.cons_subset.mpr ⟨hf.mem hx, List.cons_subset.mpr ⟨hy, hf.sub hl⟩⟩
  have hn := (read_name (M := fun _ ↦ M) hy p.name).and (read_rel 0 hs)
  have hr := read_ex (M := fun _ ↦ M) (v := v) (R := fun a z ↦ z.val = M.label p.name ∧
    M.rel 0 (x a :: z.val :: p.points)) (hn.congr fun b ↦ by simp [he, y, f])
  apply hr.congr
  intro a
  constructor
  · rintro ⟨z, hz, hr⟩
    rw [hz, h.label, h.rel, Record.syntax_iff] at hr
    exact Record.points_ext hr.1 hr.2
  · intro e
    exact ⟨⟨_, h.mem p.name⟩, rfl, by simp [e, h.label, h.rel]⟩

theorem Describes.list (h : Describes M) {v u : List (A → Record L)}
    (hu : u ⊆ v) (p : List (Record L)) (hn : u.length = p.length)
    {l : List (A → Record L)} (hl : l ⊆ v) (he : ∀ a, values l a = p.flatMap Record.points) :
    Reads (fun _ ↦ M) v (fun a ↦ values u a = p) := by
  induction p generalizing u l with
  | nil =>
    simp only [List.length_nil, List.length_eq_zero_iff] at hn
    subst u
    simpa using (read_const (M := fun _ ↦ M) (v := v) True)
  | cons x p ih =>
    cases u with
    | nil => simp at hn
    | cons y u =>
      let n := x.points.length
      have ht : ∀ a, values (l.take n) a = x.points := by
        intro a
        rw [values, List.map_take, ← values, he, List.flatMap_cons]
        exact List.take_left
      have hd : ∀ a, values (l.drop n) a = p.flatMap Record.points := by
        intro a
        rw [values, List.map_drop, ← values, he, List.flatMap_cons]
        exact List.drop_left
      have hy := h.single (hu List.mem_cons_self) x
        (fun _ hx ↦ hl (List.mem_of_mem_take hx)) ht
      have hh := ih (List.cons_subset.mp hu).2 (Nat.succ.inj hn)
        (fun _ hx ↦ hl (List.mem_of_mem_drop hx)) hd
      exact (hy.and hh).congr fun _ ↦ by simp

end TopologyByExample.Approachability
