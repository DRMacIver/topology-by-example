---
name: A space that is sequentially discrete and weakly contractible satisfies the countable chain condition
kind: implication
hypotheses:
- sequentially-discrete
- weakly-contractible
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.ForbiddenTriples.T593
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T593 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [satisfies the countable chain condition](../properties/countable-chain-condition.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it satisfies the countable chain condition. $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not satisfy the countable chain condition and is sequentially discrete.
* [The finite-support power of the fork](../spaces/fork-power/index.md) does not satisfy the countable chain condition and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly contractible.
