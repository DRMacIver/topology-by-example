---
name: Countable closures in the circle matrix construction
kind: general
concerns:
  properties: [countable, compact-sets-countable]
status: lean
lean: TopologyByExample.Alpha.Torus.Input.countable_closure
---
## Statement

If $S\subseteq K$ is countable and contains zero, then the closure
of every countable subset of
[$E(S)$](circle-matrix-sequential-copies.md) is countable.

## Proof

For a countable set $D$ choose representations of its elements in
the form $(x,0)+\sum_i w(i)r_i$. Let $J$ be the countable union of
the supports of these coefficient vectors.

Take $p\in\overline D$ with coefficient vector $w$. Suppose
$w(i)\ne 0$ for some $i\notin J$. Choose a row $j$ with
$v_j(i)=1/(2w(i))$ modulo one and $v_j(k)=0$ on
$(J\cup\operatorname{supp}w)\setminus\{i\}$. By symmetry every
member of $D$ has second component zero at $j$. This closed condition
fails at $p$, where that coordinate is $1/2$, a contradiction.

Thus each such $w$ has support in $J$. There are only countably many
finitely supported integer vectors on a countable set, and countably
many choices of $x\in S$. $\blacksquare$
