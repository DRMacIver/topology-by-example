---
name: A space that is weakly contractible and zero-dimensional has countable extent
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: countable-extent
status: lean
lean: TopologyByExample.ForbiddenTriples.T354
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T354 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [has countable extent](../properties/countable-extent.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is second countable](indiscrete-implies-second-countable.md) and [is hereditarily separable](second-countable-implies-hereditarily-separable.md).

Thus $X$ [has countable extent](hereditarily-separable-implies-countable-extent.md). $\blacksquare$

## Examples

* [The radial metric space](../spaces/radial-metric/index.md) does not have countable extent and is weakly contractible.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not have countable extent and is zero-dimensional.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
