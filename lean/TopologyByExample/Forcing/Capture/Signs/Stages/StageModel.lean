/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.ForcingModel
public import TopologyByExample.Forcing.Capture.Steps.Wide.ColumnGuides
public import TopologyByExample.Forcing.Capture.Signs.Letters.GuidedProjection
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.Scores
public import TopologyByExample.Forcing.Capture.Signs.Models.ExpandedCodes
public import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# A countable model at one stage of the signed iteration

Fix a countable elementary submodel of a prefix extension. Its height
selects one set of signs. The signs *pass* at a stage if they meet every
exam in the model on every basis in the model that avoids the tags of the
earlier stages. The iteration is crossed by two kinds of local statement
about the forcing at one stage: passing is inherited by the extension, and
at a guide in the model every upper bound on a score is respected by
projection along the guide.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureTraces CaptureSmall CaptureIteration
open CaptureSmall.Program CaptureSmall.Walsh ForcingPoset

variable {M : CTM.{u}}

/-- The signs at the height `δ` meet all exams of `N` on the pool of stage `i`. -/
def ColumnSetup.Passing (c : ColumnSetup M) (V : CTM.{u}) (N e i δ : ZFSet.{u}) : Prop :=
  Check.Graded c.S (tests V.carrier c.X c.S) (N ∩ tests V.carrier c.X c.S)
    (stagePool c.S c.spec.w e i) (apply c.signs δ)

/-- An elementary submodel of a prefix extension at stage `i`, containing the
parameters of the iteration and a numbering `e` of the stages below `j`. -/
structure StageModel (c : ColumnSetup M) (V : CTM.{u}) (θ N e j i δ : ZFSet.{u}) : Prop where
  /-- The model is a prefix extension of the iteration. -/
  here : Prefix M V c.X c.S
  /-- The submodel is countable and elementary. -/
  model : CountableElemModel V.carrier θ N
  /-- The height of the submodel. -/
  height : N ∩ aleph1In V.carrier = δ
  /-- The parameters of the iteration belong to the submodel. -/
  vertices : c.X ∈ N
  /-- The configurations belong to the submodel. -/
  space : c.S ∈ N
  /-- The numbering of the vertices belongs to the submodel. -/
  number : c.spec.w ∈ N
  /-- The code of the device belongs to the submodel. -/
  device : c.spec.q ∈ N
  /-- The schedule of markers belongs to the submodel. -/
  schedule : c.spec.H ∈ N
  /-- The numbering of the stems belongs to the submodel. -/
  stems : c.m ∈ N
  /-- The table of primitive recursive functions belongs to the submodel. -/
  primitives : PartitionTight.primSet ∈ N
  /-- The test algebra belongs to the submodel. -/
  algebra : tests V.carrier c.X c.S ∈ N
  /-- The numbering of the stages belongs to the original ground. -/
  ground : e ∈ M.carrier
  /-- The numbering of the stages belongs to the submodel. -/
  stages : e ∈ N
  /-- Different stages have different numbers. -/
  inj : IsInjection j (aleph1In M.carrier) e
  /-- The cut is a proper one. -/
  cut : j ∈ aleph2In M.carrier
  /-- The current stage belongs to the submodel. -/
  current : i ∈ N
  /-- The current stage is at or before the cut. -/
  below : i ⊆ j

/-- The sets of natural numbers in the submodel are closed under arithmetical definitions. -/
theorem StageModel.arith {c : ColumnSetup M} {V : CTM.{u}} {θ N e j i δ : ZFSet.{u}}
    (h : StageModel c V θ N e j i δ) : PartitionTight.ArithModel V.carrier θ N :=
  ⟨⟨h.model.mem, h.model.regular, h.model.large, h.model.toIsCountableElemSubmodel⟩, h.primitives⟩

/-- The schedule at stage `i` predicts the tag of every guide, the tags to avoid
and the signs. This is the instance of `Markers` at one stage. -/
def ColumnSetup.Marked (c : ColumnSetup M) (N e i δ : ZFSet.{u}) : Prop :=
  ∀ g ∈ c.S, apply (c.atGuide i g) δ =
    Levels.mark (tag c.spec.w e i g) (FreshPool c.S c.spec.w e (N ∩ i)) (apply c.signs δ)

/-- Every upper bound on a score that holds along the filter `D` also holds for the
score of any projection of the exam computed with the labels `L` at the guide `k`.
The exam and its basis have codes in `N`; the parameter `t` is arbitrary. -/
def RespectsSigns {V : CTM.{u}} (Q : ForcingPoset V.carrier) (D : Filter Q.Generics)
    (X S T T' L k N Z : ZFSet.{u}) : Prop :=
  ∀ {A F : ZFSet.{u}}, A ∈ N → F ∈ N → ∀ h : ExamCodes Q X S T A F,
    ∀ {t : ZFSet.{u}} (ht : t ∈ S) (r : ℕ) (u : ℕ ↪ ZFSet.{u}) (G : ℕ → Series ℕ),
      Nonempty (GuidedProjection D T T' L k (h.list ht) (examRow Q S F t r) u G) →
        ∀ (n d : ℕ) (C b : ℝ), (∀ᶠ x in D, Weight (examRow Q S F t r x n) d C) →
          (∀ᶠ x in D, value (examRow Q S F t r x n) (assignment Z ∘ h.list ht x) ≤ b) →
            value (G n) (assignment Z ∘ u) ≤ b

end TopologyByExample.Forcing.CaptureWide
