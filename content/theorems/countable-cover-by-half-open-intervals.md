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

Let $W = \bigcup_{x \in X} (x, b_x)$ and $R = X \setminus W$. We find a countable
set $T_1$ with $W \subseteq \bigcup_{x \in T_1} [x, b_x)$, show that $R$ is
countable, and take $T = T_1 \cup R$.

*Countably many of the intervals $(x, b_x)$ cover $W$.* Give $W$ the subspace
topology. It is second countable, since
[subspaces of second countable spaces are second countable](subspace-second-countable.md),
and hence Lindelöf, since
[second countable spaces are Lindelöf](second-countable-implies-lindelof.md).
The open intervals $(x, b_x)$ form an open cover of $W$, so there is a countable
set $T_1$ with $W = \bigcup_{x \in T_1} (x, b_x)$.

*$R$ is countable.* If $x < y$ are points of $R$, then the intervals
$(x, b_x)$ and $(y, b_y)$ are disjoint. Otherwise some point lies above $y$ and
below $b_x$, so $y < b_x$ and $y \in (x, b_x) \subseteq W$, contrary to
$y \in R$. We split $R$ in two.

- *The points $x \in R$ with $(x, b_x)$ nonempty.* The intervals $(x, b_x)$ for
  these $x$ are pairwise disjoint nonempty open sets. A countable dense set
  exists, since
  [second countable spaces are separable](second-countable-implies-separable.md),
  and it meets each of these intervals in a point lying in no other. So these
  $x$ are countably many.
- *The points $x \in R$ with $(x, b_x)$ empty.* For such $x$ the set
  $\{s : s \le x\} = \{s : s < b_x\}$ is open. A countable base therefore
  contains a member $B_x$ with $x \in B_x \subseteq \{s : s \le x\}$, and $x$ is
  the greatest element of $B_x$. Hence $x \mapsto B_x$ is injective, and these
  $x$ are countably many.

*Conclusion.* The set $T = T_1 \cup R$ is countable. A point of $W$ lies in some
$(x, b_x) \subseteq [x, b_x)$ with $x \in T_1$, and each $x \in R$ lies in
$[x, b_x)$. So the intervals $[x, b_x)$, $x \in T$, cover $X$. $\blacksquare$
