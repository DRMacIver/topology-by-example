---
name: A space that is extremally disconnected and weakly contractible satisfies the countable chain condition
kind: implication
hypotheses:
- extremally-disconnected
- weakly-contractible
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.ForbiddenTriples.T435
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T435 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is extremally disconnected](../properties/extremally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [satisfies the countable chain condition](../properties/countable-chain-condition.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is hyperconnected](extremally-disconnected-connected-implies-hyperconnected.md). Thus $X$ [satisfies the countable chain condition](hyperconnected-implies-countable-chain-condition.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not satisfy the countable chain condition and is extremally disconnected.
* [The finite-support power of the fork](../spaces/fork-power/index.md) does not satisfy the countable chain condition and is weakly contractible.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is extremally disconnected and is weakly contractible.
