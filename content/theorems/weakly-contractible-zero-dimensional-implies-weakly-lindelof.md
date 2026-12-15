---
name: A space that is weakly contractible and zero-dimensional is weakly Lindelöf
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T214
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T214 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is hyperconnected](indiscrete-implies-hyperconnected.md) and [satisfies the countable chain condition](hyperconnected-implies-countable-chain-condition.md).

Thus $X$ [is weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md). $\blacksquare$

## Examples

* [The radial metric space](../spaces/radial-metric/index.md) is weakly contractible and is not weakly Lindelöf.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not weakly Lindelöf and is zero-dimensional.
