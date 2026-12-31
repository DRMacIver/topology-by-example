---
name: 'Sequentiality in countably tight compactly coherent $R_1$ spaces under PFA'
kind: implication
hypotheses: [r1, k1-space, countable-tightness]
conclusion: sequential
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.sequential_of_pfa_r1_coherent
lean_proof: "TopologyByExample.CompactHausdorff.sequential_of_pfa_r1_coherent (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every
[compactly coherent](../properties/k1-space.md) [$R_1$](../properties/r1.md)
space $X$ of [countable tightness](../properties/countable-tightness.md)
is [sequential](../properties/sequential.md).

## Proof

The space is [compactly generated](k1-space-r1-implies-k2-space.md).
Its Kolmogorov quotient $Q$ is Hausdorff and
[countably tight](kolmogorov-quotient-countable-tightness.md).
It too is compactly generated. Indeed, if a set in $Q$ has closed
preimage under each continuous map from a compact Hausdorff space,
its preimage in $X$ passes the same test by composition. The quotient
property now gives closedness in $Q$.

Thus $Q$ is a [$k_3$-space](locally-hausdorff-k2-space-implies-k3-space.md).
The [sequentiality theorem for these spaces](pfa-k3-countably-tight-sequential.md)
applies, and [sequentiality lifts](kolmogorov-quotient-sequential.md)
from $Q$ to $X$. $\blacksquare$
