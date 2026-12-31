---
name: 'Anticompactness for countably tight sequentially discrete spaces under PFA'
kind: implication
hypotheses: [k1-hausdorff, countable-tightness, sequentially-discrete]
conclusion: anticompact
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.anticompact_of_pfa_kOneHausdorff
lean_proof: "TopologyByExample.CompactHausdorff.anticompact_of_pfa_kOneHausdorff (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Suppose
[every compact subspace is Hausdorff](../properties/k1-hausdorff.md).
If the space has [countable tightness](../properties/countable-tightness.md)
and is [sequentially discrete](../properties/sequentially-discrete.md),
then it is [anticompact](../properties/anticompact.md).

## Proof

Every compact subspace is Hausdorff and countably tight, hence
[sequentially compact](pfa-compact-countably-tight-sequentially-compact.md).
It is also sequentially discrete, so it is
[finite](sequentially-discrete-sequentially-compact-implies-finite.md). $\blacksquare$
