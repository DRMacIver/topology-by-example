/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointMotive
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Signs

/-!
# Positive intersections of sign requirements

For finitely many variables and fields with different bases, one
earlier exam on a common basis suffices for all parameter values. The
exam is independent of the guide. The guide witnesses distinctness,
escape from fixed positions, and the bounds on the input series.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Filter Capture.Trace CaptureFrame CaptureTraces CaptureSmall
open CaptureSmall.Germ CaptureSmall.Walsh CaptureSmall.Program

variable {n p : ℕ} {S B W : ZFSet.{u}}

namespace CaptureSmall.JointMotive

variable (A : JointMotive S B W n p)

/-- Information about the selected variables and the fields known by the guide. -/
structure Ready (U t : ZFSet.{u}) (d : ℕ) : Prop where
  /-- The selected variables have known countable supports. -/
  allowed : A.Allowed t
  /-- Different variables are distinct on a guide member. -/
  apart : Large U fun z ↦ Function.Injective fun i ↦ atLetter (A.names i) t z
  /-- Each variable escapes every fixed name. -/
  moving : ∀ i, ∀ y ∈ S, Large U fun z ↦ atLetter (A.names i) t z ≠ y
  /-- Fields have bounded degree and weight. -/
  bounded : Large U fun z ↦ ∀ j, Weight (A.field t z j) d d
  /-- No large coefficient survives in any field. -/
  faint : ∀ k, Large U fun z ↦ ∀ j a, |A.field t z j a| ≤ threshold k

/-- The prescribed bits and bounds at a letter. -/
def Meets (t Z : ZFSet.{u}) (b : Fin n → Bool) (r : ℕ) (z : ZFSet.{u}) :=
  (∀ i, atLetter (A.names i) t z ∈ Z ↔ b i = true) ∧
  ∀ j, |value (A.field t z j) (signs Z (A.bases j) t)| < threshold r

end CaptureSmall.JointMotive

namespace PositiveCone

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Fixed measurable data suffice to ensure positive intersections of all the requests. -/
theorem motive_test (C : PositiveCone V X m) (h : Base V X S)
    (hs : Sections V X) (hf : FreshSections V X) (hcc : TraceCCC V X) (hc : CHIn V)
    (hw : W ∈ tests V X S) (hω : ZFSet.omega ⊆ W) (hr : Binary S (tests V X S) R)
    (A : JointMotive S (tests V X S) W n p) (d r : ℕ) (b : Fin n → Bool) :
    ∃ v ∈ tests V X S, Basis S (tests V X S) W v ∧ ∃ e ∈ tests V X S,
      ∀ t ∈ S, ∀ U, C.Guide U → Large U (R t) → A.Ready U t d →
      ∀ Z, Grade e t v Z → C.accepts fun z ↦ R t z ∧ A.Meets t Z b r z := by
  let := Language.numerical (h.frame hs) (h.stored hc)
  obtain ⟨v, hv, hh⟩ := A.common (h.frame hs) (h.stored hc) hw hω
  obtain ⟨e, he, hex⟩ := C.sign_test h hs hf hcc hc hr
    (A.readings (m := language (h.frame hs)) hv) d r b
  refine ⟨v, hv.mem, hv, e, he, fun t ht U g hR ha Z hz ↦ ?_⟩
  have hg : ∀ᶠ z in g.points, z ∈ S := ⟨C.base, g.filter.one_mem,
    fun _ h' ↦ h.tuples_sub C.arity (C.base_subset h')⟩
  have hi := hh t ht
  have hu : ∀ᶠ z in g.points, Function.Injective (A.index v t z) := by
    have h' : ∀ᶠ z in g.points, Function.Injective fun i ↦ atLetter (A.names i) t z :=
      ha.apart
    filter_upwards [hg, h'] with z hz hi'
    intro i j he
    exact hi' ((hi.lookup ha.allowed hz i).symm.trans
      ((congrArg (seq v t) he).trans (hi.lookup ha.allowed hz j)))
  have hm (i : Fin n) (a : ℕ) : ∀ᶠ z in g.points, A.index v t z i ≠ a := by
    have h' : ∀ᶠ z in g.points, atLetter (A.names i) t z ≠ seq v t a :=
      ha.moving i _ (hv.seq_mem ht a)
    filter_upwards [hg, h'] with z hz hm
    exact fun he ↦ hm ((hi.lookup ha.allowed hz i).symm.trans (congrArg (seq v t) he))
  have hw : ∀ᶠ z in g.points, ∀ j, Weight (A.moved v t z j) d d :=
    Eventually.mono (f := g.points) ha.bounded fun _ h j ↦ (h j).carry _
  have hl (k) : ∀ᶠ z in g.points, ∀ j a, |A.moved v t z j a| ≤ threshold k :=
    Eventually.mono (f := g.points) (ha.faint k) fun _ h j ↦ carry_abs _ (h j)
  refine (C.positivity h hs hf).mono (hex t ht U g hR hu hm hw hl v Z hz)
    fun z h₀ ⟨hR, he, hv⟩ ↦ ⟨hR, ?_, ?_⟩
  · intro i
    rw [← hi.lookup ha.allowed (h.tuples_sub C.arity (C.base_subset h₀)) i, ← signs_true]
    exact Bool.eq_iff_iff.mp (he i)
  intro j
  rw [← hi.value ht Z z j]
  exact hv j

end PositiveCone

end TopologyByExample.Forcing
