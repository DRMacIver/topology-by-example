---
name: A space that admits a topological group structure and is basically disconnected is zero-dimensional
kind: implication
hypotheses:
- admits-topological-group-structure
- basically-disconnected
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T619
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T619 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [admits a topological group structure](../properties/admits-topological-group-structure.md) and [is basically disconnected](../properties/basically-disconnected.md), then $X$ [is zero-dimensional](../properties/zero-dimensional.md).

## Proof

$X$ [is completely regular](admits-group-implies-completely-regular.md) and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). Thus $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) admits a topological group structure and is basically disconnected.
* [The circle](../spaces/circle/index.md) admits a topological group structure and is not zero-dimensional.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is basically disconnected and is not zero-dimensional.
