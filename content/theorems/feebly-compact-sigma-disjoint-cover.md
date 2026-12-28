---
name: Open covers in countably many disjoint families
kind: general
concerns:
  properties: [feebly-compact, quasi-h-closed, sigma-disjoint-base]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.finite_disjoint_layers
---
## Statement

Let $\mathcal U=\bigcup_{k\in\mathbb N}\mathcal U_k$ be an open
cover of a [feebly compact](../properties/feebly-compact.md) space,
with each $\mathcal U_k$ pairwise disjoint. Then some finite
subfamily of $\mathcal U$ has closures covering the space.

## Proof

Suppose no finite subfamily suffices. Starting with no sets selected,
at stage $n$ take a nonempty open set outside the closures of all
previously selected members. Process the families $\mathcal U_0,\ldots,\mathcal U_n$
in order. If the current open set meets a member of the family,
select one such member and replace the open set by their intersection.
The resulting nonempty open set $V_n$ meets only selected members
of each $\mathcal U_k$ with $k\le n$, by disjointness.

By feeble compactness some point has every neighbourhood meeting
infinitely many $V_n$. Choose $U\in\mathcal U_k$ containing this
point. As soon as $U$ meets some $V_n$ with $n\ge k$, it has been
selected and misses every later $V_m$, a contradiction. $\blacksquare$
