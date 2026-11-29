---
name: Countably many half-open intervals cover a second countable linear order
kind: general
status: lean
lean: TopologyByExample.exists_countable_forall_mem_Ico
concerns:
  properties: [second-countable, linearly-orderable]
---
## Statement

Let $X$ be a linearly ordered set whose order topology is second countable, and
suppose that each $x \in X$ is assigned a point $b_x > x$. Then there is a
countable set $T \subseteq X$ such that the intervals
$[x, b_x) = \{y : x \le y < b_x\}$, $x \in T$, cover $X$.

## Proof

Let $W = \bigcup_{x \in X} (x, b_x)$ and $R = X \setminus W$.

*Countably many of the intervals $(x, b_x)$ cover $W$.* Give $W$ the subspace
topology. It is second countable, by the theorem that
[subspaces of second countable spaces are second countable](subspace-second-countable.md),
hence Lindelöf, since
[second countable spaces are Lindelöf](second-countable-implies-lindelof.md).
The open intervals $(x, b_x)$ form an open cover of $W$, so there is a
countable set $T_1$ with $W = \bigcup_{x \in T_1} (x, b_x)$.

*$R$ is countable.* If $x < y$ are points of $R$, the intervals $(x, b_x)$ and
$(y, b_y)$ are disjoint: otherwise $y < b_x$, so $y \in (x, b_x) \subseteq W$.

- The points $x \in R$ with $(x, b_x)$ nonempty are countably many: the
  intervals $(x, b_x)$ are pairwise disjoint nonempty open sets, a countable
  dense set (which exists since
  [second countable spaces are separable](second-countable-implies-separable.md))
  meets each of them, and no point of it lies in two of them.
- The points $x$ with $(x, b_x)$ empty are countably many: for such $x$ the set
  $\{s : s \le x\} = \{s : s < b_x\}$ is open, so a countable base contains a
  member $B_x$ with $x \in B_x \subseteq \{s : s \le x\}$; then $x$ is the
  greatest element of $B_x$, so $x \mapsto B_x$ is injective.

*Conclusion.* The countable set $T = T_1 \cup R$ will do: a point of $W$ lies
in some $(x, b_x) \subseteq [x, b_x)$ with $x \in T_1$, and each $x \in R$ lies
in $[x, b_x)$. $\blacksquare$
