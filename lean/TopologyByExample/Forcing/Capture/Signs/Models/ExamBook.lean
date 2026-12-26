/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.ProjectedExam

/-!
# A common table of all earlier exams

All four arrays of codes are in the ground. The first two store the
raw projections of the expanded exam. The final two are the actual
bases and exams used for the sign tests. The same construction works
at the upper cut itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel Capture.Trace CaptureEvents CaptureFrame CaptureSmall
open CaptureSmall.Germ CaptureSmall.Program CaptureSmall.Language

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {o i j f δ Y E X S A F : ZFSet.{u}} {K : C.Iter f δ}
  {I : C.Iter f i} {J : C.Iter f j} {L : LabelPlan K o Y E}

/-- Simultaneously coded projection of one row of a family of exams. -/
structure ExamBook (L : LabelPlan K o Y E) (hj : j ⊆ δ)
    (c : ExamCodes J.augmented X S (apply Y j) A F) (r : ℕ) where
  /-- The arrays of labels, before deleting repetitions. -/
  raw : ZFSet.{u}
  /-- The arrays of projected cuts before the substitution. -/
  cuts : ZFSet.{u}
  /-- The injective bases at each cut. -/
  bases : ZFSet.{u}
  /-- The exams in those bases. -/
  exams : ZFSet.{u}
  /-- Ground membership for the bases. -/
  bases_mem : bases ∈ M.carrier
  /-- Ground membership for the exams. -/
  exams_mem : exams ∈ M.carrier
  /-- Pointwise projection at every earlier cut. -/
  projected : ∀ i, ∀ I : C.Iter f i, ∀ ho : o ⊆ i, ∀ h : i ⊆ j,
    ∀ P : L.Projection I J ho h hj,
      c.Projected P.map r (apply raw i) (apply cuts i) (apply bases i) (apply exams i)

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
