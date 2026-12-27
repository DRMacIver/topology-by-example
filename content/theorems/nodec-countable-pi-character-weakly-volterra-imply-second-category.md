---
name: 'Countable $\pi$-character and weak Volterra in nodec spaces'
kind: implication
hypotheses: [countable-pi-character, nodec, weakly-volterra]
conclusion: second-category
status: lean
lean: TopologyByExample.NodecSpace.secondCategory
---
## Statement

Every [weakly Volterra](../properties/weakly-volterra.md)
[nodec](../properties/nodec.md) space of
[countable $\pi$-character](../properties/countable-pi-character.md)
is of [second category](../properties/second-category.md).

## Proof

If it were meagre in itself, it could have no isolated point,
since a nowhere dense set misses every open singleton. Countable
$\pi$-character would then give
[resolvability](countable-pi-character-crowded-implies-resolvable.md),
contrary to the [weak Volterra criterion](nodec-weakly-volterra-criterion.md). $\blacksquare$
