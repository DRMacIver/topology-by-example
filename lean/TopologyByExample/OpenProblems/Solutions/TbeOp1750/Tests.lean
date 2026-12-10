/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Algebra.BigOperators.Fin

/-!
# Finite tests of binary Bernoulli streams

A finite binary decision tree reads one bit at a time. Its recursive Bernoulli mass agrees
with the finite sums in the catalogue and depends only on the accepted clopen set.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

/-- An infinite binary stream. -/
abbrev Stream := ℕ → Bool

/-- A finite word of length n. -/
abbrev Word (n : ℕ) := Fin n → Bool

/-- The initial word of a stream. -/
def initial (n : ℕ) (x : Stream) : Word n := fun i ↦ x i.val

/-- Pad a finite word with false bits. -/
def extend {n : ℕ} (w : Word n) (i : ℕ) : Bool := if hi : i < n then w ⟨i, hi⟩ else false

/-- Extending a word recovers that word as its initial segment. -/
@[simp] theorem prefix_extend {n : ℕ} (w : Word n) : initial n (extend w) = w := by
  funext i
  simp [initial, extend, i.isLt]

/-- Adjoin a first bit to a stream. -/
def cons (b : Bool) (x : Stream) : Stream
  | 0 => b
  | n + 1 => x n

/-- Drop the first bit of a stream. -/
def tail (x : Stream) : Stream := fun i ↦ x (i + 1)

/-- Recover a stream from its head and tail. -/
@[simp] theorem cons_head_tail (x : Stream) : cons (x 0) (tail x) = x :=
  funext fun n ↦ by cases n <;> rfl

/-- Drop an adjoined first bit. -/
@[simp] theorem tail_cons (b : Bool) (x : Stream) : tail (cons b x) = x := rfl

/-- A finite test of successive bits. -/
inductive Test where
  /-- A leaf, accepting or rejecting independently of the unread bits. -/
  | leaf (b : Bool)
  /-- Branch to the left on false and to the right on true. -/
  | fork (left right : Test)

namespace Test

/-- Whether a stream passes a test. -/
def run : Test → Stream → Bool
  | leaf b, _ => b
  | fork l h, x => if x 0 then h.run (tail x) else l.run (tail x)

/-- The probability of passing a test. -/
def mass (r : ℝ) : Test → ℝ
  | leaf b => if b then 1 else 0
  | fork l h => (1 - r) * l.mass r + r * h.mass r

/-- The maximum number of bits a test reads. -/
def depth : Test → ℕ
  | leaf _ => 0
  | fork l h => max l.depth h.depth + 1

/-- Residual test after supplying a bit. -/
def branch : Test → Bool → Test
  | leaf b, _ => leaf b
  | fork l h, b => if b then h else l

/-- Branching reads exactly the supplied bit. -/
theorem run_branch (t : Test) (b : Bool) (x : Stream) :
    (t.branch b).run x = t.run (cons b x) := by cases t <;> cases b <;> rfl

/-- Split the test mass on the first bit, also valid at a leaf. -/
theorem mass_branch (r : ℝ) (t : Test) :
    t.mass r = (1 - r) * (t.branch false).mass r + r * (t.branch true).mass r := by
  cases t with
  | leaf b => cases b <;> simp [mass, branch]
  | fork => rfl

private theorem mass_const (r : ℝ) (t : Test) (b : Bool) (h : ∀ x, t.run x = b) :
    t.mass r = (leaf b).mass r := by
  induction t with
  | leaf c => rw [show c = b from h (fun _ ↦ false)]
  | fork l u il iu =>
    have hl x := h (cons false x)
    have hu x := h (cons true x)
    change (1 - r) * l.mass r + r * u.mass r = _
    rw [il hl, iu hu]
    ring

/-- Tests accepting the same streams have the same Bernoulli mass. -/
theorem mass_congr {t v : Test} (r : ℝ) (h : ∀ x, t.run x = v.run x) :
    t.mass r = v.mass r := by
  induction t generalizing v with
  | leaf b => exact (mass_const r v b fun x ↦ (h x).symm).symm
  | fork l u il iu =>
    rw [mass, mass_branch r v]
    congr 1
    · rw [il (v := v.branch false) fun x ↦ by rw [run_branch]; exact h (cons false x)]
    · rw [iu (v := v.branch true) fun x ↦ by rw [run_branch]; exact h (cons true x)]

/-- A test depends only on its first depth-many coordinates. -/
theorem determined (t : Test) {x y : Stream} (h : ∀ i < t.depth, x i = y i) :
    t.run x = t.run y := by
  induction t generalizing x y with
  | leaf => rfl
  | fork l u il iu =>
    rw [run, run, h 0 (Nat.zero_lt_succ _)]
    split
    · exact iu fun i hi ↦ h (i + 1) (Nat.succ_lt_succ (lt_of_lt_of_le hi (le_max_right ..)))
    · exact il fun i hi ↦ h (i + 1) (Nat.succ_lt_succ (lt_of_lt_of_le hi (le_max_left ..)))

/-- A test on a fixed finite word length which accepts exactly the indicated words. -/
def fromWords : (n : ℕ) → Finset (Word n) → Test
  | 0, E => leaf (decide ((fun i : Fin 0 ↦ i.elim0) ∈ E))
  | n + 1, E => fork (fromWords n (Finset.univ.filter fun w ↦ Fin.cons false w ∈ E))
      (fromWords n (Finset.univ.filter fun w ↦ Fin.cons true w ∈ E))

/-- Evaluation of a fixed-length test. -/
theorem run_fromWords (n : ℕ) (E : Finset (Word n)) (x : Stream) :
    (fromWords n E).run x = true ↔ initial n x ∈ E := by
  induction n generalizing x with
  | zero =>
    simp only [fromWords, run, decide_eq_true_eq]
    rw [Subsingleton.elim (initial 0 x) (fun i : Fin 0 ↦ i.elim0)]
  | succ n ih =>
    have he : Fin.cons (x 0) (initial n (tail x)) = initial (n + 1) x :=
      funext fun i ↦ Fin.cases rfl (fun _ ↦ rfl) i
    cases hb : x 0 <;> simp [fromWords, run, hb, ih, ← he]

private def digit (r : ℝ) (b : Bool) : ℝ := if b then r else 1 - r

private theorem split_sum (n : ℕ) (E : Finset (Word (n + 1))) (r : ℝ) :
    clopenBernoulliWeight r (n + 1) E =
      (1 - r) * clopenBernoulliWeight r n (Finset.univ.filter fun w ↦ Fin.cons false w ∈ E) +
      r * clopenBernoulliWeight r n (Finset.univ.filter fun w ↦ Fin.cons true w ∈ E) := by
  classical
  let f (w : Word (n + 1)) := if w ∈ E then ∏ i, digit r (w i) else 0
  have he : clopenBernoulliWeight r (n + 1) E = ∑ w, f w := by
    simp [f, digit, clopenBernoulliWeight]
  rw [he, ← (Fin.consEquiv (fun _ : Fin (n + 1) ↦ Bool)).sum_comp f, Fintype.sum_prod_type,
    Fintype.sum_bool]
  simp only [Fin.consEquiv_apply, f, Fin.prod_univ_succ, Fin.cons_zero, Fin.cons_succ,
    digit, Bool.false_eq_true, ite_false, ite_true, clopenBernoulliWeight, Finset.sum_filter,
    Finset.mul_sum]
  rw [add_comm]
  congr 1 <;> apply Finset.sum_congr rfl <;> intro w _ <;> split <;> simp_all

/-- The recursive test mass is precisely the catalogue's finite-word formula. -/
theorem mass_fromWords (r : ℝ) (n : ℕ) (E : Finset (Word n)) :
    (fromWords n E).mass r = clopenBernoulliWeight r n E := by
  induction n with
  | zero =>
    have h : (Finset.univ : Finset (Word 0)) = {fun i : Fin 0 ↦ i.elim0} :=
      Finset.univ_unique
    by_cases he : (fun i : Fin 0 ↦ i.elim0) ∈ E
    · have heq : E = Finset.univ := by
        ext w
        have hwe : w = (fun i : Fin 0 ↦ i.elim0) := Subsingleton.elim _ _
        exact iff_of_true (hwe ▸ he) (Finset.mem_univ _)
      rw [heq, h]
      simp [fromWords, mass, clopenBernoulliWeight]
    · have heq : E = ∅ := by
        ext w
        have hwe : w = (fun i : Fin 0 ↦ i.elim0) := Subsingleton.elim _ _
        simp [hwe, he]
      simp [heq, fromWords, mass, clopenBernoulliWeight]
  | succ n ih => rw [split_sum, fromWords, mass, ih, ih]

/-- Every finite test has a fixed-length presentation. -/
theorem presentation (t : Test) : ∃ (n : ℕ) (E : Finset (Word n)),
    (∀ x, t.run x = true ↔ initial n x ∈ E) ∧
    ∀ r, t.mass r = clopenBernoulliWeight r n E := by
  classical
  let E := Finset.univ.filter fun w : Word t.depth ↦ t.run (extend w) = true
  have h (x : Stream) : t.run x = true ↔ initial t.depth x ∈ E := by
    simp only [E, Finset.mem_filter, Finset.mem_univ, true_and]
    rw [t.determined (y := extend (initial t.depth x)) (fun i hi ↦ by simp [extend, initial, hi])]
  refine ⟨_, E, h, fun r ↦ ?_⟩
  rw [← mass_fromWords]
  apply mass_congr
  intro x
  exact Bool.eq_iff_iff.mpr ((h x).trans (run_fromWords _ _ x).symm)

end Test

end TopologyByExample.OpenProblems.Solutions.TbeOp1750
