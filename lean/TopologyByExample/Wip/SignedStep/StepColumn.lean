/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SignedStep.StageModel
public import TopologyByExample.Forcing.CaptureIteration.BorelLabels
public import TopologyByExample.Forcing.CaptureIteration.GuideTable

/-!
# One step of the signed iteration

The iteration uses three kinds of orders. This structure lists everything the
iteration needs to know about the order at one stage: labels for the variables
at each guide, and two facts about a countable model where the signs pass. At a
guide of the model, projection respects bounds on scores, and the signs still
pass in the generic extension.

A step book stores the projections of one row of an exam at all the guides.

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
  /-- The signs pass at the next stage. -/
  crosses : ∀ {θ N j δ : ZFSet.{u}}, ReadyModel c V e i W R Z Q θ N j δ →
    ∀ G, ∀ hg : IsGeneric Q G,
      c.Passing (V.extend _ hg) (genericSubmodel Q N G) e (insert i i) δ

open Walsh Program Germ Language in
/-- Internal tables of the projections of the row `r` of an exam at all guides. -/
structure StepBook {V : CTM.{u}} (Q : ForcingPoset V.carrier) (Ω X S T T' W Z : ZFSet.{u})
    {A F : ZFSet.{u}} (h : ExamCodes Q X S T A F) (r : ℕ) (U G : ZFSet.{u}) : Prop where
  /-- The table of bases is internal. -/
  bases : U ∈ V.carrier
  /-- The table of exams is internal. -/
  exams : G ∈ V.carrier
  /-- The projected lists form a basis on the smaller pool. -/
  basis : ∀ k ∈ Ω, Basis S (tests V.carrier X S) T' (apply U k)
  /-- The projected exam is a test. -/
  test : ∀ k ∈ Ω, apply G k ∈ tests V.carrier X S
  /-- The tables compute a projection wherever the weights are bounded. -/
  projects : ∀ k, ∀ hk : k ∈ Ω, ∀ D : Q.ConeBasis (apply W k).toSet, ∀ t, ∀ ht : t ∈ S,
    ∀ (d : ℕ) (C : ℝ), (∀ n, ∀ᶠ x in D.filter, Weight (examRow Q S F t r x n) d C) →
      Nonempty (GuidedProjection D.filter T T' Z k (h.list ht) (examRow Q S F t r)
        ⟨seq (apply U k) t, (basis k hk).inj ht⟩ (matrix (exam (apply G k) t) r))

end TopologyByExample.Forcing.CaptureWide
