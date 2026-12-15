---
name: A space that is weakly contractible and zero-dimensional is countably metacompact
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T252
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T252 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is countably metacompact](../properties/countably-metacompact.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is perfectly normal](indiscrete-perfectly-normal.md) and [is countably paracompact](perfectly-normal-implies-countably-paracompact.md).

Thus $X$ [is countably metacompact](countably-paracompact-implies-countably-metacompact.md). $\blacksquare$

## Examples

* [The countable nested interval model](../spaces/nested-interval/index.md) is not countably metacompact and is weakly contractible.
* [Balogh’s Dowker space](../spaces/balogh-dowker/index.md) is not countably metacompact and is zero-dimensional.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
