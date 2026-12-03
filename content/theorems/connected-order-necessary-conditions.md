---
name: Connected order topologies have no jumps or bounded gaps
kind: general
status: lean
lean: TopologyByExample.BookOrderTopology.connected_order_conditions
references:
  - {source: steen-seebach-2e, locator: 'Example 39, item 8, pp. 67–68'}
---
## Statement

Let $X$ be a linearly ordered set with its order topology. If $X$ is [connected](../properties/connected.md), then the order is dense, every nonempty subset bounded above has a least upper bound, and every nonempty subset bounded below has a greatest lower bound.

## Proof

*Density.* Suppose $a, b \in X$ satisfy $a < b$ with no element strictly between them. Then the open rays $\{x \in X : x < b\}$ and $\{x \in X : a < x\}$ are disjoint, nonempty (containing $a$ and $b$ respectively), and cover $X$, contradicting connectedness. Thus the order is dense.

*Least upper bounds.* Let $S \subseteq X$ be nonempty and bounded above, and let $U = \{u \in X : \forall s \in S,\, s \le u\}$ be the set of upper bounds of $S$. Then $U = \bigcap_{s \in S} \{x \in X : s \le x\}$ is closed, because each ray $\{x \in X : s \le x\}$ is the complement of the open ray $\{x \in X : x < s\}$.

Suppose $U$ has no least element. Then for every $u \in U$ there exists $v \in U$ with $v < u$, so the open ray $\{x \in X : v < x\}$ is an open neighbourhood of $u$ contained in $U$; hence $U$ is open as well as closed. Because $S$ is bounded above, $U$ is nonempty, so connectedness of $X$ forces $U = X$. Choosing $s \in S$, we have $s \in U$, so $s$ is an upper bound of $S$, and every $u \in U$ satisfies $s \le u$; thus $s$ is the least element of $U$, a contradiction. Therefore $U$ has a least element, which is the least upper bound of $S$.

*Greatest lower bounds.* Reversing the linear order on $X$ preserves the order topology and exchanges upper bounds with lower bounds, so every nonempty subset bounded below has a greatest lower bound. $\blacksquare$
