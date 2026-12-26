---
name: Compact subsets of locally Hausdorff Rothberger spaces
kind: general
concerns:
  properties:
  - locally-hausdorff
  - rothberger
  - compact
  - scattered
status: lean
lean: TopologyByExample.CoverGames.preperfect_empty_of_compact
references:
  - {source: aurichi-2010-d-spaces, locator: "Proposition 5.5", note: "Compact Hausdorff spaces are Rothberger exactly when they are scattered."}
---
## Statement

Let $X$ be [locally Hausdorff](../properties/locally-hausdorff.md) and
[Rothberger](../properties/rothberger.md). Then every
[compact](../properties/compact.md) subspace of $X$ is
[scattered](../properties/scattered.md): each of its nonempty subsets has a
point isolated in that subset.

## Proof

Suppose $A\subseteq K\subseteq X$, where $K$ is compact and $A$ is
nonempty with no isolated points. We construct [adaptive open covers](adaptive-open-cover-selection.md)
whose selections cannot cover $K$.

The state is an open set $O$ meeting $A$, initially $X$. For each
$y\in X$ take an open Hausdorff neighbourhood $H$ of $y$. If $H$ misses
$O\cap A$, put $U_y=H$ and $V_y=O$. Otherwise $H\cap O\cap A$ is a
nonempty relatively open part of $A$, so it contains a point $z\ne y$.
Choose disjoint open neighbourhoods of $y$ and $z$ in $H$. Take the first
as $U_y$ and intersect the second with $O$ to obtain $V_y$. In either
case $V_y\subseteq O$ meets $A$ and $U_y$ misses $V_y\cap A$.

The space is [Menger](rothberger-implies-menger.md) and hence
[Lindelöf](menger-implies-lindelof.md). Present a countable subcover of
the $U_y$, repeating terms if necessary. A choice of $U_y$ changes the
state to $V_y$. By adaptive selection some play covers $X$. Finitely many
of its choices cover $K$ by compactness. The state after all these choices
still meets $A$ and its intersection with $A$ misses them all, a contradiction.
$\blacksquare$
