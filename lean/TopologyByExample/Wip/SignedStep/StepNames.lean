/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SignedStep.StepColumn
public import TopologyByExample.Forcing.CaptureWide.LocalizedSequence
public import TopologyByExample.Forcing.CaptureGerms.BorelSteps
public import TopologyByExample.Forcing.CapturePure.SuccessorGerms
public import TopologyByExample.Forcing.Boolean.GuidedIter.GoodParameters

/-!
# Names for the steps of the signed iteration

At every stage below the cut there are names for the guides, the certificates and
the labels of the next order. A label book collects these names in one internal
table together with the resulting projections between all pairs of cuts.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureSmall CaptureIteration CapturePatterns
open CaptureIteration.Plan GuidedIter

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {i j f e : ZFSet.{u}}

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
  /-- The table stores the names of each step. -/
  names : ∀ i ∈ j, ∀ J : (widePlan hg ho).Iter f (insert i i), ∀ hj : insert i i ⊆ j,
    ∃ W R Z : J.prev.poset.Name, apply T i = ZFSet.pair W.code (ZFSet.pair R.code Z.code) ∧
      StepNames c e J W R Z ∧ ∃ X, ∃ B : GuideLink J W X,
        B.Selects Z (plan.one J (ZFSet.empty_subset _) hj)

/-- The signs at the height of a good model pass in every extension by the prefix. -/
def PassesAt (c : ColumnSetup M) (e : ZFSet.{u}) {D θ : ZFSet.{u}} {hd : D ∈ M.carrier}
    {hg : IsGeneric (prep hd true) G} {ho : D.IsOrdinal} (a : GoodModel M hd hg θ)
    (I : (widePlan hg ho).Iter f i) : Prop :=
  ∀ y, ∀ hy : IsGeneric I.poset y, c.Passing ((M.extend _ hg).extend _ hy)
    (genericSubmodel I.poset a.K y) e i a.height

end TopologyByExample.Forcing.CaptureWide
