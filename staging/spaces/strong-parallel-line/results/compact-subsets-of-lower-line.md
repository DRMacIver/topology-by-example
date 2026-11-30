---
name: Compact subsets of the lower line are countable
status: lean
lean: TopologyByExample.StrongParallelLine.countable_of_isCompact_of_subset_lowerLine
order: 4
---
## Statement

Every compact subset of $X$ contained in the lower line $A$ is countable.

## Proof

Let $K \subseteq A$ be compact in $X$. Since [the identity map $X \to D$ is continuous](finer-than-double-arrow.md),
$K$ is compact in $D$. For each $p \in K$ we find a rational $q_p > \pi(p)$ with $q_p < \pi(r)$ for
every $r \in K$ with $r > p$.

Let $p = (x, 0)$. The ray $\{s : s > p\}$ is closed in $D$: it is empty if $x = 1$, and otherwise
it equals the closed ray $\{s : s \ge (x, 1)\}$, since no point lies strictly between $(x, 0)$ and
$(x, 1)$. So $K \cap \{s : s > p\}$ is compact in $D$. If it is empty, any rational $q_p > x$ will do.
Otherwise it has a least element $m$, since a nonempty compact subset of a linearly ordered space
has one. Then $m \in A$, say $m = (y, 0)$, and $m > p$ gives $y > x$. Choose a rational $q_p$ with
$x < q_p < y$. Every $r \in K$ with $r > p$ satisfies $r \ge m$, so $\pi(r) \ge y > q_p$.

The map $p \mapsto q_p$ on $K$ is strictly increasing: if $p < r$ in $K$, then
$q_p < \pi(r) < q_r$. So it is injective, and $K$ is countable. $\blacksquare$
