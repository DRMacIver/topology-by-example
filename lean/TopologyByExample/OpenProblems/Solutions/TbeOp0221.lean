/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Product

/-!
# The product of two sober dcpos need not be sober

Problem TBE-OP-0221 (Zhao, *Directed complete posets determined by Scott closed set lattices and
related work*, Questions Answers Gen. Topology 40 (2022), Problem 10) asks whether the product
of two dcpos whose Scott spaces are sober has a sober Scott space (for the Scott topology of the
product order, not the product topology). Miao, Xi, Jia, Li and Zhao answered no, with an
explicit pair of sober dcpos. This file formalizes a version of their construction.

* `B` (`TbeOp0221/Basic.lean`) is a poset of tops with, below each top, copies of a forest of
  numbers and words; a number or word of a copy also lies below further tops, at the same
  level or the next. Its directed sets are described in `TbeOp0221/Directed.lean`, and
  approximation of tops by sets of tops in `TbeOp0221/Approx.lean`.
* For a family `σ` of injective sequences of tops, `Ext σ` (`TbeOp0221/Ext.lean`) adds to `B` a
  chain below each sequence and a global top. It is a dcpo, and its Scott space is sober as soon
  as no irreducible, approximation-closed set of tops meets no chain infinitely often
  (`TbeOp0221/ExtSober.lean`, `TbeOp0221/Reduction.lean`).
* `P₁` uses one top per level, `P₂` one top per block at a fixed level; both are sober
  (`TbeOp0221/Comb.lean`).
* In `P₁ × P₂` the lower set of the diagonal tops is Scott-closed and irreducible (through the
  irreducibility of `B`, `TbeOp0221/BIrred.lean`) without a greatest element
  (`TbeOp0221/Product.lean`).

The construction follows the paper in its poset `B` and its two chain extensions, with all pairs
of indices allowed for the copies. The sobriety proofs are organized differently, around
approximation-closed sets of tops.

## Main result

* `disproved`: the product of two sober dcpos need not be sober.

The arXiv version of the paper of Miao, Xi, Jia, Li and Zhao (arXiv:2408.08587v4) and Zhao's
problem article were read directly in writing these files; the journal version of the paper was
not consulted.

## References

* D. Zhao, *Directed complete posets determined by Scott closed set lattices and related work*,
  Questions Answers Gen. Topology 40 (2022), 91–106, Problem 10.
* H. Miao, X. Xi, X. Jia, Q. Li, D. Zhao, *Products of two sober dcpo's need not be sober*,
  arXiv:2408.08587.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open TopologyByExample.OpenProblems.QagtPartQ3

/-- The product of two dcpos with sober Scott spaces need not have a sober Scott space. -/
theorem disproved : ¬ ZhaoProductOfSoberDcposIsSober := fun h ↦
  not_sober_prod (h P₁ P₂ (Ext.isDcpo σ₁_injective) (Ext.isDcpo σ₂_injective) P₁_sober P₂_sober)

end TopologyByExample.OpenProblems.Solutions.TbeOp0221
