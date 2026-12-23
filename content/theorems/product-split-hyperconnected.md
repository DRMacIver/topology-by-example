---
name: Homeomorphisms of products with a hyperconnected Noetherian factor
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~arg1.finite-homeomorphism-group, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~arg1.countable-homeomorphism-group, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~arg1.abelian-homeomorphism-group, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~arg1.torsion-homeomorphism-group, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~arg1.homeomorphism-fixed-point-property, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~result.open-orbits, arg1.open-orbits]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~result.open-orbits, arg2.open-orbits]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~result.homogeneous, arg1.homogeneous]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~result.homogeneous, arg2.homogeneous]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~result.bihomogeneous, arg1.bihomogeneous]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~result.bihomogeneous, arg2.bihomogeneous]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~result.strongly-2-homogeneous, arg1.subsingleton, arg2.subsingleton]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~result.strongly-locally-homogeneous, arg2.subsingleton, arg1.discrete]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~result.strongly-locally-homogeneous, arg1.subsingleton, arg2.discrete]
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~arg1.separable, ~result.countable-dense-homogeneous, arg2.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.SplitProduct.hyperconnected
lean_proof: "TopologyByExample.HomeoGroups.SplitProduct.hyperconnected (X := X) (Y := Y)"
---
## Statement

Let $X$ be a nonempty [hyperconnected](../properties/hyperconnected.md),
[Noetherian](../properties/noetherian.md), [uniquely homogeneous](../properties/uniquely-homogeneous.md)
[T₁](../properties/t1.md) space and $Y$ a nonempty
[connected](../properties/connected.md) [Hausdorff](../properties/t2.md) space.

If $Y$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md),
then so does $X\times Y$. If $X$ is separable and $X\times Y$ is
[countable dense homogeneous](../properties/countable-dense-homogeneous.md),
then $Y$ is countable dense homogeneous.

If both homeomorphism groups are finite, countable, abelian or torsion,
then the homeomorphism group of $X\times Y$ has the same property.
If both spaces have the [homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md),
then so does the product.

Each of the following properties passes from $X\times Y$ to both factors.

* [Finitely many orbits](../properties/finitely-many-orbits.md)
* [Open orbits](../properties/open-orbits.md)
* [Homogeneity](../properties/homogeneous.md)
* [Bihomogeneity](../properties/bihomogeneous.md)

If $X\times Y$ is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md),
one factor is a singleton. If it is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md),
each factor is discrete whenever the other has at least two points.

The same holds with the two factors exchanged.

## Proof

The [fibre argument for hyperconnected factors](product-hyperconnected-uniquely-homogeneous.md)
shows that every homeomorphism of $X\times Y$ acts as $f\times g$.
Indeed, hyperconnectedness forces the second coordinate to be independent
of $x$. The action on each fibre varies continuously in the compact-open
topology and the [homeomorphism group of $X$ is discrete](noetherian-t1-uniquely-homogeneous-compact-open-homeo-group.md)
in that topology. Thus connectedness of $Y$ forces the same action
on every fibre.

Now apply the [direct product argument](product-split-alexandrov.md).
Once the maps act separately, the group assertions, orbit and
homogeneity conclusions use only that each factor is nonempty and T₀.
For the compact-open topology, discreteness of the first group again
allows the first coordinate map to be fixed when checking continuity
of $(f,g)\mapsto f\times g$. Restriction and projection give a continuous
inverse.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
