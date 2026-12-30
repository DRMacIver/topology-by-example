---
name: 'If $\mathfrak b>\aleph_1$ and $2^{\aleph_1}>\mathfrak c$, separable normal nodec spaces with open orbits have countable $k$-networks'
kind: implication
hypotheses: [normal, separable, open-orbits, nodec]
conclusion: countable-k-network
axioms: [~bounding-number-aleph-one, ~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.normal_orbits
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md)
and [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every [separable](../properties/separable.md) [normal](../properties/normal.md)
[nodec](../properties/nodec.md) space with [open orbits](../properties/open-orbits.md)
has a [countable $k$-network](../properties/countable-k-network.md).

## Proof

The space has a
[countable network](large-bounding-normal-separable-nodec-countable-network.md).
Open orbits and the nodec property imply [$R_0$](nodec-open-orbits-imply-r0.md),
so normality gives [complete regularity](normal-r0-implies-completely-regular.md)
and hence [$R_1$](regular-implies-r1.md). Thus the network
[is a $k$-network](nodec-open-orbits-r1-countable-network-imply-countable-k-network.md). $\blacksquare$
