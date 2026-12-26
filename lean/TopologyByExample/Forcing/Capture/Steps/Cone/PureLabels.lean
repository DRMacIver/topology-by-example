/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.GuideValues
public import TopologyByExample.Forcing.Capture.Signs.Small.JointStation
public import TopologyByExample.Forcing.Capture.Frame.Configurations.TupleTests

/-!
# Projecting variables through a guide

A label is assigned to the germ of any row that reads the input variable.
The choice of row makes no difference. Two variables whose values avoid
the fresh tag receive equal labels exactly when a guide condition forces
them to be equal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Germ Filter
open CaptureVertices

variable {M : CTM.{u}} {X n S U k T x y z f a b : ZFSet.{u}} {C : PositiveCone M.carrier X n}
  {p : JointStation M.carrier S X (tests M.carrier X S) U k}
  {v w : C.poset.Generics → ZFSet.{u}}

/-- A germ label obtained from any simultaneous reading of the variable. -/
def PureLabel (p : JointStation M.carrier S X (tests M.carrier X S) U k)
    (v : C.poset.Generics → ZFSet.{u}) (z : ZFSet.{u}) :=
  z ∈ S ∧ ∃ f ∈ arraysOn S (tests M.carrier X S) S, ∃ x ∈ S,
    p.Label f x z ∧ ∀ G : C.poset.Generics, ∀ᶠ l in C.filter G.property, atLetter f x l = v G

namespace PureLabel

variable (h : Base M.carrier X S) (g : C.Guide U)
include h g

private theorem fixed_iff (hf : f ∈ arraysOn S (tests M.carrier X S) S)
    (hx : x ∈ S) (hz : z ∈ S)
    (hr : ∀ G : C.poset.Generics, ∀ᶠ l in C.filter G.property, atLetter f x l = v G) :
    fixed p.Q f x z ↔ g.Answers (fun G ↦ v G = z) := by
  obtain ⟨d, hd, he⟩ := constant_rows p.frame.alg hf
  have hd' := p.frame.alg.pred hd (.pair (.const (p.frame.alg.pair hx hz)) .var)
  have ht : Test M.carrier X n fun l ↦ atLetter f x l = z := by
    refine (h.read_tuples C.arity hd').of_iff fun l hl ↦ ?_
    exact ZFSet.mem_sep.trans ((and_iff_right (h.tuples_sub C.arity hl)).trans
      (he x hx z hz l (h.tuples_sub C.arity hl)))
  refine (p.tables.fix hf hx hz).trans (g.answers_test ht ?_).symm
  intro G
  refine (eventually_const (f := C.filter G.property)).symm.trans ?_
  exact Filter.eventually_congr ((hr G).mono fun _ heq ↦ by rw [heq])

private theorem same_iff (hf : f ∈ arraysOn S (tests M.carrier X S) S)
    (ha : a ∈ arraysOn S (tests M.carrier X S) S) (hx : x ∈ S) (hy : y ∈ S)
    (hr : ∀ G : C.poset.Generics, ∀ᶠ l in C.filter G.property, atLetter f x l = v G)
    (hs : ∀ G : C.poset.Generics, ∀ᶠ l in C.filter G.property, atLetter a y l = w G) :
    same p.E f a x y ↔ g.Answers (fun G ↦ v G = w G) := by
  obtain ⟨d, hd, he⟩ := compare_rows p.frame.alg hf ha
  have hd' := p.frame.alg.pred hd (.pair (.const (p.frame.alg.pair hx hy)) .var)
  have ht : Test M.carrier X n fun l ↦ atLetter f x l = atLetter a y l := by
    refine (h.read_tuples C.arity hd').of_iff fun l hl ↦ ?_
    exact ZFSet.mem_sep.trans ((and_iff_right (h.tuples_sub C.arity hl)).trans
      (he x hx y hy l (h.tuples_sub C.arity hl)))
  refine (p.tables.eq hf ha hx hy).trans (g.answers_test ht ?_).symm
  intro G
  refine (eventually_const (f := C.filter G.property)).symm.trans ?_
  exact Filter.eventually_congr (((hr G).and (hs G)).mono fun _ e ↦ by rw [e.1, e.2])

/-- The label of a principal germ is its constant value. -/
theorem principal (hv : PureLabel p v a) (hz : z ∈ S)
    (ha : g.Answers (fun G ↦ v G = z)) : a = z := by
  obtain ⟨ha', f, hf, x, hx, hl, hr⟩ := hv
  exact (p.unique hf hx).unique ⟨ha', hl⟩
    ⟨hz, .inl ((fixed_iff (p := p) h g hf hx hz hr).mpr ha)⟩

/-- The label is a possible value of the input variable or has the new tag. -/
theorem range (hv : PureLabel p v a) : a ∈ Set.range v ∨ HasTag k a := by
  obtain ⟨ha, f, hf, x, hx, hl | ⟨-, hl⟩, hr⟩ := hv
  · obtain ⟨q, hq, hh⟩ := (fixed_iff (p := p) h g hf hx ha hr).mp hl
    obtain ⟨G, hg, hq'⟩ := exists_generic M C.poset (g.filter.subset hq)
    exact .inl ⟨⟨G, hg⟩, hh _ hq'⟩
  exact .inr hl.hasTag

/-- Equal germs have the same label, even when their readings were chosen separately. -/
theorem agree (hv : PureLabel p v a) (hw : PureLabel p w b)
    (ha : g.Answers (fun G ↦ v G = w G)) : a = b := by
  obtain ⟨ha', f, hf, x, hx, hl, hr⟩ := hv
  obtain ⟨hb, d, hd, y, hy, hl', hr'⟩ := hw
  have he := (same_iff (p := p) h g hf hd hx hy hr hr').mpr ha
  exact (p.unique hd hy).unique
    ⟨ha', p.book.same_tagged p.frame.alg hf hd hx hy ha' he hl⟩ ⟨hb, hl'⟩

private theorem clear (hf : f ∈ arraysOn S (tests M.carrier X S) S) (hx : x ∈ S)
    (hz : z ∈ S) (hr : ∀ G : C.poset.Generics, ∀ᶠ l in C.filter G.property, atLetter f x l = v G)
    (hv : ∀ G, ¬ HasTag k (v G)) (he : fixed p.Q f x z) : ¬ HasTag k z := by
  obtain ⟨q, hq, hh⟩ := (fixed_iff (p := p) h g hf hx hz hr).mp he
  obtain ⟨G, hg, hq'⟩ := exists_generic M C.poset (g.filter.subset hq)
  exact hh ⟨G, hg⟩ hq' ▸ hv ⟨G, hg⟩

/-- With a fresh tag, equality of labels detects equality of germs. -/
theorem eq_iff (hv : PureLabel p v a) (hw : PureLabel p w b)
    (hv' : ∀ G, ¬ HasTag k (v G)) (hw' : ∀ G, ¬ HasTag k (w G)) :
    a = b ↔ g.Answers (fun G ↦ v G = w G) := by
  refine ⟨?_, agree h g hv hw⟩
  rintro rfl
  obtain ⟨ha, f, hf, x, hx, hl, hr⟩ := hv
  obtain ⟨-, d, hd, y, hy, hl', hr'⟩ := hw
  exact (same_iff (p := p) h g hf hd hx hy hr hr').mp
    (p.book.same_of_tagged hf hd hx hy ha (clear (p := p) h g hf hx ha hr hv')
      (clear (p := p) h g hd hy ha hr' hw') hl hl')

end PureLabel

end TopologyByExample.Forcing.PositiveCone
