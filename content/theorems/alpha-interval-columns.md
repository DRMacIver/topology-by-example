---
name: 'The row bounds principle gives a cofinite scale of size $\aleph_2$'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.Principle.scale
---
## Statement

The [row bounds principle](alpha-scheduled-bounds.md) implies
that there is a [cofinite scale](alpha-interval-positive.md)
of cardinality $\aleph_2$.

## Proof

Fix witnesses $b,e,g$ to the principle. For each $s<\omega_2$ put
$$
 x_s(m)=m+\max\bigl(\{m\}\cup\{g_s(i)\mid i\le m\}\bigr).
$$
The maximum is nondecreasing, so $x_s$ is strictly increasing.

*Size.* Each $x_s$ dominates $g_s$ pointwise. Since any one
function [eventually dominates only countably many of the indexed
functions](alpha-scheduled-bounds.md), each $x_s$ occurs at
most countably often. The family $X=\{x_s\mid s<\omega_2\}$
therefore has size $\aleph_2$. Indeed, at most $\aleph_1$
distinct functions could account for at most $\aleph_1$ labels.
The [cardinal bounds from the principle](alpha-scheduled-cardinals.md)
give $\mathfrak b=\aleph_1$.

*The scale condition.* Fix a strictly increasing $z$ and use the
bound condition with $h(n,F)=z(n)+1$. Take the resulting delay
function $d$ and witnesses $n_j>j,F_j$ for each $j$. Put
$U=\{n_j\mid j\in\mathbb N\}$ and
$$
 t(m)=m+\max\bigl(\{0\}\cup\{z(i)+1\mid i\le m,\ i\in U\}\bigr).
$$
This strictly increasing function exceeds $z$ on the infinite set $U$.

If $s\notin\bigcup_j F_j$ and $i=n_j\ge d(s)$, the comparison at
$k=i$ gives $z(i)+1\le g_s(i)$. The finitely many values $z(i)+1$
for $i<d(s)$ are bounded by $m$ for all sufficiently large $m$.
Thus for all sufficiently large $m$ the maximum for $t(m)$ is
at most that for $x_s(m)$, giving $t\le^*x_s$. The exceptional
labels belong to a countable union of finite sets. This proves the
scale condition. $\blacksquare$

Under the [row bounds hypothesis](alpha-scheduled-bounds.md) the
extra inequality $\mathfrak c\le\aleph_2$ gives $|X|=\mathfrak c$,
since $X\subseteq\mathbb N^{\mathbb N}$. The scale then works
for [all triples in the analytic criterion](alpha-interval-analytic.md).
Using the list comparisons also gives a
[generalised tower of size $\aleph_2$](alpha-interval-tower.md).
