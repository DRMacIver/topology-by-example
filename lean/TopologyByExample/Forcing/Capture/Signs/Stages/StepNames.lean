/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.StepColumn
public import TopologyByExample.Forcing.Capture.Signs.Models.ExamBook
public import TopologyByExample.Forcing.Capture.Steps.Wide.ColumnLift
public import TopologyByExample.Forcing.Capture.Steps.Wide.ColumnTask
public import TopologyByExample.Forcing.Capture.Signs.Germs.BorelSteps
public import TopologyByExample.Forcing.Capture.Iteration.Pure.SuccessorGerms
public import TopologyByExample.Forcing.Boolean.GuidedIter.GoodParameters

/-!
# Names for the steps of the signed iteration

At every stage below the cut there are names for the guides, the certificates and
the labels of the next order. A label book collects these names in one internal
table together with the resulting projections between all pairs of cuts. A second
internal table stores the projections of every exam, so that a countable elementary
model containing both tables contains the projections of its own exams.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureSmall CaptureIteration CapturePatterns
open CaptureIteration.Plan GuidedIter

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {i j f e : ZFSet.{u}}

/-- Every stage up to the cut is a prefix of the iteration. -/
theorem LocalizedSequence.here {c : ColumnSetup M} {hj : j ∈ aleph2In M.carrier}
    {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
    (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f)
    (hij : i ⊆ j) (I : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f i) {y : Set ZFSet.{u}}
    (hy : IsGeneric I.poset y) : Prefix M ((M.extend _ hg).extend _ hy) c.X c.S := by
  have hjo := isOrdinal_aleph2In.mem hj
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hv : CaptureStart.FixedCounts M.carrier (M.extend _ hg).carrier :=
    ⟨subset_genericExtension _ hg.one_mem, CapturePatterns.noNew hjM true _ hg⟩
  have hi : i ∈ aleph2In M.carrier := by
    rcases (I.ord.subset_iff_eq_or_mem hjo).mp hij with rfl | h
    · exact hj
    exact isOrdinal_aleph2In.isTransitive _ hj h
  exact (column_service c.spec c.base c.numbering).atPrefix hv c.initial.ch hi
    (s.localizing.cut I hij) hy

/-- Names for the guides, certificates and labels at the last coordinate of `J`,
with all the properties of one step in every generic extension of the prefix. -/
structure StepNames (c : ColumnSetup M) (e : ZFSet.{u}) {D : ZFSet.{u}} {hd : D ∈ M.carrier}
    {hg : IsGeneric (prep hd true) G} {ho : D.IsOrdinal}
    (J : (widePlan hg ho).Iter f (insert i i)) (W R Z : J.prev.poset.Name) : Prop where
  /-- The guides define the order at this coordinate. -/
  link : ∃ X, GuideLink J W X
  /-- In every extension by the prefix there is an order with these guides. -/
  column : ∀ L, ∀ hh : IsGeneric J.prev.poset L, ∃ Q,
    StepColumn c ((M.extend _ hg).extend _ hh) e i (W.eval hh) (R.eval hh) (Z.eval hh) Q

/-- One internal table of names for all the steps, and the projections of labels
between all pairs of cuts that they define. -/
structure LabelBook (c : ColumnSetup M) (e : ZFSet.{u}) {D : ZFSet.{u}} {hd : D ∈ M.carrier}
    {hg : IsGeneric (prep hd true) G} {ho : D.IsOrdinal}
    (K : (widePlan hg ho).Iter f j) (T : ZFSet.{u}) where
  /-- The sequence of alphabets. -/
  Y : ZFSet.{u}
  /-- The table of one-step projections. -/
  E : ZFSet.{u}
  /-- The projections between all pairs of cuts. -/
  plan : LabelPlan K ∅ Y E
  /-- The projections preserve Borel families. -/
  steps : plan.BorelSteps c.X c.S
  /-- The alphabet at a cut has no tags of earlier stages. -/
  alphabet : ∀ i, i ⊆ j → i ∈ insert j j → apply Y i = stagePool c.S c.spec.w e i
  /-- The table stores the names of each step and the names of the entries. -/
  names : ∀ i ∈ j, ∀ J : (widePlan hg ho).Iter f (insert i i), ∀ hj : insert i i ⊆ j,
    ∃ W R Z : J.prev.poset.Name, ∃ X, apply T i =
        ZFSet.pair W.code (ZFSet.pair R.code (ZFSet.pair Z.code X)) ∧
      StepNames c e J W R Z ∧ ∃ B : GuideLink J W X,
        B.Selects Z (plan.one J (ZFSet.empty_subset _) hj)
  /-- The table of projected exams. -/
  books : ZFSet.{u}
  /-- The table of projected exams is internal. -/
  books_mem : books ∈ (M.extend _ hg).carrier
  /-- The second table stores the projections of every row of every exam. -/
  exams : ∀ i, ∀ J : (widePlan hg ho).Iter f i, ∀ hj : i ⊆ j, ∀ A F,
    ∀ h : ExamCodes J.augmented c.X c.S (apply Y i) A F, ∀ r : ℕ,
      ∃ B : plan.ExamBook hj h r, apply books (ZFSet.pair i (ZFSet.pair A
        (ZFSet.pair F (zfNat r)))) = ZFSet.pair B.bases B.exams

/-- The signs at the height of a good model pass in every extension by the prefix. -/
def PassesAt (c : ColumnSetup M) (e : ZFSet.{u}) {D θ : ZFSet.{u}} {hd : D ∈ M.carrier}
    {hg : IsGeneric (prep hd true) G} {ho : D.IsOrdinal} (a : GoodModel M hd hg θ)
    (I : (widePlan hg ho).Iter f i) : Prop :=
  ∀ y, ∀ hy : IsGeneric I.poset y, c.Passing ((M.extend _ hg).extend _ hy)
    (genericSubmodel I.poset a.K y) e i a.height

end TopologyByExample.Forcing.CaptureWide
