---
name: A space that is weakly contractible and zero-dimensional is subparacompact
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: subparacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T198
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T198 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is subparacompact](../properties/subparacompact.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is second countable](indiscrete-implies-second-countable.md), [is Lindelöf](second-countable-implies-lindelof.md), and [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md).

Thus $X$ [is subparacompact](ultraparacompact-implies-subparacompact.md). $\blacksquare$

## Examples

* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is not subparacompact and is weakly contractible.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not subparacompact and is zero-dimensional.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
