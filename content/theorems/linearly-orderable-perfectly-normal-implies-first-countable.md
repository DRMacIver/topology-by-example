---
name: Perfectly normal linearly orderable spaces are first countable
kind: implication
hypotheses: [perfectly-normal, linearly-orderable]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountable_of_linearlyOrderable_perfectlyNormal
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md)
[linearly orderable](../properties/linearly-orderable.md) space is
[first countable](../properties/first-countable.md).

## Proof

Fix an order inducing the topology. Each singleton $\{x\}$ is closed, so it is a
countable intersection of open sets. Inside each of these open sets take a
convex neighbourhood of $x$. Their finite intersections form a neighbourhood
base at $x$. Indeed, for any $b<x$ one of the chosen neighbourhoods misses
$b$, so by convexity it lies above $b$. Likewise for any $c>x$ some chosen
neighbourhood lies below $c$. This suffices since the open rays generate the
topology. $\blacksquare$
