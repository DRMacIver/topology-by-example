---
name: 'Isolated points in Čech-complete Rothberger spaces'
kind: implication
hypotheses: [cech-complete, rothberger, ~empty-space-property]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.CechCompleteSpace.isolated
cross_ids:
  pi-base: [T000642]
---
## Statement

Every nonempty Čech-complete Rothberger space has an isolated point.

## Proof

Write $X=\bigcap_n G_n$ with $G_n$ open in a compact Hausdorff
space $Y$. Suppose $X$ has no isolated points. Grow a binary tree of open
sets of $Y$ meeting $X$, starting with $Y$ at level zero. For a node $P$
at level $n$, choose two distinct points in $P\cap X$. By regularity and
Hausdorffness they have open neighbourhoods with disjoint closures inside
$P\cap G_n$. Use these as the children of $P$.

For each $n$ take the cover of $X$ by all open sets which, for every
node at level $n$, miss the closure of at least one of its children.
Indeed, a point lies outside at least one child closure at each node.
There are only finitely many nodes at this level, so the point has a
neighbourhood missing all these chosen closures.

Given one selection from each cover, follow a branch whose next node
always has closure disjoint from the current selection. Compactness gives
a point common to all the nested closures. It belongs to every $G_n$,
hence to $X$, and misses every selection. This contradicts the
Rothberger property. $\blacksquare$
