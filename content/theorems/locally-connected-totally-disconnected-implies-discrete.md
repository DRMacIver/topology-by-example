---
name: Locally connected, totally disconnected spaces are discrete
kind: implication
hypotheses: [locally-connected, totally-disconnected]
conclusion: discrete
cross_ids:
  pi-base: [T000108, T000863]
status: lean
lean: TopologyByExample.discreteTopology_of_locallyConnectedSpace
references:
  - {source: steen-seebach-2e, locator: "p. 32", note: "observes that only discrete spaces are both totally disconnected and locally connected"}
---
## Statement

Every [locally connected](../properties/locally-connected.md),
[totally disconnected](../properties/totally-disconnected.md) space is
[discrete](../properties/discrete.md).

## Proof

Let $X$ be locally connected and totally disconnected, and let $x \in X$. The
component of $x$ in the open set $X$ is open, by an equivalent form of
[local connectedness](../properties/locally-connected.md), and it is $\{x\}$, by
an equivalent form of [total disconnectedness](../properties/totally-disconnected.md).
So every one-point set is open, and $X$ is discrete. $\blacksquare$
