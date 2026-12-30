---
name: 'Subspaces of products of strongly Choquet spaces that match every point on countable sets of coordinates are strongly Choquet'
kind: general
concerns:
  properties: [strongly-choquet]
status: lean
lean: TopologyByExample.OrderedCantorPairs.Projects.strong
---
## Statement

Let $S$ be a subspace of an arbitrary product of
[strongly Choquet](../properties/strongly-choquet.md) spaces.
Suppose every product point can be matched on any countable set
of coordinates by a point of $S$. Then $S$ is strongly Choquet.

## Proof

The [full product is strongly Choquet](arbitrary-products-strongly-choquet.md).
Given a point of a nonempty $G_\delta$, choose about it a basic
cylinder inside each defining open set. Together these cylinders
use only countably many coordinates. A point of $S$ agreeing on all
of them belongs to the $G_\delta$. Apply
[inheritance by $G_\delta$-dense subspaces](strongly-choquet-gdelta-dense.md). $\blacksquare$
