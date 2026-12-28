/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Support
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Accurate
public import TopologyByExample.Forcing.Capture.Interface.GoodOrder
public import TopologyByExample.Forcing.Capture.Iteration.Wide.StepChoice

/-!
# What the iteration needs from a forcing order

An order together with an indexed family of guides may be used at a coordinate of the
iteration if it satisfies `Guides`. The four fields are the only facts about the order
which the iteration uses. To add an order to the library, prove `Guides` for it. The
theorems `Guides.fan`, `Guides.tree` and `Guides.cone` do this for the three orders of
the present models.

This file was written by Codex and Claude (AI models by OpenAI and Anthropic) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureTraces CaptureIteration CaptureStart CaptureFrame

/-- The order `Q` of `V` has the guides `W`, and this remains true in the larger
preparations with which the iteration compares it. -/
structure Guides (M : Set ZFSet.{u}) [TransitiveModel M] (V : CTM.{u})
    (X S W : ZFSet.{u}) (Q : ForcingPoset V.carrier) : Prop where
  /-- The guides cover the order, and each is closed under intersections. -/
  cover : GuideCover Q (aleph1In V.carrier) W
  /-- Under the continuum hypothesis the rows have size at most `ℵ₁`. -/
  small : CHIn V.carrier → W ∈ V.carrier → SmallCover V.carrier (aleph1In V.carrier) W
  /-- The countable chain condition. -/
  ccc : Full V.carrier X → HasCCC V.carrier Q
  /-- Over a larger prefix extension some order has the very same guides, and it
  satisfies the estimates for one step. -/
  transfer : ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {L : CTM.{u}}, FixedCounts M N →
    Accurate V.carrier L.carrier → M ⊆ V.carrier → N ⊆ L.carrier → Base M X S → Full V.carrier X →
    Full L.carrier X → ∃ P : ForcingPoset L.carrier, GoodOrder N P X (aleph1In V.carrier) W

end TopologyByExample.Forcing.CaptureWide
