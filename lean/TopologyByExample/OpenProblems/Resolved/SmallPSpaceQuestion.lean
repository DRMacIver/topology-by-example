/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.SmallPBases
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The negative direction of TBE-OP-10607 under CH

Under CH the weight bound permits a base indexed by countable ordinals.
Taking initial intersections gives each point a decreasing neighbourhood
base. Thus the space is radial.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Solutions.SmallPSpaceQuestion

/-- No P-space of weight at most the continuum fails to be radial under CH. -/
public theorem not_op10607 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ FrontierMined.Curated100Frontier10607 := by
  rintro ⟨X, t, hp, hw, hn⟩
  have := RadialMore.wellBased_of_ch (X := X) h
  exact hn RadialMore.radial

assert_standard_axioms not_op10607

end TopologyByExample.OpenProblems.Solutions.SmallPSpaceQuestion
