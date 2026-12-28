/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.AtPoint
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.BookReading
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.RowProjection

/-!
# A coherent family of rows from a book of exams

Uniform bounds on the input row yield a family to which the transfer
theorem applies. On the upper cut itself the interpretation in the
book has the same score as the original exam for every sign set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan.ExamBook

open TransitiveModel Capture.Trace CaptureEvents CaptureFrame CaptureTraces CaptureSmall
open CaptureSmall.Program CaptureSmall.Germ CaptureSmall.Language CaptureSmall.Walsh Filter

variable {M : CTM.{u}} {C : Plan M.carrier true} {o i j f δ Y E X S A F t : ZFSet.{u}}
  {K : C.Iter f δ} {I : C.Iter f i} {J : C.Iter f j} {L : LabelPlan K o Y E}
  {c : ExamCodes J.augmented X S (apply Y j) A F} {hj : j ⊆ δ} {D : ZFSet.{u} → Prop}
  {r d : ℕ} {b B : ℝ} (R : L.ExamBook hj c r)

/-- All designated cuts below the input exam have the required readings. -/
theorem projections (h : Base M.carrier X S) (hsec : Sections M.carrier X)
    (hs : Stored M.carrier S (tests M.carrier X S)) (ht : t ∈ S)
    (ho : ∀ i, D i → o ⊆ i) (he : ∀ i, D i → i ⊆ j)
    (hw : ∀ y n, Weight (examRow J.augmented S F t r y n) d b) :
    (R.data h.mem_S ht).Projected L D d b := by
  have reads {i} (I : C.Iter f i) (hi : D i) : (R.data h.mem_S ht).Reading I Y d b := by
    have hp := R.projected i I (ho _ hi) (he _ hi) (L.projection I J (ho _ hi) (he _ hi) hj)
    refine ⟨R.basisAt h.mem_S ht (ho _ hi) (he _ hi),
      hp.output.readings h hsec hs (L.alphabet I) ht r, fun x n ↦ ?_⟩
    obtain ⟨p⟩ := R.readsFrom h.mem_S ht (ho _ hi) (he _ hi) hw x
    exact (p.projects n).weight p.reps.distinct.separates (.of_forall fun y ↦ hw y n)
  exact ⟨ho, fun I hi _ ↦ reads I hi, j, J, hj, c.list ht, examRow J.augmented S F t r,
    fun I hi _ ↦ ⟨he _ hi, R.readsFrom h.mem_S ht (ho _ hi) (he _ hi) hw⟩⟩

/-- In addition, each projected row of a uniformly bounded probe remains
a probe with the same three bounds. -/
theorem probe (hS : S ∈ M.carrier) (ht : t ∈ S) (ho : o ⊆ i) (h : i ⊆ j)
    (hw : ∀ y n, Weight (examRow J.augmented S F t r y n) d b)
    (hb : ∀ y a, ∀ s : Finset ℕ, ∑ n ∈ s, |examRow J.augmented S F t r y n a| ≤ B)
    (x : I.augmented.Generics) :
    ∃ p : Probe ℕ, p.tests = (R.data hS ht).tests I x ∧
      p.degree = d ∧ p.cost = b ∧ p.budget = B := by
  obtain ⟨p⟩ := R.readsFrom hS ht ho h hw x
  exact p.transfer (fun n ↦ .of_forall fun y ↦ hw y n)
    (fun s ↦ .of_forall fun y a ↦ hb y a s)

/-- The projected score at the top is exactly the original evaluation. -/
theorem score_top (hS : S ∈ M.carrier) (ht : t ∈ S) (ho : o ⊆ j)
    (hw : ∀ y n, Weight (examRow J.augmented S F t r y n) d b)
    (Z : ZFSet.{u}) (n : ℕ) (x : J.augmented.Generics) :
    (R.data hS ht).scores Z n J x = value (examRow J.augmented S F t r x n)
      (signs Z (eval S A x.val) t) := by
  have h : j ⊆ j := fun _ h ↦ h
  obtain ⟨p⟩ := R.readsFrom hS ht ho h hw x
  have he := p.at_point (L.alphabet J) x (fun a ↦ by
    rw [LabelPlan.hom, Answers.pureHom_self]
    exact id) n
  exact (value_carry _ _ (assignment Z)).symm.trans
    ((congrArg (fun G ↦ value G (assignment Z)) he).trans (value_carry _ _ _))

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan.ExamBook
