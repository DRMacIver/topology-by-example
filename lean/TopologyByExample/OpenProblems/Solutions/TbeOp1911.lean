/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.TbeOp1487.Witness

/-!
# TBE-OP-1911: an infinite Hausdorff abelian group all of whose closed subgroups are connected

We prove `ArhangelskiiTkachenkoGroups1.At144AbelianGroupAllClosedSubgroupsConnected`, the abelian
variant of Open Problem 1.4.4 of Arhangel'skii and Tkachenko. The witness is the abelian group
of `TopologyByExample.OpenProblems.Solutions.TbeOp1487`: `ℝ` with a connected Hausdorff group
topology in which every nonzero cyclic subgroup is dense, so that every closed subgroup is `{0}`
or the whole group.

S. N. Hudson (Pacific J. Math. 82 (1979), Example 1; read) states the existence of such a
topology on `ℝⁿ`, crediting J. Nienhuys (1971) and S. Rolewicz (1964) for `n = 1` (neither
read). The construction and proofs used here are our own argument and do not follow Hudson's
printed argument; they are described in `TopologyByExample.OpenProblems.Solutions.TbeOp1487`.
Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1911

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.Solutions.TbeOp1487

/-- **TBE-OP-1911.** There is an infinite Hausdorff abelian topological group all of whose
closed subgroups are connected. -/
theorem proved : At144AbelianGroupAllClosedSubgroupsConnected :=
  ⟨Multiplicative Witness, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, closedSubgroups_connected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1911
