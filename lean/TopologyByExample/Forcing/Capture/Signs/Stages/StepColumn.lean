/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.StageModel
public import TopologyByExample.Forcing.Capture.Iteration.Basic.BorelLabels
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideTable

/-!
# One step of the signed iteration

The iteration uses three kinds of orders. This structure lists everything the
iteration needs to know about the order at one stage: labels for the variables
at each guide, and two facts about a countable model where the signs pass. At a
guide of the model, projection respects bounds on scores. Moreover either the signs
still pass in the generic extension, or the guides of the model cover the order.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureSmall CaptureIteration

variable {M : CTM.{u}}

/-- A model of stage `i` containing the order `Q`, its guides `W`, its certificates `R`
and its labels `Z`, where the schedule is correct and the signs pass. -/
structure ReadyModel (c : ColumnSetup M) (V : CTM.{u}) (e i W R Z : ZFSet.{u})
    (Q : ForcingPoset V.carrier) (θ N j δ : ZFSet.{u}) : Prop
    extends StageModel c V θ N e j i δ where
  /-- The stage lies below the cut. -/
  proper : i ∈ j
  /-- The order belongs to the model. -/
  forcing : ForcingModel Q θ N
  /-- The guides belong to the model. -/
  guides : W ∈ N
  /-- The certificates belong to the model. -/
  certificates : R ∈ N
  /-- The labels belong to the model. -/
  labels : Z ∈ N
  /-- The schedule predicts the tags, the tags to avoid and the signs. -/
  marked : c.Marked N e i δ
  /-- The signs pass at this stage. -/
  passing : c.Passing V N e i δ

/-- Projection at the guide `k` respects the signs at the height of a model. -/
def RespectsAt (c : ColumnSetup M) {V : CTM.{u}} (e i W Z : ZFSet.{u})
    (Q : ForcingPoset V.carrier) (N δ k : ZFSet.{u}) : Prop :=
  ∀ D : Q.ConeBasis (apply W k).toSet, RespectsSigns Q D.filter c.X c.S
    (stagePool c.S c.spec.w e (insert i i)) (stagePool c.S c.spec.w e i) Z k N
      (apply c.signs δ)

/-- All the facts about the order at stage `i` used by the iteration. -/
structure StepColumn (c : ColumnSetup M) (V : CTM.{u}) (e i W R Z : ZFSet.{u})
    (Q : ForcingPoset V.carrier) : Prop where
  /-- The guides cover the order. -/
  cover : GuideCover Q (aleph1In M.carrier) W
  /-- The order has the countable chain condition. -/
  ccc : HasCCC V.carrier Q
  /-- The labels at each guide compare names correctly. -/
  law : ∀ k ∈ aleph1In M.carrier, LabelLaw Q (stagePool c.S c.spec.w e (insert i i))
    (stagePool c.S c.spec.w e i) (apply W k) Z k
  /-- The labels of a Borel family of names are Borel. -/
  borel : ∀ k ∈ aleph1In M.carrier, BorelLabels Q c.X c.S
    (stagePool c.S c.spec.w e (insert i i)) (stagePool c.S c.spec.w e i) Z k
  /-- Projection at a guide of the model respects the signs. -/
  respects : ∀ {θ N j δ : ZFSet.{u}}, ReadyModel c V e i W R Z Q θ N j δ →
    ∀ k ∈ aleph1In M.carrier, k ∈ N → RespectsAt c e i W Z Q N δ k
  /-- The signs pass at the next stage, or the guides of the model cover the order. -/
  crosses : ∀ {θ N j δ : ZFSet.{u}}, ReadyModel c V e i W R Z Q θ N j δ →
    (∀ G, ∀ hg : IsGeneric Q G,
      c.Passing (V.extend _ hg) (genericSubmodel Q N G) e (insert i i) δ) ∨
    ∀ p ∈ Q.P, ∃ k ∈ N, k ∈ aleph1In M.carrier ∧ p ∈ apply W k

end TopologyByExample.Forcing.CaptureWide
