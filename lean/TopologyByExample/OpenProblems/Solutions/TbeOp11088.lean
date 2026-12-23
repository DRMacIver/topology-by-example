/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.DyadicAffineAlexandrov

/-!
# Resolution of `TBE-OP-11088` (Homogeneous non-normal Alexandrov space)

Thin wrapper applying `TopologyByExample.DyadicAffineAlexandrov` to settle `TBE-OP-11088`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11088

/-- Resolution of `TBE-OP-11088`: the dyadic affine Alexandrov space on `ℤ × ℚ` is
Alexandrov-discrete, homogeneous, and not normal. -/
theorem curated100Frontier11088 : Curated100Frontier11088 :=
  ⟨DyadicAffineAlexandrov.Space, DyadicAffineAlexandrov.topology,
    DyadicAffineAlexandrov.alexandrovDiscrete, DyadicAffineAlexandrov.homogeneousSpace,
    DyadicAffineAlexandrov.not_normalSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11088
