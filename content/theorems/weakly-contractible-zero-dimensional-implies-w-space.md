---
name: A space that is weakly contractible and zero-dimensional is a $W$-space
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: w-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T247
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T247 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is a $W$-space](../properties/w-space.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is second countable](indiscrete-implies-second-countable.md) and [is first countable](second-countable-implies-first-countable.md).

Thus $X$ [is a $W$-space](first-countable-implies-w-space.md). $\blacksquare$

## Examples

* [The finite-support power of the fork](../spaces/fork-power/index.md) is not a $W$-space and is weakly contractible.
* [Arens space](../spaces/arens-space/index.md) is not a $W$-space and is zero-dimensional.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
