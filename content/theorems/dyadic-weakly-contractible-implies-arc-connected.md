---
name: A space that is dyadic and weakly contractible is arc connected
kind: implication
hypotheses:
- dyadic
- weakly-contractible
conclusion: arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T167
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T167 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is dyadic](../properties/dyadic.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is arc connected](../properties/arc-connected.md).

## Proof

$X$ [is Hausdorff](dyadic-implies-t2.md) and [is path connected](weakly-contractible-implies-path-connected.md). Thus $X$ [is arc connected](hausdorff-path-connected-implies-arc-connected.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) is not arc connected and is dyadic.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not arc connected and is weakly contractible.
* [The unit interval](../spaces/unit-interval/index.md) is dyadic and is weakly contractible.
