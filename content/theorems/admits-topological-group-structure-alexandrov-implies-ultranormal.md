---
name: A space that admits a topological group structure and is Alexandrov is ultranormal
kind: implication
hypotheses:
- admits-topological-group-structure
- alexandrov
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T150
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T150 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [admits a topological group structure](../properties/admits-topological-group-structure.md) and [is Alexandrov](../properties/alexandrov.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is locally path connected](alexandrov-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is a P-space](alexandrov-implies-p-space.md). It follows that $X$ [is completely regular](admits-group-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is zero-dimensional](p-space-regular-zero-dimensional.md).

It follows that $X$ [is paracompact](locally-connected-zero-dimensional-implies-paracompact.md), [is normal](paracompact-regular-implies-normal.md), and [is basically disconnected](p-space-implies-basically-disconnected.md). It follows that $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) admits a topological group structure and is Alexandrov.
* [The circle](../spaces/circle/index.md) admits a topological group structure and is not ultranormal.
* [The pseudocircle](../spaces/pseudocircle/index.md) is Alexandrov and is not ultranormal.
