---
name: Actions on a finite space times an infinite rigid chain
kind: transfer
operator: product
clauses:
  - [~arg1.finite, ~arg1.t0, ~arg2.hereditarily-connected, ~arg2.rigid, ~arg1.finite-homeomorphism-group, arg2.finite, result.finite-homeomorphism-group]
  - [~arg1.finite, ~arg1.t0, ~arg2.hereditarily-connected, ~arg2.rigid, ~arg1.rigid, arg2.finite, result.rigid]
  - [~arg1.finite, ~arg1.t0, ~arg2.hereditarily-connected, ~arg2.rigid, ~arg1.abelian-homeomorphism-group, arg2.finite, result.abelian-homeomorphism-group]
  - [~arg1.finite, ~arg1.t0, ~arg2.hereditarily-connected, ~arg2.rigid, ~arg1.homeomorphism-fixed-point-property, arg2.finite, result.homeomorphism-fixed-point-property]
  - [~arg1.finite, ~arg1.t0, ~arg2.hereditarily-connected, ~arg2.rigid, ~result.nontrivial-point-stabilizers, arg2.finite, arg1.nontrivial-point-stabilizers]
exchange: true
status: lean
lean: TopologyByExample.RigidChainProduct.laws
---
## Statement

Let $X$ be a [finite](../properties/finite.md) [T₀](../properties/t0.md)
space and let $Y$ be infinite, [rigid](../properties/rigid.md) and
[hereditarily connected](../properties/hereditarily-connected.md).
Every homeomorphism of $X\times Y$ has the form
$(x,y)\mapsto(f(x),y)$ for a homeomorphism $f$ of $X$.

In particular the product has the same finite homeomorphism group
as $X$. Rigidity, [commutativity](../properties/abelian-homeomorphism-group.md),
the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
and [nontriviality of all point stabilizers](../properties/nontrivial-point-stabilizers.md)
agree between $X$ and the product.

The same holds with the two factors exchanged.

## Proof

Both factors are T₀, since [rigidity implies T₀](rigid-implies-t0.md).
Order points by $p\le q$ when $q\in\overline{\{p\}}$. In $Y$ this
is a linear order, as every pair is connected. In the product the
order is coordinatewise, and every homeomorphism preserves it.

Consider a vertical line $\{x\}\times Y$. Any two of its points
bound a linearly ordered interval. Their images therefore agree
in at least one coordinate. Otherwise the two remaining corners
of the rectangle they span would be incomparable points of the
image interval. If two images differ in their first coordinate,
all images must share the same second coordinate, since each
agrees with both of those images in at least one coordinate.
This would inject $Y$ into $X$.

Thus every vertical line maps into a vertical line. Applying the
same argument to the inverse shows that the lines are permuted.
The induced permutation of $X$ is a homeomorphism, as one sees
by restricting the map and its inverse to a horizontal section and
projecting. The map between any two corresponding vertical lines
gives a homeomorphism of $Y$, hence the identity. Conversely any
homeomorphism of $X$ acts on the first coordinate. The stabilizer
of $(x,y)$ then agrees with that of $x$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
