---
name: 'CW-complexes of countable extent have a countable $k$-network'
kind: implication
hypotheses: [cw-complex, countable-extent]
conclusion: countable-k-network
status: lean
lean: TopologyByExample.CWComplexes.cw_countableExtent_countableKNetwork
---
## Statement

Every [CW-complex](../properties/cw-complex.md) of
[countable extent](../properties/countable-extent.md) has a
[countable $k$-network](../properties/countable-k-network.md).

## Proof

Such a CW-complex is [separable](cw-complex-countable-extent-implies-separable.md),
hence [$\sigma$-compact](cw-complex-separable-implies-sigma-compact.md)
and therefore [hemicompact](cw-complex-sigma-compact-implies-hemicompact.md).
It is also [submetrizable](cw-complex-implies-submetrizable.md).
Together these last two properties [give a countable $k$-network](hemicompact-submetrizable-implies-countable-k-network.md).
$\blacksquare$
