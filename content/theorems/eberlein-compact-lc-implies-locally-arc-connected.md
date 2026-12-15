---
name: A space that is Eberlein compact and $LC$ is locally arc connected
kind: implication
hypotheses:
- eberlein-compact
- lc
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T307
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T307 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is Eberlein compact](../properties/eberlein-compact.md) and [is $LC$](../properties/lc.md), then $X$ [is locally arc connected](../properties/locally-arc-connected.md).

## Proof

$X$ [is Corson compact](eberlein-compact-implies-corson-compact.md), [is Hausdorff](corson-compact-implies-t2.md), and [is locally path connected](lc-implies-locally-path-connected.md). Thus $X$ [is locally arc connected](hausdorff-locally-path-connected-implies-locally-arc-connected.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Eberlein compact and is $LC$.
* [The Cantor set](../spaces/cantor-set/index.md) is Eberlein compact and is not locally arc connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally arc connected.
