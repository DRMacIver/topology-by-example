---
name: Open subsets of Peano continua are locally injectively path connected
kind: general
status: lean
lean: TopologyByExample.Peano.locallyInjectivelyPathConnectedSpace_open
references:
- source: nadler-continuum-theory
  locator: 8.24–8.25, p. 131
---
## Statement

Every open subset of a compact metrizable locally connected space is [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Let $X$ be a compact metrizable locally connected space and let $U \subseteq X$ be open. Any metric compatible with the topology of $X$ is complete because $X$ is compact, so $X$ is [completely metrizable](../properties/completely-metrizable.md). Being completely metrizable and locally connected, $X$ is [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md). Since $X$ is also Hausdorff, it is [locally injectively path connected](hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). As an open subspace of $X$, $U$ inherits [local injective path connectedness](open-embedding-locally-injectively-path-connected.md). $\blacksquare$

In particular, taking $U = X$, every Peano continuum (a nonempty compact connected metrizable locally connected space) is locally injectively path connected.
