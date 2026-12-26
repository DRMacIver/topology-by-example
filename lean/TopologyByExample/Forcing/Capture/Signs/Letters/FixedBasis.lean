/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Letters.ConeBasisSupport
public import TopologyByExample.Forcing.Capture.Signs.Letters.RangeOfArray
public import TopologyByExample.Forcing.Capture.Signs.Letters.ConfigArray
public import TopologyByExample.Forcing.Capture.Signs.Models.ArrayCode
public import TopologyByExample.Forcing.Capture.Steps.Cone.Preservation

/-!
# A fixed basis over the cone

Combine the support and range computations. The resulting ground basis
contains every variable of every generic input list at each parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall.Germ Filter CaptureEvents
open Capture.Trace (Stored)

variable {M : CTM.{u}} {X n S T A : ZFSet.{u}} (C : PositiveCone M.carrier X n)

/-- One ground list contains all possible input lists at the same parameter. -/
structure FixedBasis (S T A : ZFSet.{u}) where
  /-- The variables used in the ground. -/
  W : ZFSet.{u}
  /-- The list in the ground. -/
  v : ZFSet.{u}
  /-- Read the actual input variables by their positions in the generic list. -/
  f : ZFSet.{u}
  /-- The pool is jointly Borel. -/
  pool : W ∈ tests M.carrier X S
  /-- Base variables are included. -/
  base : ZFSet.omega ⊆ W
  /-- All variables are allowed. -/
  sub : W ⊆ T
  /-- The list includes the base variables. -/
  full : Full S (tests M.carrier X S) v
  /-- The ground list uses only the specified pool. -/
  basis : Basis S (tests M.carrier X S) W v
  /-- The readings form a measurable array on letters. -/
  array : f ∈ arraysOn S (tests M.carrier X S) S
  /-- Each individual variable is read eventually. -/
  reads : ∀ t ∈ S, ∀ i, ∀ x : C.poset.Generics,
    ∀ᶠ z in C.filter x.property, atLetter f (joinArg t i) z = seq (eval S A x.val) t i
  /-- The ground list contains every label in the generic input list. -/
  lists : ∀ t ∈ S, ∀ i, ∀ x : C.poset.Generics,
    seq (eval S A x.val) t i ∈ Set.range (seq v t)

/-- Construct a common ground basis for a jointly Borel array of names. -/
theorem fixedBasis (h : Base M.carrier X S) (hs : Sections M.carrier X)
    (hf : FreshSections M.carrier X) (hc : TraceCCC M.carrier X)
    (ha : Stored M.carrier S (tests M.carrier X S))
    (hT : T ∈ M.carrier) (hsub : T ⊆ S) (hω : ZFSet.omega ⊆ T)
    (hr : ArrayCode C.poset X S T A) : Nonempty (C.FixedBasis S T A) := by
  obtain ⟨v, hv, hb, he⟩ := hr.names h hT hsub fun x ↦
    C.sections h.reals hc hs hf x.property
  obtain ⟨f, hF, hh⟩ := C.variable_array h hs hf hc hT hsub hv hb
  have hread t (ht : t ∈ S) i (x : C.poset.Generics) :
      ∀ᶠ z in C.filter x.property, atLetter f (joinArg t i) z = seq (eval S A x.val) t i :=
    (hh _ (arg_mem (h.algebra hs) ht i) x).mono fun _ hz ↦ hz.trans (he x _ ht i)
  obtain ⟨W, hw, hn, hv', hw'⟩ := C.range_test h hs hf hF
    (v := fun x ↦ seq (eval S A x.val)) hread
  obtain ⟨b, hb, hu, hh⟩ := C.generic_basis h hs ha hw hn hF
  refine ⟨W, b, f, hw, hn, ?_, hb, hu, hF, hread, fun t ht i x ↦
    hh _ ht i _ (hv' x _ ht i) _ x.property (hread t ht i x)⟩
  intro y hy
  rcases hw' y hy with hm | ⟨x, t, ht, i, rfl⟩
  · exact hω hm
  exact hr.pool x t ht i

end TopologyByExample.Forcing.PositiveCone
