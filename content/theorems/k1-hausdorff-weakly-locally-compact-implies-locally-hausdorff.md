---
name: A space that is $k_1$-Hausdorff and weakly locally compact is locally Hausdorff
kind: implication
hypotheses:
- k1-hausdorff
- weakly-locally-compact
conclusion: locally-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.f17_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f17_1 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is $k_1$-Hausdorff](../properties/k1-hausdorff.md) and [is weakly locally compact](../properties/weakly-locally-compact.md), then $X$ [is locally Hausdorff](../properties/locally-hausdorff.md).

## Proof

Each $x\in X$ has a compact neighbourhood $K$ by weak local
compactness. The $k_1$-Hausdorff property makes $K$ Hausdorff in
its subspace topology, as required. $\blacksquare$

## Examples

* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) is $k_1$-Hausdorff and is not locally Hausdorff.
* [The circle](../spaces/circle/index.md) is $k_1$-Hausdorff and is weakly locally compact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not locally Hausdorff and is weakly locally compact.
