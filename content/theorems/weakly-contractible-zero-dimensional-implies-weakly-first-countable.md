---
name: A space that is weakly contractible and zero-dimensional is weakly first countable
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: weakly-first-countable
status: lean
lean: TopologyByExample.ForbiddenTriples.T254
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T254 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is weakly first countable](../properties/weakly-first-countable.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is second countable](indiscrete-implies-second-countable.md) and [is first countable](second-countable-implies-first-countable.md).

Thus $X$ [is weakly first countable](first-countable-implies-weakly-first-countable.md). $\blacksquare$

## Examples

* [The finite-support power of the fork](../spaces/fork-power/index.md) is weakly contractible and is not weakly first countable.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not weakly first countable and is zero-dimensional.
