/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.StampLabel
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula
public import TopologyByExample.Forcing.Internal.RelationClosure
public import TopologyByExample.Forcing.FormulaMeta.Parameters
public import TopologyByExample.Forcing.Capture.Frame.Events.Code

/-!
# Computing the labels of an ultrafilter tree

For each finite stem, start with all the constant decisions at the
stem. If labels are already known on a large set of children, take
the label assigned by the signed filter at this stem. These inferences
have a single definition for all stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan.LabelRule

open TransitiveModel


open CaptureIteration CaptureEvents Capture.Trace CaptureSmall CaptureSmall.Germ Filter

open TreePoset CaptureFormula

/-- A condition of this stem forces one column of the graph. -/
def Terminal (A m W E s y : ZFSet.{u}) :=
  ∃ d ∈ ZFSet.omega, apply m d = s ∧ ∃ p ∈ apply W d,
    ∀ q ∈ A, q ⊆ p → ∃ r ∈ A, r ⊆ q ∧ At E r y

theorem terminal : Uniform.{u} fun _ _ ρ ↦
    Terminal (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Terminal At
  uform_auto

/-- Collapse the child labels through the certificate at the current stem. -/
def Combine (V : Set ZFSet.{u}) (S B Ω w b R C s y : ZFSet.{u}) :=
  ∃ f ∈ B, ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S f ∧ ∃ x ∈ S,
    Rule.StampLabel V S (apply (apply R s) Ω) w (ZFSet.pair b s) (ZFSet.pair ∅ f) x y ∧
    Large (apply (apply R s) ∅) fun k ↦ ZFSet.pair (snoc s k) (atLetter f x k) ∈ C

theorem combine : Uniform.{u} fun V _ ρ ↦
    Combine V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) := by
  unfold Combine Large snoc atLetter
  uform_auto [Rule.stampLabel 0 1 2 3 4 5 6, Rule.cross, Term.insert, Term.domain]

/-- A single inference with the premises in `C`. -/
def Step (V : Set ZFSet.{u}) (A m W S B T Ω w b R E C s y : ZFSet.{u}) :=
  (y ∈ T ∧ Terminal A m W E s y) ∨ Combine V S B Ω w b R C s y

theorem step : Uniform.{u} fun V _ ρ ↦ Step V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6)
    (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12) (ρ 13) := by
  unfold Step
  uform_auto [terminal, combine]

/-- The value generated at this stem. -/
def Labelled (V : Set ZFSet.{u}) (A m W S B T Ω w b R E s y : ZFSet.{u}) :=
  RelationClosure.Holds V (finSeqs ZFSet.omega) S (Step V A m W S B T Ω w b R E) s y

theorem labelled : Uniform.{u} fun V _ ρ ↦ Labelled V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)
    (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12) := by
  unfold Labelled RelationClosure.Holds
  uform_auto [words_term, step]

end TopologyByExample.Forcing.CaptureFan.LabelRule
