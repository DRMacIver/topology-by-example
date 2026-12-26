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
  /-- Ground membership for the raw labels. -/
  raw_mem : raw ∈ M.carrier
  /-- Ground membership for the projected cuts. -/
  cuts_mem : cuts ∈ M.carrier
  /-- Ground membership for the bases. -/
  bases_mem : bases ∈ M.carrier
  /-- Ground membership for the exams. -/
  exams_mem : exams ∈ M.carrier
  /-- Pointwise projection at every earlier cut. -/
  projected : ∀ i, ∀ I : C.Iter f i, ∀ ho : o ⊆ i, ∀ h : i ⊆ j,
    ∀ P : L.Projection I J ho h hj,
      c.Projected P.map r (apply raw i) (apply cuts i) (apply bases i) (apply exams i)

/-- Project an arbitrary Borel family of exams to every earlier cut. -/
theorem BorelSteps.exams (B : BorelSteps L X S) (hoj : o ⊆ j) (hj : j ⊆ δ)
    (hs : Stored M.carrier S (tests M.carrier X S))
    (c : ExamCodes J.augmented X S (apply Y j) A F) (r : ℕ) :
    Nonempty (L.ExamBook hj c r) := by
  let m := language (B.base.frame B.sections)
  let := numerical (B.base.frame B.sections) hs
  obtain ⟨D, Z, hz⟩ := c.expand B.base B.sections hs r
  obtain ⟨H, -, hH⟩ := L.labelTable B.base.mem_S
  obtain ⟨G, -, hG⟩ := K.scalarTable B.base.mem_S
  let U := apply H (ZFSet.pair j D)
  let V := apply G (ZFSet.pair j Z)
  obtain ⟨hu, hv, hraw⟩ := B.raw hoj hj hH hG c r hz
  have hu' : U ∈ M.carrier := trans (K.eventLists_mem B.base.mem_S) hu
  have hv' : V ∈ M.carrier := trans (K.eventLists_mem B.base.mem_S) hv
  obtain ⟨a, k, hk, he⟩ := compile_first (B.base.frame B.sections) hs
  obtain ⟨A', ha, F', hf, hchange⟩ := he.family (m := m) known_first hs hk J.augmentedFamily
    (insert_mem J.mem J.mem) hu' hv' r
  refine ⟨⟨U, V, A', F', hu', hv', ha, hf, fun i I ho h P ↦ ?_⟩⟩
  have hi : i ∈ insert j j := ZFSet.mem_insert_iff.mpr (I.ord.eq_or_mem_of_subset J.ord h)
  have hi' : i ⊆ δ := fun _ e ↦ hj (h e)
  exact (hraw _ I ho h P).first B.base B.sections
    (fun x ↦ ((B.kept _ I hi').augmented x.property).sections) (hchange _ hi)

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
