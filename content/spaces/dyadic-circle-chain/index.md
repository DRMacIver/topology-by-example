---
name: Dyadic chain of suspended circles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.Zigzag.nonempty}
lean:
  type: TopologyByExample.Zigzag.Space
  module: TopologyByExample.Spaces.Zigzag.Profile
forms:
  subject: the dyadic chain of suspended circles
---
## Definition

Write $S(X)$ for the [two-pole extension](../../operators/two-pole-extension.md)
of $X$. Put $Y=S(S(\mathbb S^1))$. Call the first two poles *inner*
and the last two *outer*. Let $f:Y\to Y$ act by $z\mapsto z^2$ on
the circle and fix all four poles. It is continuous since at each
step a neighbourhood of a new pole contains the entire old space.

For each $i\in\mathbb Z$ take two copies of $Y$, a vertex $V_i$
and an edge $E_i$, with points denoted by $v_i(x)$ and $e_i(x)$.
A set is open if its trace on every copy is open and, for every $i,x$,
it contains $e_i(x)$ whenever it contains $v_i(x)$ or $v_{i+1}(f(x))$.
These conditions are preserved by arbitrary unions and finite intersections.

## Description

This [simply connected](simply-connected.md) space has
[finitely many orbits](finitely-many-orbits.md) under its
homeomorphism group. Its third integral homology group is
[torsion-free](torsion-free-homology.md) and
[infinitely generated](finitely-generated-homology.md), yet
its [Euler characteristic vanishes](euler-characteristic-zero.md).
