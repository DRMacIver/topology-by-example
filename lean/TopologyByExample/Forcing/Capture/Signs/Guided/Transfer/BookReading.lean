/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.ExamBook
public import TopologyByExample.Forcing.Capture.Signs.Models.ExamReading
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.RowProjection

/-!
# Reading a projected family from its book of exams

At any parameter, use the same row number in the arrays at every
cut. The uniform bounds on the original row imply those on every
projected row. Each named basis and exam supplies the arithmetic
readings needed for further projections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Capture.Trace CaptureEvents CaptureFrame CaptureSmall ForcingPoset
open CaptureSmall.Program CaptureSmall.Germ CaptureSmall.Language CaptureSmall.Walsh Filter

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {X S A F W t : ZFSet.{u}}

/-- Decode the Boolean readings at every parameter of a family of exams. -/
theorem CaptureSmall.ExamCodes.readings (h : ExamCodes Q X S W A F)
    (b : Base M.carrier X S) (hsec : CaptureTraces.Sections M.carrier X)
    (hs : Stored M.carrier S (tests M.carrier X S)) (hw : W ∈ M.carrier)
    (ht : t ∈ S) (r : ℕ) : Walsh.Readings W (h.list ht) (examRow Q S F t r) := by
  obtain ⟨a, k, hk, he⟩ := compile_heavy (b.frame hsec) hs
  have hv : ∀ x : Q.Generics, ∀ i, seq ((h.labels.code.name b.mem_S).eval x.property) t i ∈ W :=
    fun x i ↦ by rw [CaptureEvents.Code.eval_name]; exact h.labels.pool x _ ht i
  have hi : ∀ x : Q.Generics, Function.Injective
      (seq ((h.labels.code.name b.mem_S).eval x.property) t) :=
    fun x ↦ by rw [CaptureEvents.Code.eval_name]; exact h.inj x _ ht
  have hr := Walsh.Readings.of_exam he hk (trans b.mem_S ht) _ (h.table.toCode.name b.mem_S)
    r hw hv hi
  refine ⟨fun i ↦ ?_, fun n s ↦ ?_⟩
  · obtain ⟨a, ha⟩ := hr.names i
    refine ⟨a, fun y ↦ ?_⟩
    simpa only [ExamCodes.list, examRow, Function.Embedding.coeFn_mk,
      CaptureEvents.Code.eval_name] using ha y
  simpa only [CaptureEvents.Code.eval_name, examRow] using hr.cuts n s

namespace CaptureIteration.Plan.LabelPlan.ExamBook

variable {C : Plan M.carrier true} {o i j f δ Y E : ZFSet.{u}} {K : C.Iter f δ}
  {I : C.Iter f i} {J : C.Iter f j} {L : LabelPlan K o Y E}
  {c : ExamCodes J.augmented X S (apply Y j) A F} {hj : j ⊆ δ}
  {r d : ℕ} {b : ℝ} (R : L.ExamBook hj c r)

/-- The designated row of the book evaluated at one fixed parameter. -/
def data (hS : S ∈ M.carrier) (ht : t ∈ S) : RowData M :=
  ⟨S, R.bases, R.exams, t, r, hS, R.bases_mem, R.exams_mem, trans hS ht⟩

/-- The basis at each cut, with no weight hypothesis. -/
theorem basisAt (hS : S ∈ M.carrier) (ht : t ∈ S) (ho : o ⊆ i) (h : i ⊆ j) :
    (R.data hS ht).BasisAt I Y := by
  have hc := (R.projected _ I ho h (L.projection I J ho h hj)).output
  exact ⟨hc.labels.code, hc.table.toCode, fun x ↦ hc.inj x _ ht, fun x ↦ hc.labels.pool x _ ht⟩

/-- The interpretation of every output row is a projection of the original input row. -/
theorem readsFrom (hS : S ∈ M.carrier) (ht : t ∈ S) (ho : o ⊆ i) (h : i ⊆ j)
    (hw : ∀ y n, Weight (examRow J.augmented S F t r y n) d b) (x : I.augmented.Generics) :
    Nonempty (Walsh.Projection (L.projection I J ho h hj).map x (c.list ht)
      (examRow J.augmented S F t r) ((R.basisAt hS ht ho h).labels x)
      ((R.data hS ht).tests I x)) :=
  (R.projected _ I ho h (L.projection I J ho h hj)).projection ht x
    (fun n ↦ .of_forall fun y ↦ hw y n)

end CaptureIteration.Plan.LabelPlan.ExamBook

end TopologyByExample.Forcing
