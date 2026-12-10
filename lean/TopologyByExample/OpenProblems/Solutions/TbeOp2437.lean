/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3974.Minimal
public import TopologyByExample.OpenProblems.Solutions.TbeOp3974.Properties

/-!
# TBE-OP-2437: a metabelian countably compact totally minimal group need not be compact

We prove `disproved : ¬ RecentProgress3Part1.MetabelianCountablyCompactTotallyMinimalIsCompact`,
a negative answer to the metabelian case of Question 8.17(ii) of Dikranjan and Megrelishvili's
survey *Minimality conditions in topological groups* (Recent Progress in General Topology III,
2014).

The witness is the group of `TBE-OP-3974`: the functions `ℝ → D`, with `D` the discrete
dihedral group of order six, that take values outside `{1, t}` (for a fixed reflection `t`) at
only countably many points, with the product topology. It is countably compact and totally
minimal (`TbeOp3974.group_countablyCompact`, `TbeOp3974.group_totallyMinimal`); it is
metabelian, hence solvable, and it is not compact, being a proper dense subgroup of the compact
product (`TbeOp3974.Properties`). The survey records that sequentially complete (in particular
countably compact) totally minimal abelian groups are compact, and that totally minimal
nilpotent groups of finite exponent are compact; the witness is not nilpotent.

The group and the proofs of countable compactness and total minimality were written by OpenAI's
Codex (GPT-6.2 Astra) for `TBE-OP-3974`; the metabelian and non-compactness lemmas and this
deduction were written by Claude. All were checked by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2437

open TopologyByExample.OpenProblems Solutions.TbeOp3974

/-- **TBE-OP-2437** fails: the dihedral-valued function group of `TBE-OP-3974` is metabelian,
countably compact and totally minimal, but not compact. -/
theorem disproved :
    ¬ RecentProgress3Part1.MetabelianCountablyCompactTotallyMinimalIsCompact := fun h ↦
  group_not_compactSpace
    (h group group_countablyCompact group_totallyMinimal group_isMetabelianGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp2437
