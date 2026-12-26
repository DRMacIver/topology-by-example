/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.FamilyRelations
public import TopologyByExample.Forcing.Capture.Signs.Models.ExamRewrite
public import TopologyByExample.Forcing.Capture.Signs.Models.NumericExtension

/-!
# A change of basis over a family of forcing orders

A change of basis replaces an array of variables and a table of
coefficients by new ones, all given by open codes in the ground model.
In each extension it can be interpreted over any larger algebra of tests
on the same space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language CaptureEvents CaptureVertices

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {D S B A F A' F' k : ZFSet.{u}}
  {w : Reindex.{u}} {r : ℕ} {m : Language.{u}} [Numerical m] {a : Selection.{u}}

/-- Open codes implementing a change of basis in all generic extensions. -/
structure Changed (P : ForcingPoset M.carrier) (S B : ZFSet.{u}) (w : Reindex.{u}) (r : ℕ)
    (A F A' F' : ZFSet.{u}) : Prop where
  /-- The variable graph has an open name. -/
  labels : CaptureEvents.Code P S A'
  /-- The table of comparisons has an open name. -/
  coefficients : CaptureEvents.Code P S F'
  /-- Interpretation on a larger algebra. -/
  eval : ∀ G, IsGeneric P G → ∀ L, Algebra S L → B ⊆ L →
    Germ.Array S L (CaptureEvents.eval S A G) → CaptureEvents.eval S F G ∈ L →
    Rewritten S L w r (CaptureEvents.eval S A G) (CaptureEvents.eval S F G)
      (CaptureEvents.eval S A' G) (CaptureEvents.eval S F' G)

end TopologyByExample.Forcing.CaptureSmall.Program
