/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Colouring
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Discrete subspaces of C-spaces with an α-gap

The closed membership patterns of specialisation lower sets supply countable
neighbourhood bases on countable traces in the absence of an infinite discrete
subspace. Under OCA the same conclusion holds in the absence of an
uncountable discrete subspace. These countable bases suffice for α₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- A C-space with no infinite discrete subspace satisfies α₁. -/
theorem one_of_cSpace_noInfiniteDiscreteSubspace [CSpace X]
    [h : NoInfiniteDiscreteSubspace X] : Space .one X :=
  of_countably_generated (CSpace.countable_traces h.out)

/-- Under OCA a C-space of countable spread satisfies α₁. -/
theorem one_of_cSpace_countableSpread [CSpace X] [CountableSpread X]
    (oca : SetTheory.OCA) : Space .one X :=
  of_countably_generated (CSpace.countable_traces_of_oca oca)

end TopologyByExample.Alpha
