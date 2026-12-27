/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Tests.Grading
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.ProbeBound

/-!
# Restricting a table to bounded probes

Retain the part of a table at a parameter precisely when the designated
row has the given bound. At other parameters the empty table gives the
zero sequence. This operation is Borel and has a single uniform formula
for every row and bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language Walsh CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {m : Language.{u}} [Numerical m]
  {e t : ZFSet.{u}} {r d : ℕ}

/-- Drop all comparisons at parameters whose specified row does not meet the bound. -/
def guard (e : ZFSet.{u}) (r d : ℕ) :=
  ZFSet.sep (fun u ↦ ProbeBound (matrix (exam e (unpack u).1) r) d) e

theorem guard_eq (h : ProbeBound (matrix (exam e t) r) d) :
    exam (guard e r d) t = exam e t := by
  funext i
  simp only [exam, row, guard, ZFSet.mem_sep, unpack_pair, h, and_true]

theorem guard_bound (e t : ZFSet.{u}) (r d : ℕ) :
    ProbeBound (matrix (exam (guard e r d) t) r) d := by
  by_cases h : ProbeBound (matrix (exam e t) r) d
  · rwa [guard_eq h]
  have hz : exam (guard e r d) t = fun _ ↦ 0 := by
    funext i
    simp only [exam, row, guard, ZFSet.mem_sep, unpack_pair, h, and_false]
    simp [amount, Bounded]
  rw [hz]
  exact ProbeBound.zero d

theorem arithmetic_bound {A : ZFSet.{u} → Oracle.{u} → Exam ℕ} (h : m.Scalar A) :
    m.Arith fun t f (p : ℕ × ℕ) ↦ ProbeBound (matrix (A t f) p.1) p.2 :=
  arith_bound (h.matrix Simple.id.fst.fst.fn Simple.id.snd.fn) Simple.id.snd.fn

/-- Restriction to the bounded parameters preserves the test algebra. -/
theorem guard_mem (he : e ∈ m.tests) (r d : ℕ) : guard e r d ∈ m.tests := by
  obtain ⟨R, hr, hh⟩ := Arith.eval (arithmetic_bound (read_exam (m := m) he)) m.visible_zero
  have h : Unary m.space m.tests fun u ↦ u ∈ e ∧ R (unpack u).1 (m.write (r, d)) :=
    Read.and m.alg (Read.pred m.alg he (.var 0))
      (Binary.app hr (.left (.var 0)) (.const (m.arg (r, d))))
  suffices guard e r d = ZFSet.sep
      (fun u ↦ u ∈ e ∧ R (unpack u).1 (m.write (r, d))) m.space by rw [this]; exact h.test
  ext u
  rw [guard, ZFSet.mem_sep, ZFSet.mem_sep]
  have hv (hu : u ∈ m.space) : (unpack u).1 ∈ m.space :=
    (Term.left (Term.var 0)).mem m.alg.toDomain (fun _ ↦ u) (fun _ ↦ hu)
  exact ⟨fun h ↦ ⟨m.alg.sub he h.1, h.1, (hh _ (hv (m.alg.sub he h.1)) (r, d)).mpr h.2⟩,
    fun h ↦ ⟨h.2.1, (hh _ (hv h.1) (r, d)).mp h.2.2⟩⟩

/-- Uniform input token for a row and a natural bound. -/
def guardToken (k : ZFSet.{u}) (r d : ℕ) :=
  ZFSet.pair k (ZFSet.pair (zfNat r) (zfNat d))

/-- One formula recognizes the retained entries in every transitive model. -/
theorem guard_test (hs : Stored V m.space m.tests) :
    ∃ α : Requirement.{u}, ∃ k ∈ V, ∀ (W : Set ZFSet.{u}) [TransitiveModel W],
      ∀ v e r d u, α.test W v e (guardToken k r d) u ↔ u ∈ guard e r d := by
  obtain ⟨R, hr, k, hk, he⟩ := uniform_arith hs lookup (arithmetic_bound (Scalar.realAt m 0))
  let α : Requirement.{u} := {
    test := fun _ _ _ e b u ↦ u ∈ e ∧
      R (unpack b).1 (input e (unpack u).1 ∅ (unpack u).1 ∅) (unpack b).2
    uniform := by
      unfold input
      uform [hr.use, left, right] }
  refine ⟨α, k, hk, fun W _ v e r d u ↦ ?_⟩
  have h := he _ (total m (input e (unpack u).1 ∅ (unpack u).1 ∅)) (r,d)
  rw [exam_read] at h
  simp only [α, guardToken, unpack_pair, guard, ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ h

end TopologyByExample.Forcing.CaptureSmall.Program
