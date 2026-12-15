/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.SouslinBranchSpace
public import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace

/-!
# `L`-spaces with a point-countable base (TBE-OP-2130)

The statement of TBE-OP-2130 asserts a regular `T₁` hereditarily Lindelöf non-separable space with
a point-countable base. Szentmiklóssy's theorem
(`TopologyByExample.Szentmiklossy.separableSpace_of_pointCountable_base`) refutes it under
`MA(ℵ₁)`, which is certified by `TopologyByExample.Forcing.martinAxiomAleph1IndependentOfZFC`.

Conversely, the branch space of a binary Souslin tree
(`TopologyByExample.SuslinLine.BinarySouslinTree.Branch`) is such a space, so the statement holds
whenever a binary Souslin tree exists, certified by
`TopologyByExample.Forcing.binarySouslinTreeIndependentOfZFC`.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.ArhangelskiiLSpacePointCountable

/-- TBE-OP-2130, negated under `MA(ℵ₁)`: there is no regular hereditarily Lindelöf non-separable
space with a point-countable base. -/
theorem not_op2130 (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ PearlTopologyProceedings2.ArhangelskiiS16WeakChImpliesLSpacePointCountableBase := by
  rintro ⟨X, _, _, _, _, hns, B, hB, hpc⟩
  exact hns (Szentmiklossy.separableSpace_of_pointCountable_base hMA hB hpc)

/-- TBE-OP-2130 from a binary Souslin tree: its branch space is regular, `T₁`, hereditarily
Lindelöf, not separable and has a point-countable base. -/
theorem op2130_of_souslin (hT : SuslinLine.ExistsBinarySouslinTree) :
    PearlTopologyProceedings2.ArhangelskiiS16WeakChImpliesLSpacePointCountableBase := by
  obtain ⟨T⟩ := hT
  exact ⟨T.Branch, inferInstance, inferInstance, inferInstance, inferInstance,
    SuslinLine.BinarySouslinTree.not_separableSpace,
    _, SuslinLine.BinarySouslinTree.isTopologicalBasis_cone,
    SuslinLine.BinarySouslinTree.countable_cone_mem⟩

end TopologyByExample.OpenProblems.Solutions.ArhangelskiiLSpacePointCountable
