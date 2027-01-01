---
name: Compact antichains under first countability are countable or have size continuum
kind: general
concerns:
  properties: [compact, first-countable, t1, countable, cardinality-c]
status: lean
lean: TopologyByExample.compact_antichain_dichotomy
---
## Statement

Let $X$ be [first countable](../properties/first-countable.md) and let
$A$ be a [compact](../properties/compact.md) antichain for its
[specialisation preorder](../glossary/specialisation-preorder.md).
Then $A$ is [countable](../properties/countable.md) or has
[cardinality $\mathfrak c$](../properties/cardinality-c.md).
In the uncountable case a relatively closed subset of $A$ maps
continuously onto [Cantor space](../spaces/cantor-set/index.md).

## Proof

For $a\in A$, the closure of $\{a\}$ in $A$ consists of the points
of $A$ below $a$. Thus $A$ is [$T_1$](../properties/t1.md).
It inherits first countability, so by the
[cardinality bound for compact first-countable $T_1$ spaces](compact-first-countable-t1-implies-cardinality-at-most-c.md)
it has at most $\mathfrak c$ points.

The intersection of a countable open neighbourhood base at $a$ in
$A$ is $\{a\}$. Thus $A$ has [$G_\delta$ points](../properties/gdelta-points.md).
If it is uncountable, some relatively closed subset
[maps continuously onto Cantor space](compact-gdelta-points-cantor-image.md).
This gives the reverse inequality. $\blacksquare$

The upper bound occurs even for
[compact antichains below the terms of a single sequence](../spaces/power-nat-scott/results/compact-antichains.md)
in a second-countable Scott space. Other such antichains
[contain no Cantor copy](scott-antichains-without-cantor-copies.md).
In a first-countable locally compact Scott dcpo the
[closure always contains one](scott-cantor-antichain-closure.md)
when the compact antichain is uncountable.
