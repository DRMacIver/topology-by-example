/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.GuideProjects
public import TopologyByExample.Forcing.Capture.Steps.Cone.Projection

/-!
# Borel projection at a positive cone

Apply the guide projection theorem to the predicate of membership
in a single filter of conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate.GuideProjects

open TransitiveModel CaptureTraces

variable {M : CTM.{u}} {X m n U : ZFSet.{u}}

/-- Borel limits at a cone guide give the projected tests. -/
theorem cone (C : PositiveCone M.carrier X n) (h : C.Guide U)
    (hc : TraceCCC M.carrier X) (hm : m ∈ ZFSet.omega) :
    GuideProjects C.poset X m (fun p ↦ p ∈ U) := by
  intro E he
  refine (h.project hc hm he).of_iff fun _ _ ↦ ?_
  exact ⟨fun ⟨_, hp, hf⟩ ↦ ⟨_, h.filter.subset hp, hp, hf⟩,
    fun ⟨_, _, hp, hf⟩ ↦ ⟨_, hp, hf⟩⟩

end TopologyByExample.Forcing.CaptureLocate.GuideProjects
