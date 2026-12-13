/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Base

/-!
# Ordered simplices and mod-two cochains

We keep the order of the vertices. Repetitions of a simplex in a chain cancel in pairs
when evaluated on a cochain.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {α : Type}

/-- Delete one vertex in all possible ways. -/
def faces : List α → List (List α)
  | [] => []
  | x :: l => l :: (faces l).map (List.cons x)

/-- Pair an ordered chain with a cochain, modulo two. -/
def pair (c : List (List α)) (h : List α → ZMod 2) : ZMod 2 := (c.map h).sum

/-- The coboundary, including the augmentation in degree zero. -/
def cob (h : List α → ZMod 2) (l : List α) : ZMod 2 := pair (faces l) h

/-- Pairing is additive in the cochain. -/
theorem pair_plus (c : List (List α)) (h g : List α → ZMod 2) :
    pair c (fun l ↦ h l + g l) = pair c h + pair c g := List.sum_map_add

/-- Concatenation adds the values of chains. -/
theorem pair_append (c d : List (List α)) (h : List α → ZMod 2) :
    pair (c ++ d) h = pair c h + pair d h := by simp [pair]

/-- Evaluate a concatenated family of chains one member at a time. -/
theorem pair_flat {β : Type} (c : List β) (g : β → List (List α)) (h : List α → ZMod 2) :
    pair (c.flatMap g) h = (c.map (fun l ↦ pair (g l) h)).sum := by
  induction c with
  | nil => rfl
  | cons a c ih => simp [pair_append, ih]

/-- A map of simplices can be applied before evaluating a cochain. -/
theorem pair_map {β : Type} (c : List (List β)) (f : List β → List α)
    (h : List α → ZMod 2) : pair (c.map f) h = pair c (fun l ↦ h (f l)) := by
  simp [pair, Function.comp_def]

/-- Split the boundary according to whether the first vertex was deleted. -/
theorem cob_head (h : List α → ZMod 2) (x : α) (l : List α) :
    cob h (x :: l) = h l + cob (fun t ↦ h (x :: t)) l := by
  simp [cob, pair, faces, Function.comp_def]

/-- The coboundary operator is additive. -/
theorem cob_plus (h g : List α → ZMod 2) (l : List α) :
    cob (fun t ↦ h t + g t) l = cob h l + cob g l := pair_plus _ _ _

/-- Coboundaries commute with pullback along a vertex map. -/
theorem cob_map (h : List α → ZMod 2) (f : α → α) (l : List α) :
    cob h (l.map f) = cob (fun t ↦ h (t.map f)) l := by
  induction l generalizing h with
  | nil => rfl
  | cons x l ih => rw [List.map_cons, cob_head, cob_head, ih]; rfl

/-- Number of axes traversed in each sphere factor. -/
abbrev Degree (n : ℕ) := Fin n → ℕ

/-- Lower one entry of a multi-index by one. -/
def dec {n : ℕ} (I : Degree n) (j : Fin n) : Degree n :=
  fun i ↦ if i = j then I i - 1 else I i

/-- A family of chains with the product-of-hemispheres boundary formula. -/
structure ChainSystem (n : ℕ) where
  /-- The ordered simplices assigned to each multi-index. -/
  chain : Degree n → List (List (Block n))
  /-- The zero-dimensional chain consists of one vertex. -/
  base : ∃ x, chain 0 = [[x]]
  /-- Pairing a coboundary with a positive-dimensional cell gives a sum over
  the two hemispheres in each active factor. -/
  boundary : ∀ I : Degree n, (∀ j, I j ≤ 2 ^ j.val) → I ≠ 0 →
    ∀ h : List (Block n) → ZMod 2,
      pair (chain I) (cob h) = ∑ j : Fin n,
        if 0 < I j then pair (chain (dec I j)) h +
          pair (chain (dec I j)) (fun l ↦ h (l.map (flip j))) else 0

end TopologyByExample.OpenProblems.Solutions.CantorOrbit
