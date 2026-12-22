---
name: 'Noncompact ordinal spaces with a compact-open homeomorphism group are discrete'
kind: implication
hypotheses: [ordinal-space, compact-open-homeo-group, ~compact]
conclusion: discrete
status: lean
lean: TopologyByExample.OrdinalTopologySpace.discrete_of_compactOpenHomeoGroup
---
## Statement

If an [ordinal space](../properties/ordinal-space.md) is not [compact](../properties/compact.md) and its homeomorphisms form a
[topological group in the compact-open topology](../properties/compact-open-homeo-group.md), then it is
[discrete](../properties/discrete.md).

## Proof

Let $X$ be a noncompact ordinal space that is not discrete, with a well order that gives its topology. The sets
$\{y : y \le x\}$ are [compact and open](ordinal-space-implies-compact-open-basis.md), so $X$ has no greatest element. We show that inversion is not continuous at the identity.

Let $x$ be the least nonisolated point. It is the supremum of the sequence of the first points
$a_0 < a_1 < \cdots$ of $X$, where $a_0$ is the least element and $a_{k+1}$ is the successor of $a_k$.
Let $c \ge x$ and let $z_0 < z_1 < \cdots$ be the sequence of iterated successors of $c$, starting with the
successor $z_0$ of $c$. For $i \in \mathbb{N}$ define a bijection $f = f_{i,c}$ of $X$ by

$$f(a_k) = a_{k+1} \ (k \ge i), \qquad f(z_0) = a_i, \qquad f(z_{j+1}) = z_j \ (j \in \mathbb{N}),$$

and $f(y) = y$ for all other points $y$.

*Each $f$ is a homeomorphism.* All points $a_k$ and $z_j$ are isolated. Let $p$ be a nonisolated point, so that
$f(p) = p$, and let $b < p$. If $p = x$, then $f$ and $f^{-1}$ map the points of $(a_k, x]$ into $(b, x]$ for all
large $k$. If $x < p \le c$, then $f$ fixes every point of $(x, p]$. If $p > c$, then $z_j < p$ for every $j$, because
$p$ is a limit point. When $b < z_j$ for some $j$, both $f$ and $f^{-1}$ map $(z_{j+1}, p]$ into $(b, p]$. When
$b \ge z_j$ for every $j$, they fix every point of $(b, p]$. So $f$ and $f^{-1}$ are continuous at $p$.

*The maps $f_{i,c}$ converge to the identity in the compact-open topology* as $(i, c)$ increases in
$\mathbb{N} \times \{c : c \ge x\}$. Let $K$ be compact and $U$ open with $K \subseteq U$. Then $K$ has an upper bound
$c_0 \ge x$. If $x \in U$, then $a_k \in U$ for all large $k$. If $x \notin U$, then $x \notin K$, and since $K$ is
closed, $a_k \notin K$ for all large $k$. In both cases there is $i_0$ such that $a_{k+1} \in U$ whenever $k \ge i_0$
and $a_k \in K$. For $i \ge i_0$ and $c \ge c_0$, the only points of $K$ moved by $f_{i,c}$ are among the $a_k$ with
$k \ge i$. Hence $f_{i,c}(K) \subseteq U$.

*The inverses do not converge to the identity.* The set $L = \{y : y \le x\}$ is compact and open. For all $i$ and
$c$ we have $a_i \in L$ and $f_{i,c}^{-1}(a_i) = z_0 > c \ge x$, so $f_{i,c}^{-1}(L) \not\subseteq L$. $\blacksquare$
