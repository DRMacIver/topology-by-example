---
name: Countable open subspaces of second-countable countable dense homogeneous spaces are discrete
kind: general
concerns:
  properties: [second-countable, countable-dense-homogeneous, countable, discrete]
status: lean
lean: TopologyByExample.CdhOrbits.discrete_of_countable_open
---
## Statement

Every [countable](../properties/countable.md) open subspace of a [second-countable](../properties/second-countable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space is [discrete](../properties/discrete.md).

## Proof

Let $x$ belong to a countable open set $U$. The images of $U$ under homeomorphisms cover the orbit $O$ of $x$. Since $O$ is second-countable, countably many of these images cover it, so $O$ is countable.

By the [orbit decomposition](cdh-orbit-decomposition.md), $O$ is open and countable dense homogeneous. Hence it is [discrete](countable-not-discrete-not-cdh.md), so $x$ is isolated in the whole space. $\blacksquare$
