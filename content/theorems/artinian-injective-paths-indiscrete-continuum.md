---
name: Large indiscrete subspaces in injectively path connected Artinian spaces
kind: general
concerns: {properties: [artinian, injectively-path-connected, nondegenerate, indiscrete, cardinality-c]}
status: lean
lean: TopologyByExample.ArtinianSpace.exists_indiscrete_continuum
---
## Statement

In a [nondegenerate](../properties/nondegenerate.md),
[injectively path connected](../properties/injectively-path-connected.md)
[Artinian](../properties/artinian.md) space, every nonempty open set contains an
[indiscrete](../properties/indiscrete.md) subspace of
[cardinality $\mathfrak c$](../properties/cardinality-c.md).

## Proof

The space is [Alexandrov](artinian-implies-alexandrov.md) and therefore
[locally injectively path connected](alexandrov-injectively-path-connected-implies-locally-injectively-path-connected.md).
It has [no isolated points](injectively-path-connected-isolated-implies-subsingleton.md).

Every nonempty open set contains a minimal nonempty open set $V$, by the
Artinian condition. By the [criterion for local injective path connectedness](artinian-local-injective-paths.md),
$V$ is indiscrete and, since it cannot be a singleton, has cardinality at
least $\mathfrak c$. Take any subset of $V$ of cardinality $\mathfrak c$.
It too is indiscrete. $\blacksquare$
