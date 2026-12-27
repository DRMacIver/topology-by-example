/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.PredictionStep
public import TopologyByExample.Forcing.Capture.Frame.Rank.Frame
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Link
public import TopologyByExample.Forcing.Capture.Localize.Borel.Origin

/-!
# A common stage criterion

The node ultrafilters may vary with the stem. The same two conditions
on them are used throughout the iteration, independently of the
additional tasks scheduled at individual stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorel

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}

open CaptureFrame
open Capture.Trace (NodeFilter)

variable {S : ZFSet.{u}}

/-- Conditions on a stage requirement, with fixed ground vertices
and finite configurations. -/
structure Criterion (M : CTM.{u}) (X S : ZFSet.{u}) (R : Requirement.{u}) (Z : ZFSet.{u}) :
    Prop where
  /-- Finite configurations on the given vertices. -/
  base : Base M.carrier X S
  /-- Every filter passing the test has measurable limits and uniform lists. -/
  nodes : ∀ N : CTM.{u}, M.carrier ⊆ N.carrier → Sections N.carrier X →
    ∀ U ∈ N.carrier, ∀ j W, R.test N.carrier U Z j W →
      ∀ s ∈ finSeqs ZFSet.omega, NodeFilter M.carrier N.carrier S
        (tests N.carrier X S) (fanAt U s)

namespace Criterion

variable (a : Criterion M X S R Z)
include a

/-- The configuration domain is unchanged in larger models. -/
theorem lift {N : CTM.{u}} (hn : M.carrier ⊆ N.carrier) : Base N.carrier X S := by
  refine ⟨a.base.toHF, hn a.base.mem_X, fun y hy ↦ ?_⟩
  obtain ⟨hm, hf⟩ := mem_omegaFunsIn.mp (a.base.reals hy)
  exact mem_omegaFunsIn.mpr ⟨hn hm, hf⟩

variable {J : C.Iter f (insert j j)} (L : Link J n U Y)
  (hs : R.Serves J.prev.poset Z d j U) (hg : IsGeneric J.prev.poset G)
  (ht : Traces (M.extend _ hg).carrier X)
include hs ht

/-- The actual ultrafilters at the selected step satisfy the two node properties. -/
theorem filters : ∀ s ∈ finSeqs ZFSet.omega, NodeFilter M.carrier
    (M.extend _ hg).carrier S (tests (M.extend _ hg).carrier X S) ((L.system hg).fan s) :=
  a.nodes _ (subset_genericExtension _ hg.one_mem) ht.sections _ (hs.toName.value hg) j _
    (hs.test G hg)

/-- The limits on finite powers follow from limits on configurations. -/
theorem limits (hm : m ∈ ZFSet.omega) : CaptureRank.Limits (L.system hg) X m :=
  CaptureRank.limits (a.lift (N := M.extend _ hg) (subset_genericExtension _ hg.one_mem))
    ht.sections hm fun _ h ↦ (a.filters L hs hg ht _ h).limits

end Criterion

end TopologyByExample.Forcing.CaptureBorel
