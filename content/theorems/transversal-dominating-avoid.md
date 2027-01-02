---
name: 'Keeping infinitely many missed sets for each of fewer than $\mathfrak d$ sequences'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.DominatingMad.retain
---
## Statement

Let $Y$ be an infinite subset of a set $X$. Suppose that for each
$i\in I$ we have a sequence $(T^i_n)$ of pairwise disjoint subsets
of $X$ and an infinite $J_i\subseteq\mathbb N$. Assume $Y$ meets
each $T^i_n$ in a finite set and $|I|$ is less than the
[dominating number](bounding-dominating-splitting-numbers.md) $\mathfrak d$.

Some infinite $Z\subseteq Y$ misses infinitely many $T^i_n$ with
$n\in J_i$, for every $i$.

## Proof

Fix distinct $y_k\in Y$. For each $i,m$ choose $m+1$ distinct
indices in $J_i$ above $m$. The corresponding $m+1$ sets contain
only finitely many $y_k$ in total. Let $f_i(m)$ bound their indices $k$.

There is a function $g$ such that for each $i$ we have
$g(m)>f_i(m)$ for infinitely many $m$. Increasing $g$ pointwise
if necessary, make it strictly increasing. Put
$Z=\{y_{g(m)}:m\in\mathbb N\}$. Whenever $g(m)>f_i(m)$, only
the first $m$ points of $Z$ can belong to the $m+1$ sets selected
for $i,m$. Disjointness leaves one of them untouched, and its
index exceeds $m$. $\blacksquare$
