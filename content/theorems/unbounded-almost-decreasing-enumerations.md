---
name: 'Unbounded enumerations of almost decreasing sets of integers'
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_unbounded_tower_of_eq_or_lt
---
## Statement

Suppose $\mathfrak t=\mathfrak b$ or $\mathfrak b<\mathfrak d$,
where these are the [tower number](../axioms/tower-number-aleph-one.md),
[bounding number](../axioms/bounding-number-aleph-one.md) and
[dominating number](../axioms/dominating-number-aleph-one.md).
There is an unbounded family $(f_i)_{i<\mathfrak b}$ of strictly
increasing maps $\mathbb N\to\mathbb N$ for
[eventual domination](bounding-dominating-splitting-numbers.md)
such that, for $i<j$, the set $f_j[\mathbb N]\setminus f_i[\mathbb N]$
is finite.

## Proof

Fix a [bounding scale](bounding-scales.md)
$(u_i)_{i<\mathfrak b}$.

*The case $\mathfrak t=\mathfrak b$.*
Construct the ranges $T_i=f_i[\mathbb N]$ by transfinite recursion,
making them strictly decreasing modulo finite sets. At step $i$ the
earlier sets have an infinite pseudo-intersection $P$ by the
definition of $\mathfrak t$. Take $P=\mathbb N$ when $i=0$. Split
$P$ into two infinite sets and choose a strictly increasing
enumeration $f_i$ of a subset of the first one with $f_i(n)\ge u_i(n)$
for every $n$. This is possible by successive choices, and the
unused second set ensures strict decrease. A bound on the $f_i$
would bound the $u_i$.

*The case $\mathfrak b<\mathfrak d$.*
Choose a strictly increasing $g$ that no $u_i$ eventually dominates.
Indeed the scale is too small to dominate every function, and a
function escaping it can be increased to a strictly increasing one.
Put
$$
T_i=\{n:u_i(n)<g(n)\}.
$$
Each $T_i$ is infinite. If $i<j$ then $u_i(n)<u_j(n)$ eventually,
so $T_j\setminus T_i$ is finite. Let $f_i$ enumerate $T_i$ in
increasing order. Then
$$
u_i(n)\le u_i(f_i(n))<g(f_i(n)).
$$
If $h$ eventually dominated each $f_i$, the function $g\circ h$
would eventually dominate each $u_i$, a contradiction. $\blacksquare$
