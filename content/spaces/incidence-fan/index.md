---
name: Fan over a Boolean incidence space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.IncidenceFan.Space
  module: TopologyByExample.Spaces.IncidenceFan.Group
forms:
  subject: the fan over a Boolean incidence space
---
## Definition

Let $G=\bigoplus_{\mathbb N}\mathbb Z/2$ and give $X=G\times G$ an
[incidence topology](../../families/incidence-spaces/index.md).
Take a second copy of $X$, whose points we call leaves $x'$ for $x\in X$,
and a further point $\infty$. A set $U$ is open if it satisfies the
following conditions.

* $U\cap X$ is open in $X$.
* If $x\in U\cap X$ then $x'\in U$.
* If $\infty\in U$ then for each $i\in G$ the set $U$ contains all
  but finitely many leaves in the row $\{(i,j)':j\in G\}$.

These conditions are preserved by arbitrary unions and finite
intersections, since a finite union of finite exception sets is finite.

## Description

The space is [compact](compact.md) and [Fréchet–Urysohn](frechet-urysohn.md)
but [fails $\alpha_4$](alpha-4.md). Its homeomorphism group has
[finitely many orbits](finitely-many-orbits.md), and every
homeomorphism [squares to the identity](torsion-homeomorphism-group.md).
