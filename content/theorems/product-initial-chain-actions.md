---
name: Symmetries of products with a long initial chain
kind: general
concerns:
  properties: [artinian, t0, finite, connected, rigid, homeomorphism-fixed-point-property,
    finite-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group,
    nontrivial-point-stabilizers]
lean: TopologyByExample.InitialChain.actions
status: lean
---
## Statement

Let $X$ be a finite T₀ space and $Y$ an Artinian T₀ space.
Order points by $x\le y$ if $y\in\overline{\{x\}}$.
Suppose $Y$ begins with a chain of $|X|+2$ points below all its other
points.

* If both factors have the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md),
  so does their product.
* If both homeomorphism groups are finite, trivial or
  [torsion](../properties/torsion-homeomorphism-group.md), the group
  of the product has the corresponding property.
* If both groups are [abelian](../properties/abelian-homeomorphism-group.md)
  and either $X$ is connected or one factor is rigid, the group of
  the product is abelian.
* If $Y$ is rigid and all [point stabilizers](../properties/nontrivial-point-stabilizers.md)
  of the product are nontrivial, all point stabilizers of $X$ are nontrivial.

## Proof

A homeomorphism [permutes the vertical lines](product-initial-chain-vertical-lines.md).
It therefore has the form $(x,y)\mapsto(f(x),g_x(y))$ with
$f$ a homeomorphism of $X$ and $g_x$ a homeomorphism of $Y$.
Indeed, projecting its restriction to a horizontal section gives
the continuous first coordinate map $f$, and restricting to each
vertical line gives $g_x$. The inverse gives continuous inverses.

Choose a fixed point $x$ of $f$ and then a fixed point of $g_x$
to obtain a fixed point in the product whenever the factors have
the stated property. If both groups are finite there are just
finitely many choices of these maps. For rigid $Y$ each $g_x$
is the identity, giving the assertions about rigidity and stabilizers.
For torsion take a positive power fixing each vertical line setwise,
then take a common multiple of the periods of its finitely many
restrictions.

For comparable $x,x'$ the points $g_x(y)$ and $g_{x'}(y)$ are
comparable and in the same orbit, so
[they coincide](artinian-ordinal-sum-actions.md). Thus $x\mapsto g_x(y)$
is locally constant, being constant on each least open neighbourhood.
For connected $X$ there is therefore just one map $g$ to consider
for each homeomorphism of the product. Commutativity follows
coordinate by coordinate. If $X$ is rigid the same argument applies
on each vertical line separately. $\blacksquare$
