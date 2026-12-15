---
name: A space that is Hausdorff and locally countable is totally path disconnected
kind: implication
hypotheses:
- t2
- locally-countable
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.a6_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a6_1 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is Hausdorff](../properties/t2.md) and [is locally countable](../properties/locally-countable.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Suppose a path joins distinct points of $X$. Since $X$ is Hausdorff,
the [path contains an arc](hausdorff-path-contains-arc.md), giving a
continuous injection $f\colon[0,1]\to X$. Take a countable neighbourhood
$U$ of $f(0)$. Its inverse image is countable by injectivity, yet it is
a neighbourhood of $0$ and so contains $[0,\varepsilon)$ for some
$0<\varepsilon<1$. This is impossible. $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is locally countable and is Hausdorff.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is locally countable and is not totally path disconnected.
* [The circle](../spaces/circle/index.md) is Hausdorff and is not totally path disconnected.
