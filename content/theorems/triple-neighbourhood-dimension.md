---
name: 'Three points obstruct covering dimension at most one'
kind: general
concerns:
  properties: [t1, dim-at-most-one]
status: lean
lean: TopologyByExample.HalfLineBridges.triple_obstruction
---
## Statement

Suppose a [$T_1$](../properties/t1.md) space $Y$ has three distinct
points $a,b,c$ such that every choice of one open neighbourhood of
each has nonempty triple intersection. Then $Y$ does not have
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Take the three open sets
$$
Y\setminus\{b,c\},\qquad Y\setminus\{a,c\},\qquad Y\setminus\{a,b\}.
$$
They cover $Y$. In any open shrinking which still covers $Y$, the first
set must contain $a$, the second $b$ and the third $c$. They therefore
meet, contradicting the existence of an open shrinking of multiplicity
at most two. $\blacksquare$
