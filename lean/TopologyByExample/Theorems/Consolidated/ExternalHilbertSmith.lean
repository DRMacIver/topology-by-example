/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Cubical.Part04
public import HSFormal.LTheory.Part11
public import HSFormal.LTheory.Part09
public import HSFormal.LTheory.Part07
public import HSFormal.LTheory.Part08
public import HSFormal.LTheory.Part06
public import HSFormal.Core.Part06
public import HSFormal.Newman.All

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.ExternalHilbertSmith`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HilbertSmith/Exclusion.lean
section _Consolidated_001

/-!
# P-adic exclusion on second-countable topological manifolds

This assembles the p-adic case of the Hilbert–Smith proof from adbrw's formalization.
The lower L-theory model, the cubical calculation and Newman's theorem suffice for this
case. No reduction from general locally compact groups is needed.

This file was adapted from HSFormal by Codex (OpenAI's AI model) working under the
direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.HilbertSmith

open HSFormal HSFormal.LTheory

/-- A continuous action of the p-adic integers on a connected second-countable
topological manifold cannot be faithful. -/
theorem padicExclusion : HSFormal.PadicExclusion := by
  have hK : NegKHighAll := negKHighAll_of theoremB Reg.regKarStatement
  have hD : DecBijModel :=
    decBijModel_of_unionRel_halfLine (negKAll_of_negKHighAll hK)
      (fun _ _ _ _ _ N _ ↦ unionRel _ N) (fun _ _ _ _ _ N _ ↦ halfLineSplitKar _ N)
  let L := lowerLModel liftingPairNullAll liftingClosedSubAll hD
  exact padicExclusion_of_pinchSignature' L cubeFlagChoice Newman.newmanPrimeOrder
    (pinchSignature L)

end TopologyByExample.HilbertSmith

end
end _Consolidated_001
