/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Theorems.CompactCpRFactorizable

/-!
# TBE-OP-0863. Every subgroup of Cₚ(K) is ℝ-factorizable for compact K

Thin wrapper delegating to `TopologyByExample.CompactCpRFactorizable`.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.BoundedFactor

/-- Every subgroup of the additive pointwise function space over a compact Hausdorff
space is ℝ-factorizable. -/
public theorem every_subgroup : CompactSpaceCpEverySubgroupRFactorizable :=
  CompactCpRFactorizable.rFactorizableGroup_of_subgroup_cpSpace_compact

end TopologyByExample.OpenProblems.Solutions.BoundedFactor
