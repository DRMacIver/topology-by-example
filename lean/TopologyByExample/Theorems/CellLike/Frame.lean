/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PathBasis
public import TopologyByExample.Theorems.CellLike.Projective

/-!
# The mod two cohomology of Eilenberg–Mac Lane spaces

The polynomial generators on the space of degree-n cocycles are
iterated squares of its fundamental class. Their powers of two form
a simple generating system, used to pass to degree n+1 by transgression.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Space

variable {I : Type} {n : ℕ}

/-- Evaluation of words on the universal class. -/
abbrev evaluate (n : ℕ) (w : I → List ℕ) := (single n).words (fun _ ↦ ()) w

theorem evaluate_degree (n : ℕ) (w : I → List ℕ) (i : I) :
    (evaluate n w).deg i = Iterated.degree n (w i) := rfl

theorem evaluate_value (n : ℕ) (w : I → List ℕ) (i : I) :
    (evaluate n w).val i = Iterated.eval (w i) (fundamental n) := rfl

theorem next_basis (hn : 0 < n) (w : I → List ℕ)
    (hw : ∀ i, Iterated.Valid n (w i))
    (hf : (evaluate n w).LocallyFinite) (hb : (evaluate n w).simple.Basis) :
    (evaluate (n + 1) (fun i ↦ Iterated.shift (w i))).powers.Basis :=
  Classifier.path_basis (g := fun _ : Unit ↦ n) (fun _ ↦ hn) (fun _ ↦ ()) w hw hf hb

/-- A finite-type system of words yielding polynomial generators. -/
structure Frame (n : ℕ) where
  /-- Indices of the generators. -/
  Index : Type
  /-- The words in lower squares. -/
  word : Index → List ℕ
  positive : 0 < n
  valid : ∀ i, Iterated.Valid n (word i)
  empty : ∃ i, word i = []
  finite : (evaluate n word).LocallyFinite
  basis : (evaluate n word).powers.Basis

namespace Frame

variable (A : Frame n)

/-- Evaluated polynomial generators. -/
abbrev poly := evaluate n A.word

theorem degree_pos (i : A.Index) : 0 < A.poly.deg i :=
  A.positive.trans_le (A.valid i).lower

/-- The words indexing the simple generators. -/
def simpleWord (z : ℕ × A.Index) := Iterated.dyadic z.1 (A.word z.2)

/-- Evaluated simple generators. -/
abbrev simple := evaluate n A.simpleWord

theorem simple_eq : A.simple = A.poly.dyadic :=
  (Family.words_dyadic (single n) (fun _ ↦ ()) A.word).symm

theorem simple_valid (z : ℕ × A.Index) : Iterated.Valid n (A.simpleWord z) :=
  (A.valid z.2).dyadic_word z.1

theorem simple_pos (z : ℕ × A.Index) : 0 < A.simple.deg z :=
  A.positive.trans_le (A.simple_valid z).lower

theorem simple_finite : A.simple.LocallyFinite := by
  rw [A.simple_eq]
  exact A.poly.dyadic_finite A.finite A.degree_pos

theorem simple_basis : A.simple.simple.Basis := by
  rw [A.simple_eq]
  exact A.poly.dyadic_basis A.basis

/-- The base case supplied by the universal double cover. -/
def first : Frame 1 where
  Index := Unit
  word _ := []
  positive := Nat.one_pos
  valid _ := trivial
  empty := ⟨(), rfl⟩
  finite _ := inferInstance
  basis := projective_basis

/-- The path comparison supplies the next system. -/
def next : Frame (n + 1) where
  Index := ℕ × A.Index
  word i := Iterated.shift (A.simpleWord i)
  positive := Nat.succ_pos _
  valid i := (A.simple_valid i).shifted
  empty := by
    obtain ⟨i, hi⟩ := A.empty
    exact ⟨(0, i), by simp [simpleWord, Iterated.dyadic, hi, Iterated.shift]⟩
  finite := A.simple_finite.next fun i ↦ (A.simple_valid i).degree_shift
  basis := next_basis A.positive _ A.simple_valid A.simple_finite A.simple_basis

end Frame

/-- Polynomial systems in every positive degree. -/
def frame : ∀ n, Frame (n + 1)
  | 0 => Frame.first
  | n + 1 => (frame n).next

theorem polynomial (n : ℕ) : (frame n).poly.powers.Basis := (frame n).basis

theorem simple (n : ℕ) : (frame n).simple.simple.Basis := (frame n).simple_basis

end Space

end TopologyByExample.CellLike
