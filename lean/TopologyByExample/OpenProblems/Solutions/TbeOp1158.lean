/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.ReznichenkoStarLindelof
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Two star-Lindelöf groups whose product is not star-Lindelöf, in ZFC (Pearl P41)

M. Bonanzinga (Pearl, *Problems from Topology Proceedings*, 2003, Contributed Problems P41, citing
Bonanzinga and Matveev 1996) asks whether there is, in ZFC, a pair of star-Lindelöf topological
groups whose product is not star-Lindelöf; there a space is star-Lindelöf if every open cover `𝒰`
has a countable set `F` with `St(F, 𝒰)` the whole space. We prove
`PearlTopologyProceedings1.PearlP41ProductTwoStarLindelofGroupsNotStarLin` (with both groups
Hausdorff) with E. Reznichenko's Lindelöf groups `G₁ = B(L[A])` and `H₁ = B(R[B])`
(arXiv:2303.06369, Theorem 5(1)), whose product has a discrete family of `2^ω` nonempty open sets.

**The deduction is not stated in the literature.** Reznichenko does not discuss star-Lindelöf
spaces or this problem, and no published reference was found that records the answer. The
remaining step is elementary: a Lindelöf space is star-Lindelöf, and a space with an uncountable
locally finite family of pairwise disjoint nonempty clopen sets is not (`StarLindelof.lean`); in
the product the family consists of the preimages of the diagonal singletons under the product of
the retractions. The argument also works for the variant of star-Lindelöfness with countable
subfamilies of the cover in place of countable sets of points. See `ReznichenkoStarLindelof.lean`
for how the groups and retractions are formalized.

## References

* E. Pearl (ed.), *Problems from Topology Proceedings* (2003), Contributed Problems P41
  (M. Bonanzinga).
* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023, preprint), Proposition 2(1) and Theorem 5(1).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.FreeBoolean TopologyByExample.OpenProblems
  TopologyByExample.Dimension.ReznichenkoIso

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1158

/-- There are two star-Lindelöf Hausdorff groups whose product is not star-Lindelöf. -/
theorem proved : PearlTopologyProceedings1.PearlP41ProductTwoStarLindelofGroupsNotStarLin := by
  obtain ⟨A, B, hAB, hA, hB, -, hC⟩ := exists_okunevTamano_partition
  obtain ⟨hT₁, hL₁, hT₂, hL₂, hprod⟩ := lindelof_and_not_starLindelofSpace_prod hAB hA hB hC
  exact ⟨FreeBoolean (IsoSpace A B), FreeBoolean (IsoSpace B A), inferInstance,
    inferInstance, inferInstance, inferInstance, inferInstance, hT₁,
    StarLindelof.starLindelofSpace_of_lindelofSpace, inferInstance, hT₂,
    StarLindelof.starLindelofSpace_of_lindelofSpace, hprod⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1158
