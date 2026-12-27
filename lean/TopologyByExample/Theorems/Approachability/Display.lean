/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Query

/-!
# Defining relations in a finite context

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

variable {T A B : Type}

namespace Expr

/-- The values of the finitely many variables in a context. -/
def values (v : List (A → T)) (a : A) : List T := v.map (· a)

@[simp] theorem values_nil (a : A) : values ([] : List (A → T)) a = [] := rfl

@[simp] theorem values_cons (x : A → T) (v : List (A → T)) (a : A) :
    values (x :: v) a = x a :: values v a := rfl

@[simp] theorem values_append (u v : List (A → T)) (a : A) :
    values (u ++ v) a = values u a ++ values v a := List.map_append

@[simp] theorem values_map (v : List (A → T)) (f : B → A) (b : B) :
    values (v.map (· ∘ f)) b = values v (f b) := by simp [values, Function.comp_def]

theorem reindex {u v : List (A → T)} (h : u ⊆ v) :
    ∃ l, ∀ a, select l (values v a) = values u a := by
  suffices ∃ l, select l v = u by
    obtain ⟨l, hl⟩ := this
    exact ⟨l, fun a ↦ by rw [values, select_map, hl]; rfl⟩
  induction u with
  | nil => exact ⟨[], rfl⟩
  | cons x u ih =>
    obtain ⟨i, hi⟩ := List.mem_iff_getElem?.mp (h List.mem_cons_self)
    obtain ⟨l, hl⟩ := ih (fun _ hx ↦ h (List.mem_cons_of_mem x hx))
    exact ⟨i :: l, by simp only [select, List.filterMap_cons, hi]; exact congrArg (x :: ·) hl⟩

/-- The predicate can be read from this context by one query. -/
def Reads [LinearOrder T] (M : A → Frame T) (v : List (A → T)) (P : A → Prop) : Prop :=
  ∃ q : Query, ∀ a, q.eval (M a) (values v a) ↔ P a

variable [LinearOrder T] {M : A → Frame T} {u v : List (A → T)} {P Q : A → Prop}

theorem Reads.congr (h : Reads M v P) (e : ∀ a, P a ↔ Q a) : Reads M v Q :=
  (funext fun a ↦ propext (e a)) ▸ h

theorem Reads.mono (h : Reads M u P) (hs : u ⊆ v) : Reads M v P := by
  obtain ⟨l, hl⟩ := reindex hs
  obtain ⟨q, hq⟩ := h
  exact ⟨.subst l q, fun a ↦ by rw [Query.eval, hl, hq]⟩

theorem Reads.comp (h : Reads M v P) (f : B → A) : Reads (M ∘ f) (v.map (· ∘ f)) (P ∘ f) := by
  obtain ⟨q, hq⟩ := h
  exact ⟨q, fun b ↦ by rw [values_map]; exact hq _⟩

theorem read_query (q : Query) (h : u ⊆ v) :
    Reads M v (fun a ↦ q.eval (M a) (values u a)) := Reads.mono ⟨q, fun _ ↦ Iff.rfl⟩ h

theorem read_rel (i : ℕ) (h : u ⊆ v) : Reads M v (fun a ↦ (M a).rel i (values u a)) :=
  (read_query (.relation i) h).congr fun _ ↦ by rw [Query.eval]

theorem read_lt {x y : A → T} (hx : x ∈ v) (hy : y ∈ v) :
    Reads M v (fun a ↦ x a < y a) :=
  (read_query (M := M) (u := [x, y]) .less (by simp [hx, hy])).congr fun _ ↦ by simp

theorem read_eq {x y : A → T} (hx : x ∈ v) (hy : y ∈ v) :
    Reads M v (fun a ↦ x a = y a) :=
  (read_query (M := M) (u := [x, y]) .equal (by simp [hx, hy])).congr fun _ ↦ by simp

end Expr

end TopologyByExample.Approachability
