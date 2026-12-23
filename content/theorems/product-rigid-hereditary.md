---
name: Products with a rigid hereditarily connected factor
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.rigid, ~arg1.hereditarily-connected, ~arg2.t1, ~arg2.rigid, result.rigid]
  - [~arg1.rigid, ~arg1.hereditarily-connected, ~arg2.t1, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.rigid, ~arg1.hereditarily-connected, ~arg2.t1, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.rigid, ~arg1.hereditarily-connected, ~arg2.t1, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
  - [~arg1.rigid, ~arg1.hereditarily-connected, ~arg2.t1, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~arg1.rigid, ~arg1.hereditarily-connected, ~arg2.t1, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
  - [~arg1.rigid, ~arg1.hereditarily-connected, ~arg2.t1, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.rigid, ~arg1.hereditarily-connected, ~arg2.t1, ~result.finitely-many-orbits, arg1.finite]
  - [~arg1.rigid, ~arg1.hereditarily-connected, ~arg2.t1, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.rigid, ~arg1.hereditarily-connected, ~arg2.t1, ~result.open-orbits, arg1.discrete]
  - [~arg1.rigid, ~arg1.hereditarily-connected, ~arg2.t1, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.ProductAction.hereditary
lean_proof: "TopologyByExample.HomeoGroups.ProductAction.hereditary (X := X) (Y := Y)"
---
## Statement

Let $X$ and $Y$ be nonempty, with $X$ [rigid](../properties/rigid.md).
Suppose $X$ is [hereditarily connected](../properties/hereditarily-connected.md)
and $Y$ is [T₁](../properties/t1.md).

If the homeomorphism group of $Y$ is trivial, finite, countable, abelian,
torsion or a [topological group in the compact-open topology](../properties/compact-open-homeo-group.md),
the same holds for $X\times Y$. The
[homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md)
also passes from $Y$ to $X\times Y$.

If $X\times Y$ has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is finite and $Y$ has finitely many orbits.
If its [orbits are open](../properties/open-orbits.md), then $X$ is discrete.
If $Y$ is separable and $X\times Y$ is
[countable dense homogeneous](../properties/countable-dense-homogeneous.md),
then $X$ is countable dense homogeneous.

The same holds with the two factors exchanged.

## Proof

Every two points of $X$ are comparable in the specialisation preorder
since otherwise they form a discrete two-point subspace. Continuous
maps preserve this preorder, which on $Y$ is equality. Thus every
continuous map $X\to Y$ is constant.

The [product argument for a rigid Alexandrov factor](product-rigid-alexandrov.md)
uses only this constancy and rigidity once constancy has been established.
Every product homeomorphism is therefore of the form $(x,y)\mapsto(x,g(y))$,
and the group, orbit and density conclusions follow as there.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
