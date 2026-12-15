---
name: A space that is dyadic and $LC$ is locally arc connected
kind: implication
hypotheses:
- dyadic
- lc
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T637
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T637 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is dyadic](../properties/dyadic.md) and [is $LC$](../properties/lc.md), then $X$ [is locally arc connected](../properties/locally-arc-connected.md).

## Proof

$X$ [is Hausdorff](dyadic-implies-t2.md) and [is locally path connected](lc-implies-locally-path-connected.md). Thus $X$ [is locally arc connected](hausdorff-locally-path-connected-implies-locally-arc-connected.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is dyadic and is $LC$.
* [The Cantor set](../spaces/cantor-set/index.md) is dyadic and is not locally arc connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally arc connected.
