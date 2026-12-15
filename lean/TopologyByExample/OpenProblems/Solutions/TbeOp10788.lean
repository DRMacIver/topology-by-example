/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.UltrafilterLimitFan

/-!
# TBE-OP-10788

Many copies of an ultrafilter limit over `ℕ` form a
sequentially discrete space that is not countable dense homogeneous and has weight above `𝔠`.

The witness and lemmas are in `TopologyByExample.UltrafilterLimitFan`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample.UltrafilterLimitFan

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10788

/-- `Curated100Frontier10788` holds: many copies of an ultrafilter limit over `ℕ` form a
sequentially discrete space that is not countable dense homogeneous and has weight above `𝔠`. -/
theorem curated100Frontier10788 : OpenProblems.FrontierMined.Curated100Frontier10788 :=
  ⟨PFan, inferInstance, inferInstance, not_countableDenseHomogeneousSpace,
    not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10788
