/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.ElementReading
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.JointStamp

/-!
# An internal test for reading one element

The row at the empty parameter reads the element when every condition in
each column has dense refinements where the row has the indicated value.
This test can be evaluated before passing to generic extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureEvents CaptureTraces CaptureFrame CaptureSmall
open CaptureSmall.Germ CaptureVertices Filter

variable {M : CTM.{u}} {X n S T E f : ZFSet.{u}} {C : PositiveCone M.carrier X n}

/-- An array with values in the prescribed alphabet, reading the graph code. -/
def ElementReads (A S B T E f : ZFSet.{u}) :=
  f ∈ arraysOn S B S ∧ (∀ z ∈ S, atLetter f ∅ z ∈ T) ∧
    ∀ p ∈ A, ∀ t ∈ T, At E p t → ∀ q ∈ A, q ⊆ p →
      ∃ r ∈ A, r ⊆ q ∧ ∀ z ∈ r, atLetter f ∅ z = t

theorem element_reads_formula (A S B T E f : ℕ) :
    TreePoset.Uniform.{u} fun _ _ ρ ↦ ElementReads (ρ A) (ρ S) (ρ B) (ρ T) (ρ E) (ρ f) := by
  unfold ElementReads At atLetter
  uform [JointCheck.joint_arrays, CaptureFormula.Term.value]

theorem elementReads_of_eventually (he : Code C.poset T E)
    {v : C.poset.Generics → ZFSet.{u}}
    (hv : ∀ x : C.poset.Generics, ∀ t, Happens E x.val t ↔ v x = t)
    (hf : f ∈ arraysOn S (tests M.carrier X S) S) (ht : ∀ z ∈ S, atLetter f ∅ z ∈ T)
    (hr : ∀ x : C.poset.Generics, ∀ᶠ z in C.filter x.property, atLetter f ∅ z = v x) :
    ElementReads C.poset.P S (tests M.carrier X S) T E f := by
  refine ⟨hf, ht, fun p hp t _ ha q hq hsub ↦ ?_⟩
  obtain ⟨G, hg, hq'⟩ := exists_generic M C.poset hq
  have heq := (hv ⟨G, hg⟩ t).mp ⟨q, hq', he.down ((C.le_iff hq hp).mpr hsub) ha⟩
  obtain ⟨u, hu, hh⟩ := hr ⟨G, hg⟩
  obtain ⟨r, hr, h₁, h₂⟩ := hg.directed hq' hu
  exact ⟨r, hg.subset hr, C.sets.subset h₁, fun z hz ↦
    (hh z (C.sets.subset h₂ hz)).trans heq⟩

theorem ElementReads.eventually (h : Base M.carrier X S)
    (hr : ElementReads C.poset.P S (tests M.carrier X S) T E f)
    (ht : T ∈ M.carrier) (he : Code C.poset T E)
    {v : C.poset.Generics → ZFSet.{u}}
    (hv : ∀ x : C.poset.Generics, ∀ t, Happens E x.val t ↔ v x = t)
    (x : C.poset.Generics) : ∀ᶠ z in C.filter x.property, atLetter f ∅ z = v x := by
  obtain ⟨p, hp, ha⟩ := (hv x _).mpr rfl
  have hv' := (he.parts ha).2
  have hm := trans ht hv'
  have hf := h.test_mem (ZFSet.mem_sep.mp hr.1).1
  have hd : Definable1 M.carrier fun q ↦ ∀ z ∈ q, atLetter f ∅ z = v x := by
    unfold atLetter
    zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]
  obtain ⟨q, hq, hh, -⟩ := x.property.meets_definable_denseBelow hp hd fun u hu hle ↦ by
    obtain ⟨r, h₁, h₂, h₃⟩ := hr.2.2 p (he.parts ha).1 _ hv' ha u hu (C.sets.subset hle)
    exact ⟨r, h₁, (C.le_iff h₁ hu).mpr h₂, h₃⟩
  exact ⟨q, hq, hh⟩

/-- Internal readings exist for every single-valued graph code. -/
theorem elementReads (C : PositiveCone M.carrier X n) (h : Base M.carrier X S)
    (hsec : Sections M.carrier X) (hc : TraceCCC M.carrier X) (hCH : CHIn M.carrier)
    (ht : T ∈ M.carrier) (hs : T ⊆ S) (he : Code C.poset T E)
    {v : C.poset.Generics → ZFSet.{u}}
    (hv : ∀ x : C.poset.Generics, ∀ t, Happens E x.val t ↔ v x = t) :
    ∃ f ∈ M.carrier, ElementReads C.poset.P S (tests M.carrier X S) T E f := by
  obtain ⟨f, hf, ht', hr⟩ := C.read_element h hsec hc hCH ht hs he hv
  exact ⟨f, h.test_mem (ZFSet.mem_sep.mp hf).1, elementReads_of_eventually he hv hf ht' hr⟩

end TopologyByExample.Forcing.PositiveCone
