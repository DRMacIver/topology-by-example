---
name: A space that is dyadic and $LC$ is locally injectively path connected
kind: implication
hypotheses:
- dyadic
- lc
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T637
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T637 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is dyadic](../properties/dyadic.md) and [is $LC$](../properties/lc.md), then $X$ [is locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

$X$ [is Hausdorff](dyadic-implies-t2.md) and [is locally path connected](lc-implies-locally-path-connected.md). Thus $X$ [is locally injectively path connected](hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is dyadic and is $LC$.
* [The Cantor set](../spaces/cantor-set/index.md) is dyadic and is not locally injectively path connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally injectively path connected.
