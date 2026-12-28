/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Material
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Numerics
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Uniform

/-!
# Numerical tests on a countable family of probes

Gather countably many probes in one table. The same formula tests
all valid rows, both before and after passage to an extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open Language Walsh Filter Topology

namespace Program

/-- Coding of one rational comparison in an array of probes. -/
def entry (i : ℕ × ℕ × Finset ℕ) (q : Fraction) :=
  ZFSet.pair (ZFSet.pair (zfNat.{u} i.1) (ZFSet.pair (zfNat i.2.1) (pack zfNat i.2.2)))
    (ZFSet.pair (zfNat q.1) (ZFSet.pair (zfNat q.2.1) (zfNat q.2.2)))

/-- Decode one table of probes. -/
def exam (e t : ZFSet.{u}) : Exam ℕ := fun i ↦ amount fun q ↦ row e t (entry i q)

/-- The signs pass the tests in every valid row. -/
def Grade (e t v Z : ZFSet.{u}) :=
  MeetsExam (exam e t) (signs Z v t)

variable {m : Language.{u}} {e : ZFSet.{u}}

theorem read_exam [Numerical m] (he : e ∈ m.tests) :
    m.Scalar fun t _ ↦ exam e t := by
  apply Scalar.amount
  exact Arith.start (binary_row m.alg he) fun _ _ _ ↦ Iff.rfl

theorem store_exam {A : ZFSet.{u} → Exam ℕ} (ha : m.Scalar fun t _ ↦ A t) :
    ∃ e ∈ m.tests, ∀ t ∈ m.space, exam e t = A t := by
  obtain ⟨P, hp, he⟩ := Arith.eval ha m.visible_zero
  refine ⟨_, hp.test, fun t ht ↦ ?_⟩
  funext i
  have hh (q : Fraction) : row (ZFSet.sep (fun z ↦ P (unpack z).1 (unpack z).2) m.space)
      t (entry i q) ↔ fraction q < A t i := by
    exact (row_code m.alg.toDomain ht (m.arg (i, q))).trans (he t ht (i, q))
  exact (congrArg amount (funext fun q ↦ propext (hh q))).trans (amount_lower _)

theorem exam_read (m : Language.{u}) (e t v Z : ZFSet.{u}) :
    m.realAt (oracle (input e t v t Z)) 0 = exam e t := by
  funext i
  unfold realAt exam
  congr 1
  funext q
  have hn : (∅ : ZFSet.{u}) ≠ insert ∅ ∅ := fun h ↦
    ZFSet.notMem_empty ∅ ((congrArg (fun s ↦ ∅ ∈ s) h).mpr (ZFSet.mem_insert _ _))
  change (bit (signal (input e t v t Z) (ZFSet.pair ∅ (entry i q))) = zfNat 0) = _
  simp only [bit_iff, signal, input, unpack_pair, hn, false_and, true_and, or_false]

/-- Arithmetic comparison for all tail tests. -/
theorem meets_iff (A : Exam ℕ) (z : ℕ → Bool) :
    MeetsExam A z ↔ ∀ i, IsProbe (matrix A i) → ∀ n k, ∃ j, k ≤ j ∧
      -threshold n < value (matrix A i j) z := by
  constructor
  · rintro h i ⟨p, hp⟩ n k
    rw [← hp]
    exact frequently_atTop.mp (h i p hp _ (threshold_pos n)) k
  intro h i p hp ε hε
  obtain ⟨n, hn⟩ := (threshold_zero.eventually_lt_const hε).exists
  refine frequently_atTop.mpr fun k ↦ ?_
  obtain ⟨j, hj, he⟩ := h i ⟨p, hp⟩ n k
  exact ⟨_, hj, (neg_lt_neg hn).trans (by rwa [hp])⟩

theorem arithmetic_grade [Numerical m] {α : Type*} [Codec m α]
    {A : ZFSet.{u} → Oracle.{u} → Exam ℕ} {z : ZFSet.{u} → Oracle.{u} → ℕ → Bool}
    (ha : m.Scalar A) (hz : m.Arith fun t f i ↦ z t f i = true) :
    m.Arith fun t f (_ : α) ↦ MeetsExam (A t f) (z t f) := by
  simp_rw [meets_iff]
  apply Arith.all
  apply Arith.imp (ha.isProbe Simple.id.snd.fn)
  apply Arith.all
  apply Arith.all
  apply Arith.ex
  apply Arith.and (Arith.le Simple.id.fst.snd.fn Simple.id.snd.fn)
  apply Scalar.lt ((scalar_threshold.comp Simple.id.fst.fst.snd.fn).neg)
  exact (ha.matrix Simple.id.fst.fst.fst.snd.fn Simple.id.snd.fn).eval
    (hz.pull Simple.id.snd)

theorem grade (m : Language.{u}) [Numerical m] (hs : Stored V m.space m.tests) :
    ∃ R, Routine.{u} R ∧ ∃ k ∈ V, ∀ e t v Z,
      R k (input e t v t Z) ∅ ↔ Grade e t v Z := by
  have hv : m.Arith fun _ f i ↦ votes m f i = true := by
    simp_rw [votes_iff]
    aform
  have ha := arithmetic_grade (α := ℕ) (Scalar.realAt m 0) hv
  obtain ⟨R, hr, k, hk, he⟩ := uniform_arith hs lookup ha
  refine ⟨R, hr, k, hk, fun e t v Z ↦ ?_⟩
  have h := he _ (total m (input e t v t Z)) 0
  rw [exam_read, votes_input] at h
  exact h

end Program

end TopologyByExample.Forcing.CaptureSmall
