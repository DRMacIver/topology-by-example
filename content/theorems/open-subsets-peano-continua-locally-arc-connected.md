---
name: Open subsets of Peano continua are locally arc connected
kind: general
status: lean
lean: TopologyByExample.Peano.locallyInjectivelyPathConnectedSpace_open
references:
- source: nadler-continuum-theory
  locator: 8.24–8.25, p. 131
---
## Statement

Every open subset of a compact metrizable locally connected space is [locally arc connected](../properties/locally-arc-connected.md).

## Proof

Let $X$ be a compact metrizable locally connected space and let $U \subseteq X$ be open. Any metric compatible with the topology of $X$ is complete because $X$ is compact, so $X$ is [completely metrizable](../properties/completely-metrizable.md). Being completely metrizable and locally connected, $X$ is [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md). Since $X$ is also Hausdorff, it is [locally arc connected](hausdorff-locally-path-connected-implies-locally-arc-connected.md). As an open subspace of $X$, $U$ inherits [local arc connectedness](open-embedding-locally-arc-connected.md). $\blacksquare$

In particular, taking $U = X$, every Peano continuum (a nonempty compact connected metrizable locally connected space) is locally arc connected.
