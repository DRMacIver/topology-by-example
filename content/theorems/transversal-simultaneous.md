---
name: 'Meeting countably many sets by one converging set'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.HasFull.simultaneous
---
## Statement

Let $(S_i)$ be disjoint countably infinite sets converging to $x$.
Suppose every [thinning](../properties/full-transversal-dichotomy.md)
has a full transversal converging to $x$. Call a set *large* for
these rows if it meets infinitely many of them in infinite sets.

For any sequence $(E_j)$ of large sets, some $A\subseteq\bigcup_i S_i$
converges to $x$ and meets every $E_j$ in an infinite set.

## Proof

Enumerate $\mathbb N^2$. At step $(j,k)$ choose a previously unused
index $i$ with $S_i\cap E_j$ infinite. Thin that row to this
intersection. Keep all unassigned rows unchanged. Take a convergent
full transversal $A$ of this thinning. The assignments for a fixed
$j$ give infinitely many distinct points of $A\cap E_j$ since the
rows are disjoint. $\blacksquare$
