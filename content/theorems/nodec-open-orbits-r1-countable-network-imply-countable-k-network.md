---
name: 'R₁ nodec spaces with open orbits and a countable network have a countable $k$-network'
kind: implication
hypotheses: [open-orbits, r1, countable-network, nodec]
conclusion: countable-k-network
status: lean
lean: TopologyByExample.NodecDensity.upgrade
---
## Statement

Every [R₁](../properties/r1.md) [nodec](../properties/nodec.md)
space with [open orbits](../properties/open-orbits.md) and a
[countable network](../properties/countable-network.md)
has a [countable $k$-network](../properties/countable-k-network.md).

## Proof

The Kolmogorov quotient [has a countable network](kolmogorov-quotient-countable-network.md)
and [is anticompact](nodec-open-orbits-compact-classes.md), so
[has a countable $k$-network](anticompact-countable-network-implies-countable-k-network.md).
This property [passes back from the quotient](kolmogorov-quotient-countable-k-network.md). $\blacksquare$
