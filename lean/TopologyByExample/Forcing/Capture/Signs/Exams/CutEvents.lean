/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.ProjectScalar
public import TopologyByExample.Forcing.Capture.Iteration.Pure.EventFilter

/-!
# Names for the lower cuts of a real number

A family of open events indexed by fractions reads a real-valued
function if it records each strict rational lower bound. Project all
these events simultaneously. Decoding the projected cut by its
supremum gives the coefficient used by polynomial projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel ForcingPoset CaptureEvents CaptureIteration CaptureIteration.Plan
open Language Walsh

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {S A : ZFSet.{u}}
  {u : Fraction → ZFSet.{u}} {F : Q.Generics → ℝ}

/-- A single open code for all rational comparisons. -/
structure CutEvents (Q : ForcingPoset M.carrier) (S A : ZFSet.{u})
    (u : Fraction → ZFSet.{u}) (F : Q.Generics → ℝ) : Prop where
  /-- The code belongs to the ground. -/
  code : CaptureEvents.Code Q S A
  /-- The relevant addresses in the configuration space. -/
  mem : ∀ q, u q ∈ S
  /-- Each column reads the strict lower bound. -/
  iff : ∀ y : Q.Generics, ∀ q, Happens A y.val (u q) ↔ fraction q < F y

/-- Each comparison has a Boolean value. -/
theorem CutEvents.hasCuts (h : CutEvents Q S A u F) (hs : S ∈ M.carrier) : HasCuts F :=
  fun q ↦ ⟨_, fun y ↦ (h.code.point_value (trans hs (h.mem q)) y.property).trans (h.iff y q)⟩

variable {wide : Bool} {C : Plan M.carrier wide} {i j f : ZFSet.{u}}
  {I : C.Iter f i} {J : C.Iter f j} {H : J.augmented.Generics → ℝ}

/-- The simultaneous projection decodes to the limit from eventual lower cuts. -/
theorem CutEvents.project (h : CutEvents J.augmented S A u H) (hs : S ∈ M.carrier)
    (ha : Answers I J) (hi : i ⊆ j) (x : I.augmented.Generics) :
    amount (fun q ↦ u q ∈ eval S (C.rho f i j S A) x.val) =
      ratioLimit (germFilter (ha.pureHom hi) x) H := by
  unfold ratioLimit
  refine congrArg amount (funext fun q ↦ propext ?_)
  rw [(I.rho_code J hs h.code.mem).eval_iff, ← ha.eventually_happens hi x hs (h.mem q) h.code]
  exact Filter.eventually_congr (Filter.Eventually.of_forall fun y ↦ h.iff y q)

end TopologyByExample.Forcing.CaptureSmall
