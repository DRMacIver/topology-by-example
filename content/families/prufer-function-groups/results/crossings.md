---
name: 'A continuous function separates two slopes only countably often'
order: 1
status: lean
lean: TopologyByExample.PrueferFunction.exceptional
---
## Statement

Let $Y$ be second countable and Hausdorff, $f:P_A\to Y$ continuous
and $s>0$. Then
$$
\{a\in A:f([a,0])\ne f([a,s])\}
$$
is countable.

## Proof

Choose a countable base for $Y$. If the values at $[a,0]$ and
$[a,s]$ differ, they lie in disjoint basic open sets $U,V$.
For each such pair, apply the
[crossing argument](../../prufer-surfaces/results/crossings.md)
to the disjoint open sets $f^{-1}(U),f^{-1}(V)$. Only countably many
centres can occur for that pair. There are only countably many pairs.
$\blacksquare$
