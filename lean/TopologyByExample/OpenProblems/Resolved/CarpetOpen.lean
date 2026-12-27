/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Spaces.CarpetOpen.Homogeneity

/-!
# Open homogeneity of the Sierpiński universal plane curve

Seaquist obtained even monotone open homogeneity. See J. R. Prajs, *Continuous
decompositions of Peano plane continua into pseudo-arcs*, Fund. Math. 158 (1998),
Theorem 23 and Corollary 24. Here a direct open-map approximation on perforated
squares gives the required surjections for the ternary carpet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-- Charatonik's Problem 105 in Lewis's list, TBE-OP-3639. -/
theorem sierpinskiCurve_openlyHomogeneous :
    Lewis105CharatonikSierpinskiCurveOpenlyHomogeneous :=
  CarpetOpen.open_homogeneous

end TopologyByExample.OpenProblems.PearlTopologyProceedings2
