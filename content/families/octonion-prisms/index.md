---
name: 'Prisms over $G_2\times I$ and $S^1\times G_2\times I$'
parameters: 'a choice of group $G$ and a choice of attachments'
conditions:
  - id: alone
    statement: '$G=G_2$'
    lean: '(¬circle = true)'
  - id: product
    statement: '$G=S^1\times G_2$'
    lean: '(circle = true)'
  - id: plain
    statement: 'there are no oscillating cylinders'
    lean: '(o = true)'
  - id: oscillating
    statement: 'there is at least one oscillating cylinder'
    lean: '(¬o = true)'
  - id: single
    statement: 'there is exactly one attachment'
    lean: '(hf = true)'
  - id: symmetric
    statement: 'there are zero or two attachments'
    lean: '(¬hf = true)'
lean:
  binders: '(circle o hf : Bool)'
  space: TopologyByExample.OctonionPrisms.Space circle o hf
  module: TopologyByExample.Spaces.OctonionPrisms
forms:
  subject: 'a prism over $G_2\times I$ or $S^1\times G_2\times I$, with optional attachments'
---
## Definition

Let $G$ be the [octonion automorphism group $G_2$](../../spaces/octonion-automorphism-group/index.md)
or its product $S^1\times G_2$ with the [circle](../../spaces/circle/index.md).
Put $I=[0,1]$ and $Y=G\times I$.

Choose two vertices $x,y$ of a CW structure on $Y$ exchanged by a
fixed-point-free homeomorphism $r$ of $Y$. For example, take a vertex
$v$ of a CW structure on $G$ and use $x=(v,0)$ and $y=(v,1)$ in the
product structure. Choose $a\ne 1$ in $G$. For instance, the
[octonion multiplication formula](../../spaces/octonion-automorphism-group/index.md)
shows that $(b,c)\mapsto(b,-c)$ is an automorphism. Use this
automorphism with circle coordinate $1$ if the circle is present.
Since $G$ is [path connected](values/connected.md), take a path
$\gamma$ from the identity to $a$. Set
$$
r(u,t)=\bigl(\gamma(4t(1-t))u,1-t\bigr).
$$
Replacing each $\gamma(s)$ by its inverse gives the inverse map,
since $4t(1-t)$ is unchanged by reflection. At the ends $r$ just
exchanges the two copies of $G$. The only possible height of a fixed
point is $1/2$, where $r$ acts by left translation by $a$.

Form the prism $P=Y\times I$. Use one of four spaces.

* Take $P$ itself.
* Attach an arc by one endpoint to $(x,0)$.
* Attach an [oscillating mapping cylinder](../../spaces/oscillating-cylinder/index.md)
  to a vertex of a CW structure on $P$.
* Attach two such cylinders separately at $(x,0)$ and $(y,1)$.

For each cylinder identify the left endpoint of its base with the
specified vertex. Give each space the quotient topology.

## Description

Each space deformation retracts onto the copy of $G$ at interval
coordinates $(0,0)$. First lower the height in each attached cylinder
to zero and contract the base interval to its gluing point. In the
case of an arc, contract it to its attached endpoint. Now slide both
interval coordinates of $P$ to zero.

The group multiplication gives an [H-space structure](values/h-space.md)
on each space. Each has [torsion in fifth homology](values/torsion.md)
and a [torsion-free fundamental group](values/fundamental.md).
A single attachment forces [every homeomorphism to fix its gluing point](values/hfpp.md),
although [a continuous self-map can move every point](values/fpp.md).
With zero or two attachments there is a
[fixed-point-free homeomorphism](values/not-hfpp.md).
