/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Connectives
public import Mathlib.Data.List.OfFn

/-!
# Quantifying over assignments of a prescribed length

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

namespace Expr

variable {T A B : Type} {s : Set T} {v : List (A → T)} {u : List (B → T)}

/-- Extract the coordinate functions of a variable tuple. -/
theorem coordinates {f : A → List T} {n : ℕ} (h : ∀ a, (f a).length = n) :
    ∃ v : List (A → T), v.length = n ∧ ∀ a, values v a = f a := by
  let v := List.ofFn fun i : Fin n ↦ fun a ↦ (f a)[i.val]'(by rw [h]; exact i.isLt)
  refine ⟨v, by simp [v], fun a ↦ ?_⟩
  apply List.ext_getElem
  · simp [values, v, h]
  intro i h₁ h₂
  simp [values, v]

/-- Reindex the old variables along a map between assignments. -/
def Extends (v : List (A → T)) (f : B → A) (u : List (B → T)) : Prop :=
  v.map (· ∘ f) ⊆ u

theorem Extends.mem {f : B → A} (h : Extends v f u) {x : A → T} (hx : x ∈ v) :
    x ∘ f ∈ u := h (List.mem_map.mpr ⟨_, hx, rfl⟩)

theorem Extends.sub {f : B → A} (h : Extends v f u) {w : List (A → T)} (hw : w ⊆ v) :
    w.map (· ∘ f) ⊆ u := by
  rintro _ hx
  obtain ⟨x, hm, rfl⟩ := List.mem_map.mp hx
  exact h.mem (hw hm)

variable [LinearOrder T] {M : A → Frame T} {P : A → Prop}

theorem Reads.lift (h : Reads M v P) {f : B → A} (he : Extends v f u) :
    Reads (M ∘ f) u (P ∘ f) := (h.comp f).mono he

/-- An existential block of n variables. -/
def block (q : Query) : ℕ → Query
  | 0 => q
  | n + 1 => block (.ex q) n

theorem eval_block {M : Frame T} (n : ℕ) (q : Query) (l : List T) :
    (block q n).eval M l ↔
      ∃ w : List T, w.length = n ∧ Inside M.carrier w ∧ q.eval M (w ++ l) := by
  induction n generalizing q with
  | zero => simp [block]
  | succ n ih =>
    rw [block, ih]
    constructor
    · rintro ⟨w, hw, hi, hp⟩
      rw [Query.eval] at hp
      obtain ⟨x, hx, hh⟩ := hp
      exact ⟨x :: w, by simp [hw], inside_cons.mpr ⟨hx, hi⟩, hh⟩
    · rintro ⟨_ | ⟨x, w⟩, hw, hi, hp⟩
      · simp at hw
      refine ⟨w, Nat.succ.inj hw, (inside_cons.mp hi).2, ?_⟩
      rw [Query.eval]
      exact ⟨x, (inside_cons.mp hi).1, hp⟩

/-- Quantify over all tuples of a given finite length. The hypothesis allows
the existing context to be enlarged arbitrarily. -/
theorem read_exs (n : ℕ) {R : A → List T → Prop}
    (h : ∀ {B : Type} (f : B → A) (u w : List (B → T)), Extends v f u → w ⊆ u →
      w.length = n → (∀ b, Inside (M (f b)).carrier (values w b)) →
        Reads (M ∘ f) u (fun b ↦ R (f b) (values w b))) :
    Reads M v (fun a ↦ ∃ w : List T, w.length = n ∧ Inside (M a).carrier w ∧ R a w) := by
  let B := (a : A) × {l : List T // l.length = n ∧ Inside (M a).carrier l}
  let f : B → A := Sigma.fst
  obtain ⟨w, hw, he⟩ := coordinates (f := fun b : B ↦ b.2.val) (fun b ↦ b.2.property.1)
  obtain ⟨q, hq⟩ := h f (w ++ v.map (· ∘ f)) w (by simp [Extends]) (by simp)
    hw (fun b ↦ by rw [he]; exact b.2.property.2)
  refine ⟨block q n, fun a ↦ ?_⟩
  rw [eval_block]
  exact exists_congr fun l ↦ and_congr_right fun hl ↦ and_congr_right fun hi ↦ by
    simpa only [values_append, he, values_map, Function.comp_apply, f] using hq ⟨a, l, hl, hi⟩

end Expr

end TopologyByExample.Approachability
