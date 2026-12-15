---
name: A space that is weakly contractible and zero-dimensional is para-Lindelöf
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: para-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T208
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T208 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is para-Lindelöf](../properties/para-lindelof.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is compact](indiscrete-implies-compact.md) and [is paracompact](compact-implies-paracompact.md).

Thus $X$ [is para-Lindelöf](paracompact-implies-para-lindelof.md). $\blacksquare$

## Examples

* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is not para-Lindelöf and is weakly contractible.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not para-Lindelöf and is zero-dimensional.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
