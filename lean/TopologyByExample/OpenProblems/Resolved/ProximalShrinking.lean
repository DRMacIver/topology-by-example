/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ProximalShrinking
import TopologyByExample.Theorems.PairProximalShrinking

/-!
# Shrinking and weak shrinking for proximal spaces

The shrinking theorem for arbitrary compatible uniformities gives both
of Nyikos's assertions for separated uniformities.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open QagtPartQ2

/-- TBE-OP-2251. Every open cover of a proximal space has a shrinking. -/
theorem nyikosProximalShrinking : NyikosProximalSpaceIsShrinking :=
  nyikosProximalSpaceIsShrinking_iff.mpr fun X t hp ↦ @ProximalSpace.shrinking X t hp

/-- TBE-OP-3488. In particular, well-ordered increasing covers have shrinkings. -/
theorem nyikosProximalWeakShrinking : NyikosProximalSpaceIsWeakShrinking :=
  fun X _ hp ι _ _ U _ ↦ nyikosProximalShrinking X hp ι U

end TopologyByExample.OpenProblems.Resolved
