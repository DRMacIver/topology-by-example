/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.TruthFilter
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Occurs
public import TopologyByExample.Forcing.Capture.Signs.Letters.ConfigurationQuantifiers
public import TopologyByExample.Forcing.Capture.Signs.Names.JointTables
public import TopologyByExample.Forcing.Capture.Signs.Projections.VariableList
public import TopologyByExample.Forcing.Capture.Steps.Cone.Tests

/-!
# The range of a family of variables

Positivity of a section describes the possible values of a variable in
the ground configuration algebra. Project over all parameters to obtain
a single test on the variables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall.Germ Filter
open Capture.Trace (Binary Unary row binary_row unpack unpack_pair)

variable {M : CTM.{u}} {X n S f : ZFSet.{u}} (C : PositiveCone M.carrier X n)

/-- The natural numbers together with all values that the array can take
in any generic form a Borel pool. -/
theorem range_test (h : Base M.carrier X S) (hs : Sections M.carrier X)
    (hfresh : FreshSections M.carrier X) (hf : f ∈ arraysOn S (tests M.carrier X S) S)
    {v : C.poset.Generics → ZFSet.{u} → ℕ → ZFSet.{u}}
    (hr : ∀ t ∈ S, ∀ i, ∀ x : C.poset.Generics,
      ∀ᶠ z in C.filter x.property, atLetter f (joinArg t i) z = v x t i) :
    ∃ W ∈ tests M.carrier X S, ZFSet.omega ⊆ W ∧
      (∀ x, ∀ t ∈ S, ∀ i, v x t i ∈ W) ∧
      ∀ y ∈ W, y ∈ ZFSet.omega ∨ ∃ x, ∃ t ∈ S, ∃ i, v x t i = y := by
  let a := h.algebra hs
  let R u z := row f (ZFSet.pair (unpack u).1 z) (unpack u).2
  have hu := binary_row a (ZFSet.mem_sep.mp hf).1
  have hR : Binary S (tests M.carrier X S) R := by unfold R; trace_def a [hu]
  let P y := y ∈ ZFSet.omega ∨ ∃ t ∈ S, ∃ i ∈ ZFSet.omega,
    C.accepts (R (ZFSet.pair (ZFSet.pair t i) y))
  have hP : Unary S (tests M.carrier X S) P := by
    have hn := h.naturals
    have hv := C.accepts_test h hs hfresh hR
    unfold P
    trace_def a [hv]
  have he t (ht : t ∈ S) i y (x : C.poset.Generics) :
      (∀ᶠ z in C.filter x.property, R (ZFSet.pair (joinArg t i) y) z) ↔ v x t i = y := by
    have hh : (∀ᶠ _ in C.filter x.property, v x t i = y) ↔ v x t i = y := eventually_const
    refine Iff.trans (Filter.eventually_congr ?_) hh
    filter_upwards [C.eventually_tuple x.property, hr t ht i x] with z hz hv
    simp only [R, unpack_pair, row_atLetter hf (arg_mem a ht i) (h.tuples_sub C.arity hz), hv]
  have hp t (ht : t ∈ S) i y (hy : y ∈ S) :=
    C.possible (show C.base ∈ C.poset.P from C.poset.one_mem_P)
      (C.binary_test h hR (a.pair (arg_mem a ht i) hy))
  refine ⟨_, hP.test, fun _ hi ↦ ZFSet.mem_sep.mpr ⟨a.nat hi, .inl hi⟩, ?_, ?_⟩
  · intro x t ht i
    obtain ⟨z, hz, hz'⟩ := ((C.eventually_tuple x.property).and (hr t ht i x)).exists
    have hy := hz' ▸ atLetter_mem hf (arg_mem a ht i) (h.tuples_sub C.arity hz)
    exact ZFSet.mem_sep.mpr ⟨hy, .inr ⟨t, ht, _, zfNat_mem_omega i, (hp _ ht i _ hy).mp
      ⟨_, x.property, x.property.one_mem, (he _ ht i _ x).mpr rfl⟩⟩⟩
  intro y hy
  obtain ⟨hy, hu⟩ := ZFSet.mem_sep.mp hy
  rcases hu with hh | ⟨t, ht, i, hi, hv⟩
  · exact .inl hh
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨G, hg, -, hz⟩ := (hp _ ht j _ hy).mpr hv
  exact .inr ⟨⟨G, hg⟩, _, ht, j, (he _ ht j _ ⟨G, hg⟩).mp hz⟩

end TopologyByExample.Forcing.PositiveCone
