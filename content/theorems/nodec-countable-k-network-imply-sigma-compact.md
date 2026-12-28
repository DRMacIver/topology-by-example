---
name: Nodec spaces with a countable $k$-network are σ-compact
kind: implication
hypotheses: [nodec, countable-k-network]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.NodecSpace.sigmaCompact_of_kNetwork
---
## Statement

Every [nodec](../properties/nodec.md) space with a
[countable $k$-network](../properties/countable-k-network.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is $T_0$ and [nodec](kolmogorov-quotient-nodec.md), with a
[countable $k$-network](kolmogorov-quotient-countable-k-network.md).
It is therefore [countable](nodec-countable-k-network-t0-imply-countable.md)
and hence [σ-compact](countable-implies-sigma-compact.md).
This [gives σ-compactness of the space](kolmogorov-quotient-sigma-compact.md).
$\blacksquare$
