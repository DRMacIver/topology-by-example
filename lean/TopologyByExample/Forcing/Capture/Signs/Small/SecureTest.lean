/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.FiniteGrade

/-!
# Coding the open probe requirement

The comparison at finite sign patterns can be read by
countably many quantifiers. Pair the parameter and the sketch
to apply the arithmetic language.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

variable {x y z W v : ZFSet.{u}} {l : ℕ → ZFSet.{u}}

variable {R C : ZFSet.{u}} {s : Finset ℕ} {u : ℕ → ZFSet.{u}}

open Germ Partition

variable {E g b : ZFSet.{u}}

open Language Walsh Program

variable {Z : ZFSet.{u}} {a : ℕ × ℕ × ℕ} {m : Language.{u}} {f : Frame V S X B}

theorem arith_secure [Numerical m] {H : ZFSet.{u} → Exam ℕ}
    {d y : ZFSet.{u} → ℕ → Prop}
    (hh : m.Scalar fun t _ ↦ H t) (hd : m.Arith fun t _ ↦ d t)
    (hy : m.Arith fun t _ ↦ y t) :
    m.Arith fun t _ a ↦ Secure (H t) (d t) (y t) a := by
  unfold Secure
  apply Arith.imp (hh.isProbe Simple.id.fst.fn)
  apply Arith.ex
  apply Arith.and (Arith.le Simple.id.fst.snd.snd.fn Simple.id.snd.fn)
  apply Arith.all
  apply Arith.imp
  · apply Arith.all
    exact (hd.pull Simple.id.snd).imp
      ((Arith.mem Simple.id.snd.fn Simple.id.fst.snd.fn).iff (hy.pull Simple.id.snd))
  apply Scalar.lt ((scalar_threshold.comp Simple.id.fst.fst.snd.fst.fn).neg)
  apply (hh.matrix Simple.id.fst.fst.fst.fn Simple.id.fst.snd.fn).eval
  exact (Arith.mem Simple.id.snd.fn Simple.id.fst.snd.fn).of_iff
    fun _ _ _ _ _ ↦ by simp [finiteSigns]

theorem read_status {H : ZFSet.{u} → ZFSet.{u} → Prop}
    (hv : Germ.Array m.space m.tests v) (hh : Binary m.space m.tests H) :
    m.Arith fun u _ (i : ℕ) ↦ H (unpack u).2 (seq v (unpack u).1 i) := by
  have a := m.alg
  have h : Binary m.space m.tests fun u i ↦ ∃ z ∈ m.space,
      row v (ZFSet.pair (unpack u).1 i) z ∧ H (unpack u).2 z := by
    trace_def a [binary_row a hv.mem, hh]
  refine Arith.start h fun u hu i ↦ ?_
  have ht := (a.projections hu).1
  simp only [write_nat, hv.at_iff ht (zfNat_mem_omega i), Germ.seq]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he.symm ▸ h, fun h ↦ ⟨_, hv.seq_mem ht i, rfl, h⟩⟩

theorem arith_requires [Numerical m] (hw : W ∈ m.tests)
    (hr : R ∈ m.tests) (ha : A ∈ m.tests) (he : e ∈ m.tests)
    (hv : Basis m.space m.tests m.space v) :
    m.Arith fun u _ a ↦ Requires W R A e v (unpack u).1 (unpack u).2 a := by
  have a := m.alg
  have hh : m.Scalar fun u _ ↦ exam e (unpack u).1 := by
    have h : Binary m.space m.tests fun u i ↦ row e (unpack u).1 i := by
      trace_def a [binary_row a he]
    apply Scalar.amount
    exact Arith.start h fun _ _ _ ↦ Iff.rfl
  exact arith_secure hh (read_status hv.toArray (setAt_test a m.naturals hw hr))
    (read_status hv.toArray (lit_test a m.naturals hw hr ha))

end Origin

end TopologyByExample.Forcing.CaptureSmall
