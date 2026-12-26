/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.ChangeCodes
public import TopologyByExample.Forcing.Capture.Signs.Models.ArrayCode
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
public import TopologyByExample.Forcing.Capture.Signs.Small.Basis
public import TopologyByExample.Forcing.Capture.Frame.Events.ConfigurationEvents

/-!
# Borel codes for an exam and a basis

The two input relations give a jointly Borel family of exams on
injective lists of labels. Changing the basis preserves Borel coding.
The intermediate list can contain repeated labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace CaptureEvents CaptureFrame CaptureTraces
open ForcingPoset Germ Program Language

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X S T A F U V t : ZFSet.{u}} {w : Reindex.{u}} {r : ℕ}

/-- Open codes for a family of exams indexed by configurations. -/
structure ExamCodes (P : ForcingPoset M.carrier) (X S T A F : ZFSet.{u}) : Prop where
  /-- An array of variables in the given pool. -/
  labels : ArrayCode P X S T A
  /-- Each sequence of variables is injective. -/
  inj : ∀ y : P.Generics, ∀ t ∈ S, Function.Injective (seq (eval S A y.val) t)
  /-- One name for all coefficient cuts. -/
  table : Named P S (tests M.carrier X S) F

/-- The output list at any point, as a basis in the model. -/
theorem ExamCodes.basis (h : ExamCodes P X S T A F) (y : P.Generics) :
    Germ.Basis S (tests (M.extend _ y.property).carrier X S) T (eval S A y.val) :=
  ⟨h.labels.array y, fun _ ht ↦ h.inj y _ ht, fun _ ht ↦ h.labels.pool y _ ht⟩

/-- The injection of basis indices into variable labels. -/
def ExamCodes.list (h : ExamCodes P X S T A F) (ht : t ∈ S) (y : P.Generics) :
    ℕ ↪ ZFSet.{u} := ⟨_, h.inj y _ ht⟩

/-- The assertion about a Borel table can also be applied to the variable graph. -/
theorem Germ.ArrayCode.named (h : ArrayCode P X S T A) (b : Base M.carrier X S)
    (hs : Sections M.carrier X) : Named P S (tests M.carrier X S) A :=
  (configuration_iff b hs).mpr ⟨h.code, fun G hg ↦ (h.array ⟨G, hg⟩).mem⟩

namespace Program.Changed

variable (h : Changed P S (tests M.carrier X S) w r A F U V)
  (b : Base M.carrier X S) (hs : Sections M.carrier X)
  (hsec : ∀ y : P.Generics, Sections (M.extend _ y.property).carrier X)
  (ha : ArrayCode P X S T A) (hf : Named P S (tests M.carrier X S) F)

include h b hs hsec ha hf

/-- In each extension the same formulas implement the arithmetic substitution. -/
theorem result (y : P.Generics) :
    Rewritten S (tests (M.extend _ y.property).carrier X S) w r
      (CaptureEvents.eval S A y.val) (CaptureEvents.eval S F y.val)
      (CaptureEvents.eval S U y.val) (CaptureEvents.eval S V y.val) := by
  have hy : M.carrier ⊆ (M.extend _ y.property).carrier :=
    subset_genericExtension _ y.property.one_mem
  exact h.eval _ y.property _ ((b.lift hy).algebra (hsec y)) (b.tests_mono hy)
    (ha.array y) (((configuration_iff b hs).mp hf).2 _ y.property)

/-- The output array still uses the same pool. -/
theorem array : ArrayCode P X S T U := by
  refine ⟨h.labels, fun y ↦ (h.result b hs hsec ha hf y).basis, fun y t ht n ↦ ?_⟩
  rw [(h.result b hs hsec ha hf y).index _ ht n]
  exact ha.pool y _ ht _

/-- The output table has a name as a Borel test. -/
theorem named : Named P S (tests M.carrier X S) V :=
  (configuration_iff b hs).mpr ⟨h.coefficients,
    fun G hg ↦ (h.result b hs hsec ha hf ⟨G, hg⟩).table⟩

end Program.Changed

end TopologyByExample.Forcing.CaptureSmall
