/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer075
public import HSFormal.Layer076
public import HSFormal.Layer079
public import HSFormal.Layer080
public import HSFormal.Layer087
public import HSFormal.Layer095
public import HSFormal.Layer100
public import HSFormal.Layer103
public import HSFormal.Layer108
public import HSFormal.Layer112
public import HSFormal.Layer114
public import HSFormal.Layer117
public import HSFormal.Layer057
public import HSFormal.Layer064
public import HSFormal.Layer098
public import HSFormal.Layer101
public import HSFormal.Layer102
public import HSFormal.Layer107
public import HSFormal.Layer111
public import HSFormal.Layer116
public import HSFormal.Layer060
public import HSFormal.Layer069
public import HSFormal.Layer073
public import HSFormal.Layer082
public import HSFormal.Layer089
public import HSFormal.Layer092
public import HSFormal.Layer099
public import HSFormal.Layer115
public import HSFormal.Layer071
public import HSFormal.Layer081
public import HSFormal.Layer093
public import HSFormal.Layer094
public import HSFormal.Layer097
public import HSFormal.Layer104
public import HSFormal.Layer110
public import HSFormal.Layer113
public import HSFormal.Layer072
public import HSFormal.Layer084
public import HSFormal.Layer085
public import HSFormal.Layer088
public import HSFormal.Layer096
public import HSFormal.Layer106
public import HSFormal.Layer109
public import HSFormal.Layer078
public import HSFormal.Layer083
public import HSFormal.Layer002
public import HSFormal.Layer006
public import HSFormal.Layer011
public import HSFormal.Layer016
public import HSFormal.Layer021
public import HSFormal.Layer024
public import HSFormal.Layer029
public import HSFormal.Layer031
public import HSFormal.Layer032
public import HSFormal.Layer034
public import HSFormal.Layer037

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
