---
name: A filter criterion for the Alster property
kind: general
concerns: {properties: [alster]}
status: lean
lean: TopologyByExample.Alster.iff_filter
---
## Statement

A space is [Alster](../properties/alster.md) if and only if every proper countably complete filter
has a proper countably complete refinement containing all neighbourhoods
of some compact set.

Here countable completeness means closure under countable intersections.
A refinement contains every member of the given filter.

## Proof

Let $\mathcal F$ be such a filter on an Alster space. Consider all
$G_\delta$ sets whose complements belong to $\mathcal F$. A countable
subfamily cannot cover the space, since the intersection of the complements
would be empty. Thus some compact $K$ cannot be covered by finitely many
sets in the family.

Adjoin to $\mathcal F$ all open sets containing $K$ and close under countable
intersections and supersets. The resulting filter is proper. Otherwise
some countable intersection of open sets containing $K$ misses a member of
$\mathcal F$. That intersection would belong to the family and contain $K$.

Conversely suppose a family as in the Alster definition has no countable
subcover. The complements generate a proper countably complete filter.
Refine it as in the statement, and let $K$ be the compact set obtained.
Cover $K$ by a finite union $G$ of members of the family. This union is
$G_\delta$, since finite unions distribute over countable intersections
with a countable set of index tuples. Each open set in a representation
of $G$ as a countable intersection contains $K$, so $G$ belongs to the
refinement. Its complement belongs to the original filter, a contradiction. $\blacksquare$
