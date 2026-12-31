---
name: 'Reading neighbourhoods in powers of a leading-index group'
kind: general
concerns:
  properties: [countable, t1, homogeneous]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Leading.power_coordinates
---
## Statement

Let $G$ be a [leading-index group](../families/leading-index-groups/index.md)
with [$T_1$](../properties/t1.md) label space $X$ and root $r$.
For any index set $I$ and any $a\in G^I$ there is a continuous
$F_a:G^I\to X^I$ taking $a$ to the constant tuple with value $r$,
such that every neighbourhood of $a$ contains the inverse image of
a neighbourhood of $F_a(a)$.

## Proof

For a single coordinate with centre $b\in G$, define $f_b(b)=r$.
Give every upward step from $b$ its usual label, and give every
downward step the fixed label $e(0)\ne r$.

This map is locally constant off $b$ by the
[finite prefix argument](../families/leading-index-groups/values/zero-dimensional.md).
For each neighbourhood $U$ of $r$ we have
\[
 f_b^{-1}(U\setminus\{e(0)\})\subseteq N(b,U)
 \subseteq f_b^{-1}(U).
\]
The second inclusion gives continuity at $b$. The first gives the
required neighbourhood refinement since $U\setminus\{e(0)\}$ is
still a neighbourhood of $r$.

Take $F_a(y)_i=f_{a_i}(y_i)$. The coordinate maps are continuous,
and the refinements apply simultaneously in the finitely many
coordinates constrained by any basic product neighbourhood.
$\blacksquare$
