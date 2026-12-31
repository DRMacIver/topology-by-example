/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteHitting.Small
public import TopologyByExample.Forcing.HechlerSplitting.Twin
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps

/-!
# The finite support Hechler iteration has small hitting families

Each iterand in the coded Hechler iteration admits countably many tests.
The bookkeeping for the splitting reals needs no modification.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.FiniteHitting

open Forcing Forcing.TransitiveModel

open IndependentSplitting Forcing.ProperPreservation

variable {M : CTM.{u}} {B : Book M} {C : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The copies of Hechler forcing used in the iteration admit countably many tests. -/
theorem stepTests_of_coded (h : B.IsCoded C) (hG : IsGeneric (B.poset B.index_top) G) :
    StepTests hG := by
  intro β hβ
  obtain ⟨e, he, hc⟩ := h.copy β hβ _ (res_gen hG (B.index_lt hβ))
  exact ⟨h.good β hβ, hasTests_hechler he hc.toIsCopy⟩

/-- Over CH the iteration gives small hitting families. -/
theorem smallHittingIn_of_coded (h : B.IsCoded C) (hCH : CHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) : SmallHittingIn (M.extend _ hG).carrier :=
  smallHittingIn hG hCH (stepTests_of_coded h hG)

end TopologyByExample.FiniteHitting
