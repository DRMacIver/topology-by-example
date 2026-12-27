---
name: Finite subsets of a totally path disconnected space cannot move along paths
kind: general
concerns:
  properties: [t2, totally-path-disconnected, connected, locally-path-connected]
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.finite_family_constant
---
## Statement

Let $X$ be Hausdorff and [totally path disconnected](../properties/totally-path-disconnected.md).
Let $T$ be locally path connected and suppose that $T$ is not the union
of two disjoint nonempty open sets. Assign to each $t\in T$ a finite
subset $F_t$ of $X$, with a common bound on their cardinalities.
Suppose that
$$
\{t\in T:F_t\cap U\ne\varnothing\}\text{ is open for every open }U\subseteq X
$$
and that $\{t\in T:x\in F_t\}$ is closed for every $x\in X$.
Then $F_s=F_t$ for all $s,t\in T$.

## Proof

If $T$ is empty the assertion is vacuous. Otherwise some value $A$
has maximum cardinality $n$. The set $D=\{t:F_t=A\}$ is closed,
since by maximality its defining condition amounts to $x\in F_t$
for every $x\in A$.

For each $x\in A$ choose an open neighbourhood $U_x$ of $x$ so that
these neighbourhoods are pairwise disjoint. The parameters for which
$F_t$ meets every $U_x$ form an open set $W$ containing $D$.
For $t\in W$ there must be exactly one point $g_x(t)$ of $F_t$ in
each $U_x$, accounting for all of $F_t$. Each $g_x$ is continuous on
$W$, since $g_x(t)\in V$ means that $F_t$ meets $U_x\cap V$.

Each point of $D$ has a path connected neighbourhood in $W$.
On this neighbourhood each $g_x$ is constant, since every path in
$X$ is constant. Thus $D$ is open as well as closed. Since $D$
is nonempty, [it contains all of $T$](preconnected-subset-clopen.md).
$\blacksquare$
