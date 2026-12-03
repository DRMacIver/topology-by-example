---
name: A partition into two nondegenerate connected sets
status: lean
lean: TopologyByExample.SuslinLine.not_biconnectedSpace
axioms:
- binary-souslin-tree
---
## Statement

The space $S$ is not biconnected.

## Proof

Fix $c \in S$. The rays $A = \{x \in S : x < c\}$ and $B = \{x \in S : x \ge c\}$ are disjoint subsets whose union is $S$. Each is order-convex, conditionally complete and densely ordered, so each is connected by the same supremum argument as for the [connectedness of $S$](../connected.md). Because $S$ is densely ordered without endpoints, both $A$ and $B$ contain more than one point. Thus $S$ is a disjoint union of two connected subsets each having at least two points, so $S$ is not biconnected. $\blacksquare$
