---
name: Products with a rigid factor having a point with dense neighbourhoods
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty, arg1.inseparable-point]
clauses:
  - [~arg1.rigid, ~arg2.t2, ~arg2.rigid, result.rigid]
  - [~arg1.rigid, ~arg2.t2, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.rigid, ~arg2.t2, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.rigid, ~arg2.t2, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
  - [~arg1.rigid, ~arg2.t2, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~arg1.rigid, ~arg2.t2, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
  - [~arg1.rigid, ~arg2.t2, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.rigid, ~arg2.t2, ~result.finitely-many-orbits, arg1.finite]
  - [~arg1.rigid, ~arg2.t2, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.rigid, ~arg2.t2, ~result.open-orbits, arg1.discrete]
  - [~arg1.rigid, ~arg2.t2, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.countable-dense-homogeneous]
status: lean
lean: TopologyByExample.HomeoGroups.ProductAction.inseparable
lean_proof: "TopologyByExample.HomeoGroups.ProductAction.inseparable (X := X) (Y := Y)"
---
## Statement

Let $X$ and $Y$ be nonempty, with $X$ [rigid](../properties/rigid.md).
Suppose $X$ is a space with a point $a$ whose open neighbourhoods are all dense
and $Y$ is [Hausdorff](../properties/t2.md).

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

## Proof

Every continuous map $f\colon X\to Y$ is constant. If $f(x)\ne f(a)$,
the preimages of disjoint neighbourhoods separate $x$ from $a$,
contradicting the density of every open neighbourhood of $a$.

The [product argument for a rigid Alexandrov factor](product-rigid-alexandrov.md)
uses only this constancy and rigidity once constancy has been established.
Every product homeomorphism is therefore of the form $(x,y)\mapsto(x,g(y))$,
and the group, orbit and density conclusions follow as there. $\blacksquare$
