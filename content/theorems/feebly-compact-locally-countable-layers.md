---
name: Countable dense subcovers from locally countable families
kind: general
concerns:
  properties: [feebly-compact]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.dense_subfamily
---
## Statement

Let $X$ be [feebly compact](../properties/feebly-compact.md).
For each $n\in\mathbb N$ let $\mathcal B_n$ be a locally countable family of
subsets of $X$, so each point has a neighbourhood meeting only countably
many members of $\mathcal B_n$. If the interiors of the members of
$\bigcup_n\mathcal B_n$ cover $X$, some countable subfamily has dense union.

## Proof

Suppose otherwise. Start with no sets selected. At step $n$ take a point
outside the closure of the union of the sets selected so far. Choose a
nonempty open neighbourhood $V_n$ there disjoint from that union and
meeting only countably many members of each $\mathcal B_k$ for $k\le n$.
This takes only finitely many neighbourhood restrictions. Add all those
members to the selection, which thus remains countable.

By feeble compactness some point has every neighbourhood meeting
infinitely many $V_n$. It lies in the interior of a member $B$ of some
$\mathcal B_k$. Choose $k\le i<j$ with both $V_i$ and $V_j$ meeting $B$.
Then $B$ was selected at step $i$, so $V_j$ misses it, a contradiction.
$\blacksquare$
