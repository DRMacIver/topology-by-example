---
name: Dense isolated points without σ-compactness obstruct continuity of inversion
kind: general
status: lean
lean: TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact
concerns:
  properties: [t2, second-countable, sigma-compact, compact-open-homeo-group]
---
## Statement

Let $X$ be a [second-countable](../properties/second-countable.md) Hausdorff space whose isolated
points are dense. If $X$ is not [σ-compact](../properties/sigma-compact.md), then $X$ has no
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

*Two bad points.* If at most one point $p$ of $X$ lacked a compact neighbourhood, the interiors
of compact neighbourhoods of the other points would cover $X \setminus \{p\}$; a countable
subfamily suffices by second countability, so $X$ would be σ-compact. Hence there are distinct
points $x, x'$ without compact neighbourhoods. For such a point, any open neighbourhood $V$ and any
compact set $L$, the open set $V \setminus L$ is nonempty and so contains an isolated point.

*Failure of continuity of inversion.* The point $x$ is not isolated, so a sequence $a_n$ of isolated
points converges to $x$; put $K_0 = \{x\} \cup \{a_n\}$, a compact set not containing $x'$.
Choose disjoint open sets $W_0 \supseteq K_0$ and $U' \ni x'$. Suppose inversion were continuous.
Then some compact-open neighbourhood of the identity consists of homeomorphisms $h$ with
$h^{-1}(K_0) \subseteq W_0$, and it contains a neighbourhood determined by a compact set $K$ and an
open set $V \ni x$: it contains every homeomorphism that, at each point of $K$, either fixes the
point or keeps it inside $V$.

Choose $c = a_n \in V$, an isolated point $d \in V \setminus (K \cup K_0)$, and an isolated point
$b \in U' \setminus (K \cup \{d\})$. The three-cycle $c \mapsto d \mapsto b \mapsto c$, extended by
the identity, is a homeomorphism, since a permutation of finitely many isolated points is
continuous. It fixes every point of $K$ except possibly $c$, which it moves to $d$ inside $V$.
Hence its inverse maps $K_0$ into $W_0$, but the inverse sends $c \in K_0$ to $b \in U'$, outside
$W_0$. $\blacksquare$
