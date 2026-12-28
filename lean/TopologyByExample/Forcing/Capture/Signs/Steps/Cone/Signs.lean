/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Stored
public import TopologyByExample.Forcing.Capture.Signs.Tests.Grading
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.PositiveArrays
public import TopologyByExample.Forcing.Capture.Steps.Cone.Lists

/-!
# Prescribed signs on positive cones

A guide can avoid any finitely many fixed positions of the moving
variables and push all coefficients below any fixed tolerance.
Consequently the uniform exam of the finite-sample lemma suffices for
all the sign requests at these parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Filter Capture.Trace CaptureFrame CaptureTraces CaptureSmall
open CaptureSmall.Language CaptureSmall.Walsh CaptureSmall.SignSample

variable {n p : ℕ} {R : ZFSet.{u} → ZFSet.{u} → Prop}
  {x : ZFSet.{u} → ZFSet.{u} → Fin n → ℕ} {F : ZFSet.{u} → ZFSet.{u} → Fin p → Series ℕ}

namespace CaptureSmall.SignSample.Readings

/-- Add the injectivity and weight tests to the prior requests. -/
theorem bounded {m : Language.{u}} [Numerical m] (h : Readings m x F)
    (hr : Binary m.space m.tests R) (d : ℕ) :
    Binary m.space m.tests fun t z ↦ R t z ∧ Function.Injective (x t z) ∧
      ∀ j, Weight (F t z j) d d := by
  have hi : m.Arith fun t _ (_ : ℕ) ↦ ∀ i j,
      x (unpack t).1 (unpack t).2 i = x (unpack t).1 (unpack t).2 j → i = j :=
    Arith.all (Arith.all ((Arith.eq (h.positions.pull Simple.id.fst.snd)
      (h.positions.pull Simple.id.snd)).imp (Arith.eq Simple.id.fst.snd.fn Simple.id.snd.fn)))
  have hw : m.Arith fun t _ (_ : ℕ) ↦ ∀ j, Weight (F (unpack t).1 (unpack t).2 j) d d :=
    Arith.all ((h.fields.comp Simple.id.snd.fn).weight (Fn.const d) (Scalar.of_nat (Fn.const d)))
  obtain ⟨K, hK, hk⟩ := (hi.and hw).eval m.visible_zero
  refine Read.of_iff m.alg.toDomain (Read.and m.alg hr
    (hK.app (.pair (.var 0) (.var 1)) (.const (m.arg 0)))) fun ρ hρ ↦ ?_
  have he := hk _ (m.alg.pair (hρ 0) (hρ 1)) 0
  simp only [unpack_pair] at he
  exact and_congr Iff.rfl (he.trans (and_congr
    ⟨fun h _ _ ↦ h _ _, fun h _ _ he ↦ h he⟩ Iff.rfl))

end CaptureSmall.SignSample.Readings

namespace PositiveCone

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X m U : ZFSet.{u}}
  {C : PositiveCone V X m}

/-- Guide limits are limits over the ordinary filter of points. -/
abbrev Guide.points (g : C.Guide U) := C.sets.points g.filter

/-- Any eventual property in a guide holds on a positive set. -/
theorem Guide.accepts {Q : ZFSet.{u} → Prop} (g : C.Guide U)
    (h : ∀ᶠ z in g.points, Q z) : C.accepts Q := by
  obtain ⟨a, ha, hh⟩ := h
  have hp := g.filter.subset ha
  exact CaptureStart.positive_mono (C.pos hp) fun _ hz ↦
    ZFSet.mem_sep.mpr ⟨C.sub hp hz, hh _ hz⟩

/-- One stored exam suffices for every parameter and guide with the listed decisions. -/
theorem sign_test (C : PositiveCone V X m) (h : Base V X S)
    (hs : Sections V X) (hf : FreshSections V X) (hcc : TraceCCC V X) (hc : CHIn V)
    (hr : Binary S (tests V X S) R) (hu : Readings (language (h.frame hs)) x F)
    (d r : ℕ) (b : Fin n → Bool) :
    ∃ e ∈ tests V X S,
      ∀ t ∈ S, ∀ U, ∀ g : C.Guide U, (∀ᶠ z in g.points, R t z) →
      (∀ᶠ z in g.points, Function.Injective (x t z)) →
      (∀ i a, ∀ᶠ z in g.points, x t z i ≠ a) →
      (∀ᶠ z in g.points, ∀ j, Weight (F t z j) d d) →
      (∀ k, ∀ᶠ z in g.points, ∀ j a, |F t z j a| ≤ threshold k) →
      ∀ v Z, Program.Grade e t v Z →
        C.accepts (Pass (R t) (x t) b (F t) (threshold r) (Program.signs Z v t)) := by
  let := numerical (h.frame hs) (h.stored hc)
  have hp := C.positivity h hs hf
  obtain ⟨E, hE, hh⟩ := positive_arrays h (h.frame hs) (h.stored hc) hcc hp
    (C.countableCover h hs) (hu.bounded hr d) hu r b
  obtain ⟨e, he, he'⟩ := Program.store_exam hE
  refine ⟨e, he, fun t ht U g ho hi hm hw hl v Z hy ↦ ?_⟩
  unfold Program.Grade at hy
  rw [he' t ht] at hy
  refine hp.mono (hh t ht ?_ (fun _ _ h ↦ h.2.1) d d (fun _ _ h ↦ h.2.2) _ hy)
    fun _ _ h ↦ ⟨h.1.1, h.2⟩
  intro s k
  have he : ∀ᶠ z in g.points, ∀ i, x t z i ∉ s := by
    refine eventually_all.mpr fun i ↦ ?_
    exact (s.finite_toSet.eventually_all.mpr fun a _ ↦ hm i a).mono fun _ hh h ↦ hh _ h rfl
  exact g.accepts ((ho.and (hi.and hw)).and (he.and (hl k)))

end PositiveCone

end TopologyByExample.Forcing
