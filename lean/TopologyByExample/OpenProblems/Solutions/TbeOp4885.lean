/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.Spaces.CountableCoreExample

/-!
# TBE-OP-4885: a countable core-compact space without local compactness

The countable space of rational heights is T₁. Lowering the cutoff of a basic
open set gives a way-below neighbourhood, while every compact set has empty
interior. The latter follows by assigning a closed branch to each potential
compact neighbourhood and examining its trace on that branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4885

open CountableCoreExample

/-- A countable core-compact T₀ space need not be locally compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierCountableCoreCompactNotLocallyCompact :=
  ⟨Point, inferInstance, inferInstance, inferInstance, inferInstance, not_locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4885
