/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.DefinitionBridges
import TopologyByExample.Theorems.CpGammaProduct

/-!
# The negative consistency direction of TBE-OP-0228

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-- CH refutes the product assertion in TBE-OP-0228. -/
public theorem not_frechetCpProductFrechet_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ FrechetCpProductFrechet := by
  intro h
  obtain ⟨X, Y, _, _, hx, hy, fx, fy, gn⟩ :=
    PointwiseFunctionSpace.exists_not_frechet_prod_of_ch hCH
  have ex := cpSpaceHomeomorph (X := X)
  have ey := cpSpaceHomeomorph (X := Y)
  have := h X Y hx hy ex.isInducing.frechetUrysohnSpace ey.isInducing.frechetUrysohnSpace
  exact gn (ex.prodCongr ey).symm.isInducing.frechetUrysohnSpace

end TopologyByExample.OpenProblems.TkachukCpOpenProblems
