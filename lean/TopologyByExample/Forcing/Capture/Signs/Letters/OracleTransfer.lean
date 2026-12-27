/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Letters.ConfigurationQuantifiers
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Arith

/-!
# Arithmetic truth at a generic point of a cone

Let each individual lookup of an oracle be read by a Borel test.
Arithmetic truth about the oracle is then equivalent to eventual truth
on the cone. Uniformity of the tests is essential at a countable
quantifier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Language Filter
open Capture.Trace (Binary Frame unpack)

/-- Fix the space parameter while leaving the oracle and finite arguments free. -/
theorem CaptureSmall.Language.Formula.fix {m : Language.{u}} {R : Predicate.{u}}
    {t : ZFSet.{u}} (h : m.Formula R) (ht : t ∈ m.space) : m.Formula fun _ ↦ R t := by
  induction h with
  | seed hp => exact .seed (hp.app (.const ht) (.var 1))
  | lookup => exact .lookup
  | neg _ ih => exact .neg ih
  | conj _ _ ih ik => exact .conj ih ik
  | ex _ ih => exact .ex ih
  | pull _ hg ih => exact .pull ih hg
  | of_iff _ he ih => exact .of_iff ih fun _ _ ↦ he _ ht

namespace PositiveCone

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n S t : ZFSet.{u}}
  {F : Frame V S X (tests V X S)} {R : Predicate.{u}}
  {G : Set ZFSet.{u}} {f : ZFSet.{u} → Oracle.{u}} {b : Oracle.{u}}
  (C : PositiveCone V X n) (hg : IsGeneric C.poset G) (h : Base V X S)
  (hs : Capture.Trace.Stored V S (tests V X S))

include h hs

/-- The first-order evaluator commutes with generic eventuality. -/
theorem eventually_formula (hf : (language F).Visible f) (hb : (language F).Total b)
    (he : ∀ i ∈ (language F).objects, ∀ᶠ z in C.filter hg, f z i = b i)
    (ht : t ∈ S) (hr : (language F).Formula R) :
    ∀ i ∈ (language F).objects, (∀ᶠ z in C.filter hg, R t (f z) i) ↔ R t b i := by
  let m := language F
  have hd := m.domain
  have hu := m.sub
  induction hr with
  | seed hp =>
    intro i _
    exact eventually_const
  | lookup =>
    intro i hi
    exact (Filter.eventually_congr ((he _ (hd.projections hi).1).mono fun z h ↦
      show f z (unpack i).1 = (unpack i).2 ↔ b (unpack i).1 = (unpack i).2 by
        rw [h])).trans eventually_const
  | @neg P hp ih =>
    intro i hi
    have hr : Binary S (tests V X S) fun _ z ↦ i ∈ m.objects ∧ P t (f z) i :=
      ((hp.fix ht).eval hf).app (.var 1) (.const (hu hi))
    have hu' := C.binary_test h hr h.domain.empty
    have hh : Test V X n (fun z ↦ P t (f z) i) :=
      hu'.of_iff fun _ _ ↦ and_iff_right hi
    exact (C.eventually_not hg hh).trans (not_congr (ih _ hi))
  | conj _ _ ih ik =>
    intro i hi
    exact eventually_and.trans (and_congr (ih _ hi) (ik _ hi))
  | @ex P hp ih =>
    intro i hi
    have hr : Binary S (tests V X S) fun y z ↦ ZFSet.pair i y ∈ m.objects ∧
        P t (f z) (ZFSet.pair i y) :=
      ((hp.fix ht).eval hf).app (.var 1) (.pair (.const (hu hi)) (.var 0))
    have hh := C.eventually_ex_test hg h (Core.internal F hs) (Core.countable F hs) hu hr
    have he (y) (hy : y ∈ m.objects) : ZFSet.pair i y ∈ m.objects := hd.pair hi hy
    have hy := (Filter.eventually_congr (f := C.filter hg) (p := fun z ↦
      ∃ y ∈ m.objects, ZFSet.pair i y ∈ m.objects ∧ P t (f z) (ZFSet.pair i y))
      (Eventually.of_forall fun z ↦ exists_congr fun y ↦ and_congr_right fun hy ↦
        and_iff_right (he _ hy)))
    refine hy.symm.trans (hh.trans (exists_congr fun y ↦ and_congr_right fun hy ↦ ?_))
    simpa only [he _ hy, true_and] using ih _ (he y hy)
  | pull _ he ih => exact fun _ hi ↦ ih _ (he.mem hd hi)
  | of_iff _ eq ih =>
    intro i hi
    have hh := C.eventually_tuple hg
    exact (Filter.eventually_congr (hh.mono fun _ hz ↦
      (eq _ ht _ (hf.total _ (h.tuples_sub C.arity hz)) _ hi).symm)).trans
        ((ih i hi).trans (eq _ ht _ hb _ hi))

/-- Arithmetic assertions on a fixed finite argument transfer in both directions. -/
theorem eventually_arith (hf : (language F).Visible f) (hb : (language F).Total b)
    (he : ∀ i ∈ (language F).objects, ∀ᶠ z in C.filter hg, f z i = b i)
    {α : Type*} [Codec (language F) α] {P : Oracle.{u} → α → Prop}
    (hp : (language F).Arith fun _ ↦ P) (a : α) :
    (∀ᶠ z in C.filter hg, P (f z) a) ↔ P b a := by
  obtain ⟨R, hr, eq⟩ := hp
  have ha := (language F).written a
  have ht := (language F).alg.empty
  exact (C.eventually_congr hg fun _ hz ↦
    (eq _ ht _ (hf.total _ (h.tuples_sub C.arity hz)) a).symm).trans
    ((C.eventually_formula hg h hs hf hb he ht hr _ ha).trans (eq _ ht _ hb a))

end PositiveCone

end TopologyByExample.Forcing
