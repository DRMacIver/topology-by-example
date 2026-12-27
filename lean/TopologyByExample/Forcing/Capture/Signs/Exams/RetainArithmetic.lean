/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.Selecting
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Uniform
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.VariableCode

/-!
# Arithmetic of first occurrences

The list of variables only enters this calculation by comparisons
between pairs of positions. They are available as a test on the
configuration space, or as queries in a uniform formula.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace Language Walsh Germ

namespace Language

variable {m : Language.{u}} [Numerical m]

/-- Select the n-th position with no earlier equal entry. -/
theorem Fn.noEarlier {E : ZFSet.{u} → Oracle.{u} → ℕ → ℕ → Prop}
    (he : m.Arith fun t f (p : ℕ × ℕ) ↦ E t f p.1 p.2) :
    m.Fn fun t f (p : ℕ × ℕ) ↦ Nat.nth (fun n ↦ ∀ i < n, ¬ E t f i n) p.2 := by
  apply Fn.nth (P := fun t f (_ : ℕ) n ↦ ∀ i < n, ¬ E t f i n)
  apply Arith.all
  exact (Arith.lt Simple.id.snd.fn Simple.id.fst.snd.fn).imp
    (he.pull (Simple.id.snd.pair Simple.id.fst.snd)).not

/-- The first occurrences of a variable array can be computed simultaneously. -/
theorem Fn.retain {v : ZFSet.{u}} (hv : Germ.Array m.space m.tests v) :
    m.Fn fun t _ (p : ℕ × ℕ) ↦ Walsh.retain (seq v t) p.2 := by
  apply Fn.noEarlier (E := fun t _ i n ↦ seq v t i = seq v t n)
  let R t w := ∃ z ∈ m.space, row v (ZFSet.pair t (unpack w).1) z ∧
    row v (ZFSet.pair t (unpack w).2) z
  have a := m.alg
  have hr : Binary m.space m.tests R := by
    unfold R
    trace_def a [binary_row a hv.mem]
  apply Arith.start hr
  intro t ht p
  change R t (ZFSet.pair (zfNat p.1) (zfNat p.2)) ↔ _
  simp only [R, unpack_pair, hv.at_iff ht (zfNat_mem_omega _), seq]
  exact ⟨fun ⟨_, _, h, h'⟩ ↦ h.trans h'.symm, fun h ↦
    ⟨_, hv.seq_mem ht p.2, h, rfl⟩⟩

omit [Numerical m] in
/-- Change the positions in a row of the exam by an arbitrary arithmetic selection. -/
theorem Scalar.reindex {A : ZFSet.{u} → Oracle.{u} → Exam ℕ}
    {w : ZFSet.{u} → Oracle.{u} → ℕ → ℕ → ℕ} (ha : m.Scalar A)
    (hw : m.Fn fun t f (p : ℕ × ℕ) ↦ w t f p.1 p.2) :
    m.Scalar fun t f (p : ℕ × ℕ × Finset ℕ) ↦
      Language.matrix (A t f) p.1 p.2.1 (p.2.2.image (w t f p.1)) := by
  have hv := Fn.imageVar (v := w) hw
  exact ha.comp (Simple.id.fst.fn.pair (Simple.id.snd.fst.fn.pair
    (hv.comp (Simple.id.fst.pair Simple.id.snd.snd).fn)))

end Language

end TopologyByExample.Forcing.CaptureSmall
