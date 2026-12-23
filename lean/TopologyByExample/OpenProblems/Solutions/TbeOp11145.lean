/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.UltrafilterCocountableSum

/-!
# Resolution of `TBE-OP-11145`

Thin wrapper applying `TopologyByExample.UltrafilterCocountableSum` to settle `TBE-OP-11145`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11145

/-- Resolution of `TBE-OP-11145`: `ℕ ⊕ ℝ` with the ultrafilter–cocountable topology is
sequentially discrete, not countable dense homogeneous, and has no countable dispersion set. -/
theorem curated100Frontier11145 : Curated100Frontier11145 :=
  ⟨UltrafilterCocountableSum.Space, UltrafilterCocountableSum.topology,
    UltrafilterCocountableSum.sequentiallyDiscreteSpace,
    UltrafilterCocountableSum.not_countableDenseHomogeneousSpace,
    UltrafilterCocountableSum.not_hasCountableDispersionSet⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11145
