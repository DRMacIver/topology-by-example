/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.GermTables
public import TopologyByExample.Forcing.Capture.Signs.Letters.ConfigurationReading
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.ElementReading
public import TopologyByExample.Forcing.Capture.Steps.Cone.Tests
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countably many possible outputs in a cone reading

For fixed input, discard output tests whose fibre has zero Boolean value.
The remaining outputs form a countable family in the ground. Generic
eventuality can therefore test all of them simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureFrame CaptureEvents CaptureVertices Filter
open Capture.Trace (row Read Unary Binary Ternary binary_row)

variable {M : CTM.{u}} {T S X n g t E : ZFSet.{u}}

/-- A name for a member of an old set under ccc has a ground countable range. -/
theorem ForcingPoset.ElementName.countable_range {P : ForcingPoset M.carrier}
    (a : P.ElementName T) (ht : T ∈ M.carrier) (hc : HasCCC M.carrier P) :
    ∃ D ∈ M.carrier, D ⊆ T ∧ IsCountableIn M.carrier D ∧ ∀ x, a.eval x ∈ D := by
  obtain ⟨E, he⟩ := a.exists_realizes ht
  obtain ⟨A, ha, -, hcnt, hu, hh⟩ := he.code.deciding ht hc he.iff
  have hE := he.code.mem
  obtain ⟨f, hf, hv, heq⟩ := exists_selector_of_definable (P := At E) ha ht
    (by unfold At; zfdef) fun p hp ↦ by
      obtain ⟨y, hy, he⟩ := hu p hp
      exact ⟨y, hy, (he y).mpr rfl⟩
  refine ⟨_, ran_mem hf, fun _ hd ↦
    (ZFSet.pair_mem_prod.mp (hv.1 (mem_ran.mp hd).choose_spec)).2,
    isCountableIn_ran ha hcnt hf hv, fun x ↦ ?_⟩
  obtain ⟨p, hp, hp'⟩ := hh _ x.property
  rw [(he.iff x _).mp ⟨p, hp', heq p hp⟩]
  exact mem_ran.mpr ⟨p, pair_apply_mem_of_isFunc hv hp⟩

namespace PositiveCone

private theorem definable_value {V : Set ZFSet.{u}} [TransitiveModel V] {b : ZFSet.{u}}
    (hg : g ∈ V) (ht : t ∈ V) (hb : b ∈ V) :
    Definable2 V fun y z ↦ row g (ZFSet.pair t y) z → b = y := by
  unfold row
  zfdef

variable (C : PositiveCone M.carrier X n)

/-- Retain an occurrence only when the same output is possible on the cone. -/
def Candidate (g t z y : ZFSet.{u}) :=
  C.accepts (row g (ZFSet.pair t y)) ∧ row g (ZFSet.pair t y) z

theorem candidate_test (h : Base M.carrier X S)
    (hs : Sections M.carrier X) (hf : FreshSections M.carrier X)
    (hg : g ∈ tests M.carrier X S) :
    Ternary S (tests M.carrier X S) (C.Candidate g) := by
  let a := h.algebra hs
  have hr := binary_row a hg
  have ha := C.accepts_test h hs hf hr
  unfold Candidate
  trace_def a [ha, hr]

/-- At each input, eventually the candidates are precisely the actual value. -/
theorem eventually_candidate (h : Base M.carrier X S) (hs : Sections M.carrier X)
    (hc : TraceCCC M.carrier X) (hg : g ∈ tests M.carrier X S) (ht : t ∈ S)
    (hT : T ∈ M.carrier) (hsub : T ⊆ S) (a : C.poset.ElementName T)
    (hr : ∀ y ∈ S, ∀ x : C.poset.Generics, a.eval x = y ↔
      ∀ᶠ z in C.filter x.property, row g (ZFSet.pair t y) z) (x : C.poset.Generics) :
    ∀ᶠ z in C.filter x.property, ∀ y ∈ S, C.Candidate g t z y ↔ a.eval x = y := by
  obtain ⟨D, hd, hdt, hcnt, hv⟩ := a.countable_range hT (C.ccc hc)
  have hb : C.base ∈ C.poset.P := C.poset.one_mem_P
  have hm := hsub (a.mem x)
  have hp (y) (hy : y ∈ S) := C.row_test h hs hg (h.domain.pair ht hy)
  have hg' := h.test_mem hg
  have ht' := trans h.mem_S ht
  have hm' := trans h.mem_S hm
  have hdef := definable_value hg' ht' hm'
  have hD : ∀ᶠ z in C.filter x.property, ∀ y ∈ D,
      row g (ZFSet.pair t y) z → a.eval x = y := by
    refine (C.eventually_all x.property hd hcnt hdef fun y hy ↦ (hp y (hsub (hdt hy))).imp
      (Test.const C.ground C.arity_mem _) C.ground C.arity_mem).mpr fun y hy ↦ ?_
    by_cases hy' : a.eval x = y
    · exact Eventually.of_forall fun _ _ ↦ hy'
    have hs' := hsub (hdt hy)
    exact ((C.eventually_not x.property (hp y hs')).mpr (mt (hr _ hs' x).mpr hy')).mono
      fun _ h h' ↦ (h h').elim
  have hx := (hr _ hm x).mp rfl
  filter_upwards [hD, hx] with z hz hx'
  intro y hy
  constructor
  · rintro ⟨ha, hr'⟩
    obtain ⟨G, hu, -, h'⟩ := (C.possible hb (hp y hy)).mpr ha
    exact hz y (((hr y hy ⟨G, hu⟩).mpr h') ▸ hv ⟨G, hu⟩) hr'
  rintro rfl
  exact ⟨(C.possible hb (hp _ hm)).mp ⟨_, x.property, x.property.one_mem, hx⟩, hx'⟩

end PositiveCone

end TopologyByExample.Forcing
