/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.ReznichenkoExample
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# The product of two separable `ℝ₃`-factorizable paratopological groups need not be
`ℝ₃`-factorizable

Arhangel'skii and Tkachenko asked (*Topological Groups and Related Structures*, 2008, Open
Problem 8.5.9, case `i = 3`) whether the product of two separable regular `T₁` `ℝ₃`-factorizable
paratopological groups is `ℝ₃`-factorizable. E. Reznichenko's 2023 example answers it negatively;
we disprove
`ArhangelskiiTkachenkoGroups2.ProductTwoSeparableRThreeFactorizableParatopologicalGroups`.

His groups `G₂ = B(L(A])` and `H₂ = B(R[B))` (`ReznichenkoExample.lean`) are separable Hausdorff
topological groups, so regular `T₁` paratopological groups. They are Lindelöf, hence
`ℝ`-factorizable by Tkachenko's theorem; a factorization through a second-countable Hausdorff
topological group is one through a second-countable regular `T₁` paratopological group, so they are
`ℝ₃`-factorizable. Their product is not `ℝ₃`-factorizable: the factorization obstruction of
Reznichenko's Proposition 3, Corollary 1 and Proposition 2 only needs the target group to be
semitopological with a countable network.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5.
* O. Okunev, K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.
* A. Arhangel'skii, M. Tkachenko, *Topological Groups and Related Structures*, Atlantis Press,
  2008, Theorem 8.1.6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4419

/-- The product of two separable regular `T₁` `ℝ₃`-factorizable paratopological groups need not
be `ℝ₃`-factorizable. -/
theorem disproved : ¬ ProductTwoSeparableRThreeFactorizableParatopologicalGroups := by
  intro h
  obtain ⟨G, H, _, _, _, _, hG, hG2, hGs, -, hGR, hH, hH2, hHs, -, hHR, -, hGH⟩ :=
    FreeBoolean.exists_reznichenko_groups
  have hGp : IsParatopologicalGroup G := continuous_mul
  have hHp : IsParatopologicalGroup H := continuous_mul
  exact hGH (h G H hGp inferInstance inferInstance hGs
    (FreeBoolean.isRThreeFactorizableParatop_of_isRFactorizableGroup hGR)
    hHp inferInstance inferInstance hHs
    (FreeBoolean.isRThreeFactorizableParatop_of_isRFactorizableGroup hHR))

end TopologyByExample.OpenProblems.Solutions.TbeOp4419
