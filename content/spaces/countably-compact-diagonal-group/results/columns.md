---
name: 'Choosing columns while preserving the row condition'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.fuse_strip
order: 2
---
## Statement

Let $\mathcal A$ be a countable family satisfying the
[row condition](masks.md). Let $a_{ij}$ be an array in a first
countable space with each row tending to $z$, and let $g$ be a
continuous map to $K$ with $g(z)=0$. For a strictly increasing
$b:\mathbb N\to\mathbb N$ put
$$
 S_b=\{(i,b(n+1)): n\in\mathbb N,\ i\le b(n)\}.
$$
One can choose $b$ such that $a_{ij}$ converges cofinitely to $z$
on $S_b$ and adjoining $\{g(a_{ij}):(i,j)\in S_b\}$ to $\mathcal A$
preserves the row condition.

## Proof

Exhaust $\mathcal A$ by increasing finite subfamilies. Write $P_k$
for the union of the $k$th subfamily. Enumerate all triples $(k,i,m)$
of natural numbers. Take a decreasing local base $(U_n)$ at $z$.
Start with $b(0)=0$.

At step $n$, with request $(k,i,m)$, suppose row $i$ is available
for $P_k$. Choose a mask detecting $e_{(i,j)}$ for some $j\ge m$
and vanishing both on $P_k$ and on the finitely many $g$-values
selected so far. This is possible by
[finite insertion](masks.md). Retain this mask. For an unavailable
row there is no constraint.

Choose $b(n+1)>b(n)$ so that for every $\ell\le b(n)$ the point
$a_{\ell,b(n+1)}$ is in $U_n$ and all retained masks vanish on its
$g$-value. These finitely many conditions hold eventually by row
convergence and continuity. Select these entries of the column.

Each retained mask vanishes on every selected $g$-value, earlier
or later. Thus each $P_k$ augmented by all these values keeps all
its previously available rows. Every finite union from the enlarged
family is contained in such a set. Finally only finitely many
entries are selected before any given step, which gives cofinite
convergence. $\blacksquare$
