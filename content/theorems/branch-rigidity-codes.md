---
name: 'A countable record can specify at most one target ultrafilter'
kind: general
concerns:
  properties: [rigid, countable-pi-weight]
status: lean
lean: TopologyByExample.RigidTraces.unique_prescription
---
## Statement

Let $P=\mathbb N^{\mathbb N}$. For each $y\in P$ and free ultrafilter
$r$ on $\mathbb N$ fix an ultrafilter $q(y,r)$ on $P$ satisfying the
three conditions of the [shell construction](branch-shell-ultrafilters.md)
at $y$. Fix an ultrafilter $p$ on $P$ and a record
$(a_j,b_j)_{j\in\mathbb N}$ of pairs of points of $P$.
Write $B(U)=\{b_j:a_j\in U\}$. The record is *compatible* from $p$ to
an ultrafilter $q$ on $P$ if both conditions below hold for $q$.
At each fixed $y$ it is compatible from $p$ to $q(y,r)$ for
**at most one** $r$.

1. For every open $U\in p$, the set $B(U)$ is somewhere dense.
2. For every open $V\in q$, some open $U\in p$ satisfies
   $B(U)\subseteq\overline V$.

## Proof

If $r$ and $s$ are distinct, take $a\in r$ with $a^c\in s$. The
unions $V$ and $W$ of the shells $H_n(y)$ over $n\in a$ and over
$n\in a^c$ are disjoint open
sets belonging to the respective target filters.

Intersect the open source tests given by the second condition for
$V$ and $W$. The resulting open $U\in p$ has
$B(U)\subseteq\overline V\cap\overline W$. The latter closed set has
empty interior. Indeed, an open subset meeting $\overline V$ meets
$V$, and no point of $V$ lies in $\overline W$. This contradicts
the first condition. $\blacksquare$
