---
name: A space that is weakly contractible and zero-dimensional is a P-space
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: p-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T486
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T486 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is a P-space](../properties/p-space.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is a partition space](indiscrete-implies-partition-topology.md) and [is Alexandrov](partition-topology-implies-alexandrov.md).

Thus $X$ [is a P-space](alexandrov-implies-p-space.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) is not a P-space and is weakly contractible.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not a P-space and is zero-dimensional.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
