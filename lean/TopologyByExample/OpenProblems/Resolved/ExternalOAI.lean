/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import OAI.Analysis.Part03
import Mathlib.Analysis.Normed.Module.DoubleDual
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.ExternalOAI`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0074.lean
section _Consolidated_001

/-!
# Fixed points for nonexpansive maps in reflexive Banach spaces

This specializes OpenAI's *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces*
to the catalogue statement. The duality hypothesis gives surjectivity of the canonical
map into the continuous bidual. All estimates use the given norm.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0074

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-- Every nonempty closed bounded convex set in a reflexive real Banach space has the
fixed-point property for nonexpansive self-maps. -/
theorem proved : ReflexiveBanachNonexpansiveFixedPointProperty := by
  intro E _ _ hcomplete href C hclosed hconv hbound hne f hf
  let : CompleteSpace E := hcomplete
  have hsurj : OAI.ReflexiveFixedPoints.CanonicallyReflexive E := by
    intro Φ
    obtain ⟨x, hx⟩ := href Φ
    exact ⟨x, ContinuousLinearMap.ext fun φ ↦ (hx φ).symm⟩
  have hc : Convex ℝ C := by
    intro x hx y hy a b ha hb hab
    have he : a = 1 - b := by linarith
    simpa only [← he] using hconv x hx y hy b hb (by linarith)
  obtain ⟨R, hR⟩ := hbound
  have hb : Bornology.IsBounded C := (Metric.isBounded_closedBall (x := (0 : E)) (r := R)).subset
    (fun x hx ↦ by simpa only [Metric.mem_closedBall, dist_zero_right] using hR x hx)
  apply OAI.ReflexiveFixedPoints.exists_fixedPoint_of_canonicallyReflexive hsurj C
    hne hclosed hb hc f
  intro x y
  simpa only [← dist_eq_norm, Subtype.dist_eq] using hf x y

end TopologyByExample.OpenProblems.Solutions.TbeOp0074

end
end _Consolidated_001
