---
name: 'A countable record can specify at most one target ultrafilter'
kind: general
concerns:
  properties: [rigid, countable-pi-weight]
status: lean
lean: TopologyByExample.RigidTraces.unique_target
---
## Statement

Let $P=\mathbb N^{\mathbb N}$. For each $y\in P$ and free ultrafilter
$r$ fix $q(y,r)$ as in the [shell construction](branch-shell-ultrafilters.md).
Fix an ultrafilter $p$ on $P$ and a record $(a_j,b_j)_{j\in\mathbb N}$
of pairs of branches. Write $B(U)=\{b_j:a_j\in U\}$.

At each fixed $y$ there is **at most one** $r$ for which both
conditions hold.

1. For every open $U\in p$, the set $B(U)$ is somewhere dense.
2. For every open $V\in q(y,r)$, some open $U\in p$ satisfies
   $B(U)\subseteq\overline V$.

## Proof

If $r$ and $s$ are distinct, take $a\in r$ with $a^c\in s$. The
shell unions $V$ and $W$ indexed by $a$ and $a^c$ are disjoint open
sets belonging to the respective target filters.

Intersect the open source tests given by the second condition for
$V$ and $W$. The resulting open $U\in p$ has
$B(U)\subseteq\overline V\cap\overline W$. The latter closed set has
empty interior. Indeed, an open subset meeting $\overline V$ meets
$V$, and no point of $V$ lies in $\overline W$. This contradicts
the first condition. $\blacksquare$
