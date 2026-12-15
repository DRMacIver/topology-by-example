---
name: A space that is weakly contractible and zero-dimensional is homogeneous
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T276
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T276 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is homogeneous](../properties/homogeneous.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is strongly 2-homogeneous](indiscrete-implies-strongly-2-homogeneous.md) and [is bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md).

Thus $X$ [is homogeneous](bihomogeneous-implies-homogeneous.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is not homogeneous and is weakly contractible.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not homogeneous and is zero-dimensional.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
