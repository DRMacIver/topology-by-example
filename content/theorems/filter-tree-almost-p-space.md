---
name: 'The filter tree of a proper filter is an almost P-space exactly when countable intersections of filter members are nonempty'
kind: general
concerns: {properties: [almost-p-space, gdelta-space, has-isolated-point]}
status: lean
lean: TopologyByExample.FilterTree.almost_p_iff
---
## Statement

A [filter tree](filter-tree-monotonically-normal.md) for a proper
filter $\mathcal F$ is an [almost P-space](../properties/almost-p-space.md)
if and only if every sequence of members of $\mathcal F$ has
nonempty intersection.

## Proof

If the intersection condition holds, take $s\in\bigcap_n U_n$
with the $U_n$ open. Choose a basic star at $s$ inside each $U_n$.
A common allowed label gives a whole child cone in the intersection.
In particular every nonempty $G_\delta$ has interior.

Conversely, if some sequence of filter members has empty intersection,
the corresponding stars at the root intersect in the root singleton.
That singleton has empty interior because the filter is proper. $\blacksquare$
