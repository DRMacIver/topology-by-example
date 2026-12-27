/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.LpPermutation
public import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Involutive shifts on the tree of finite words

At each word not starting with the letter i, exchange the word with
its extension by i on the left. This defines a permutation of order two,
hence an orthogonal involution of the real Hilbert space on the words.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.Banach.TreeShears

/-- The real Hilbert space on the tree of words. -/
abbrev H : Type := lp (fun _ : List ℕ ↦ ℝ) 2

/-- The unit vector at a vertex. -/
def e (t : List ℕ) : H := lp.single 2 t 1

/-- Exchange a word with its left extension when the first letter changes. -/
def turn (i : ℕ) : List ℕ → List ℕ
  | [] => [i]
  | j :: l => if j = i then (if l.head? = some i then j :: l else l) else i :: j :: l

theorem turn_prefix {i : ℕ} {t : List ℕ} (h : t.head? ≠ some i) :
    turn i t = i :: t := by
  cases t with
  | nil => rfl
  | cons j l => simp at h; simp [turn, h]

theorem turn_singleton (i : ℕ) : turn i [i] = [] := by simp [turn]

theorem turn_turn (i : ℕ) (t : List ℕ) : turn i (turn i t) = t := by
  by_cases h : t.head? = some i
  · cases t with
    | nil => simp at h
    | cons j l =>
      simp only [List.head?_cons, Option.some.injEq] at h
      subst j
      by_cases ht : l.head? = some i
      · simp [turn, ht]
      · have hu : turn i (i :: l) = l := by simp [turn, ht]
        rw [hu, turn_prefix ht]
  · rw [turn_prefix h, turn]
    simp [h]

/-- The involution on vertices as a permutation. -/
def perm (i : ℕ) : Equiv.Perm (List ℕ) :=
  ⟨turn i, turn i, turn_turn i, turn_turn i⟩

/-- The associated orthogonal involution. -/
def shift (i : ℕ) : H ≃ₗᵢ[ℝ] H := lpReindex (by simp) (perm i)

theorem shift_apply (i : ℕ) (x : H) (t : List ℕ) : shift i x t = x (turn i t) := rfl

theorem shift_shift (i : ℕ) (x : H) : shift i (shift i x) = x := by
  ext t
  rw [shift_apply, shift_apply, turn_turn]

theorem shift_e (i : ℕ) (t : List ℕ) : shift i (e t) = e (turn i t) := by
  ext u
  have h : turn i u = t ↔ u = turn i t := (perm i).eq_symm_apply.symm
  simp only [shift_apply, e, lp.single_apply, Pi.single_apply, h]

theorem norm_e (t : List ℕ) : ‖e t‖ = 1 := by
  rw [e, lp.norm_single (by simp), norm_one]

theorem norm_sum_e_sq (n : ℕ) : ‖∑ i ∈ Finset.range n, e [i]‖ ^ 2 = (n : ℝ) := by
  let f : ℕ → List ℕ := fun i ↦ [i]
  have hf : Function.Injective f := fun _ _ h ↦ by simpa [f] using h
  have hs := lp.norm_sum_single (E := fun _ : List ℕ ↦ ℝ) (p := 2) (by simp)
    (fun _ ↦ 1) ((Finset.range n).image f)
  rw [Finset.sum_image hf.injOn, Finset.sum_image hf.injOn] at hs
  simpa [e, f] using hs

end TopologyByExample.Banach.TreeShears
