/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.Reduce

/-!
# Removing a leaf from a finite family of reduced words

For a longest word, the path from every other word ends with the
last letter of that word. This is the cancellation fact needed
for the positive kernel construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section


namespace TopologyByExample.Banach

universe u v w z

open FreeGroup

namespace FreeTree

variable {ι : Type u} {g h : FreeGroup ι} {p l : List (ι × Bool)} {a b : ι × Bool}

theorem reduced_inverse (hl : IsReduced l) : IsReduced (invRev l) := by
  classical
  rw [isReduced_iff_reduce_eq, reduce_invRev, hl.reduce_eq]

/-- Words starting in different directions diverge at the root. -/
theorem reduced_branch (h₁ : IsReduced (a :: p)) (h₂ : IsReduced (b :: l)) (hne : a ≠ b) :
    IsReduced (invRev (a :: p) ++ (b :: l)) := by
  refine List.IsChain.append (reduced_inverse h₁) h₂ ?_
  rcases a with ⟨i, c⟩
  rcases b with ⟨j, d⟩
  intro x hx y hy
  have hx' : x = (i, !c) := by simpa [invRev, eq_comm] using hx
  have hy' : y = (j, d) := by simpa [eq_comm] using hy
  subst x y
  simp only [ne_eq, Prod.mk.injEq] at hne
  change i = j → (!c) = d
  cases c <;> cases d <;> simp_all

variable [DecidableEq ι]

theorem reduced_terminal (hp : IsReduced (p ++ [a])) (hh : IsReduced l)
    (hlen : l.length ≤ p.length + 1) (hne : l ≠ p ++ [a]) :
    ((mk l)⁻¹ * mk (p ++ [a])).toWord = ((mk l)⁻¹ * mk p).toWord ++ [a] := by
  induction p generalizing l with
  | nil =>
    cases l with
    | nil => simp
    | cons b l =>
      obtain rfl : l = [] := by simpa using hlen
      have hba : b ≠ a := by simpa using hne
      rw [inv_mk, mul_mk, mul_mk, toWord_mk, toWord_mk]
      simp only [List.nil_append, List.append_nil]
      rw [(reduced_branch hh hp hba).reduce_eq, (reduced_inverse hh).reduce_eq]
  | cons b p ih =>
    cases l with
    | nil =>
      have h : IsReduced (b :: p) := List.IsChain.left_of_append hp
      rw [← one_eq_mk, inv_one, one_mul, one_mul, toWord_mk, toWord_mk, hp.reduce_eq, h.reduce_eq]
    | cons c l =>
      by_cases hcb : c = b
      · subst c
        have he (p : List (ι × Bool)) : mk (b :: p) = mk [b] * mk p := by
          rw [mul_mk]; rfl
        rw [List.cons_append, he l, he (p ++ [a]), he p, mul_inv_rev]
        simp only [mul_assoc, inv_mul_cancel_left]
        refine ih (List.IsChain.tail hp) (List.IsChain.tail hh) (by simpa using hlen) ?_
        exact fun h ↦ hne (by rw [h, List.cons_append])
      have h : IsReduced (b :: p) := List.IsChain.left_of_append hp
      have hr : IsReduced (invRev (c :: l) ++ (b :: p ++ [a])) := reduced_branch hh hp hcb
      rw [inv_mk, mul_mk, mul_mk, toWord_mk, toWord_mk,
        hr.reduce_eq, (reduced_branch hh h hcb).reduce_eq,
        List.append_assoc]

/-- Every other word of at most the same length approaches this word
through the vertex immediately preceding its last letter. -/
theorem terminal (hg : g.toWord = p ++ [a]) (hlen : h.toWord.length ≤ g.toWord.length)
    (hne : h ≠ g) :
    (h⁻¹ * g).toWord = (h⁻¹ * mk p).toWord ++ [a] := by
  have hp : IsReduced (p ++ [a]) := hg ▸ isReduced_toWord (x := g)
  have hs := reduced_terminal hp (isReduced_toWord (x := h))
    (by simpa [hg] using hlen) (fun h' ↦ hne (toWord_injective (h'.trans hg.symm)))
  rwa [← hg, mk_toWord, mk_toWord] at hs

end FreeTree

end TopologyByExample.Banach
