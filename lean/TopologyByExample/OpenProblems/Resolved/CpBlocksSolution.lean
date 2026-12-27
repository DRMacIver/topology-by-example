/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpBlocks
import TopologyByExample.OpenProblems.Resolved.CpBlocksPositive
import TopologyByExample.OpenProblems.Resolved.CpBlocksNegative

/-!
# Discrete selectivity can fail on passing to a larger domain

For Problems 37 and 41 in V. V. Tkachuk, *Cp-theory in 2022*, Questions
and Answers in General Topology 41 (2023), pp. 102, 104.

In X each term of a convergent sequence carries an uncountable block of
isolated points, with cocountable neighbourhoods at its attachment point.
Deleting just the terms of the sequence leaves the limit and all isolated
points. This dense subspace Y gives a discretely selective interval-valued
function space while the full domain X does not.

The dense subspace is the construction of G. Gruenhage and V. V. Tkachuk
with real-sized blocks, see Theorem 6 and Example 12 of Tkachuk's lecture
*Disjoint local π-bases and some selection properties*, Carolinas Seminar
on General Topology, February 2, 2024. We give the direct selection proof
and study the effect of adjoining the block limits.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpBlocks

/-- TBE-OP-3150. A dense subspace with a discretely selective function space
need not confer this property on the ambient domain. -/
public theorem op3150 : ¬ TkachukCpIDiscretelySelectiveUpwardDense :=
  fun h ↦ negative (h X Y inferInstance dense positive)

/-- TBE-OP-3151. The same counterexample applies to arbitrary subspaces. -/
public theorem op3151 : ¬ TkachukCpIDiscretelySelectiveUpwardSubspace :=
  fun h ↦ negative (h X Y inferInstance ⟨_, a.property⟩ positive)

end TopologyByExample.OpenProblems.Resolved.CpBlocks
