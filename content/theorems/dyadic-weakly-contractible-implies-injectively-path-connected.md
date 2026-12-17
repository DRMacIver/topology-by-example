---
name: A space that is dyadic and weakly contractible is injectively path connected
kind: implication
hypotheses:
- dyadic
- weakly-contractible
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T167
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T167 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is dyadic](../properties/dyadic.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is injectively path connected](../properties/injectively-path-connected.md).

## Proof

$X$ [is Hausdorff](dyadic-implies-t2.md) and [is path connected](weakly-contractible-implies-path-connected.md). Thus $X$ [is injectively path connected](hausdorff-path-connected-implies-injectively-path-connected.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) is not injectively path connected and is dyadic.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not injectively path connected and is weakly contractible.
* [The unit interval](../spaces/unit-interval/index.md) is dyadic and is weakly contractible.
