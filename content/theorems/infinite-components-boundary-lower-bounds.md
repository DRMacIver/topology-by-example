---
name: Infinitely many components force unbounded finite boundary sizes
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.infinite_components_unbounded_boundaries
references:
- source: nadler-continuum-theory
  locator: 10.13, pp. 170–171 (finite order and component number)
---
## Statement

Let $X$ be a [connected](../properties/connected.md),
[locally connected](../properties/locally-connected.md)
[T₁](../properties/t1.md) space, and suppose $X \setminus \{p\}$ has infinitely
many connected components. For every $n \in \mathbb{N}$, there is an open
neighbourhood $U$ of $p$ such that every open set $V$ with
$p \in V \subseteq U$ has at least $n + 1$ boundary points.

## Proof

Choose $n + 1$ distinct connected components $C_0, \dots, C_n$ of
$X \setminus \{p\}$ and one point $x_i \in C_i$ from each. Since $X$ is T₁,
finite subsets are closed, so $U = X \setminus \{x_0, \dots, x_n\}$ is an open
neighbourhood of $p$.

Each $C_i$ has $p$ in its closure in $X$. Because $X$ is T₁, $X \setminus \{p\}$
is open in $X$, and local connectedness makes every connected component $C_i$
of $X \setminus \{p\}$ open in $X$. Moreover, $C_i$ is closed in
$X \setminus \{p\}$, so $\overline{C_i} \cap (X \setminus \{p\}) = C_i$. If
$p \notin \overline{C_i}$, then $\overline{C_i} = C_i$, making $C_i$ a nonempty
proper clopen subset of the connected space $X$ (proper because $p \notin C_i$),
a contradiction.

Now let $V$ be any open set with $p \in V \subseteq U$. Since
$p \in \overline{C_i}$, the open neighbourhood $V$ meets $C_i$. Because
$V \subseteq U$, we have $x_i \notin V$, so $V \cap C_i$ is a nonempty proper
open subset of the connected subspace $C_i$. Hence $V \cap C_i$ cannot also be
closed in $C_i$, so there exists a point $y_i \in C_i \setminus V$ in the
closure of $V \cap C_i$ in $C_i$, and therefore in $\overline{V} \setminus V = \partial V$.
Since the components $C_0, \dots, C_n$ are pairwise disjoint, the points
$y_0, \dots, y_n$ are $n + 1$ distinct points of $\partial V$. $\blacksquare$
