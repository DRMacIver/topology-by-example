---
name: Homeomorphisms of products of countable connected T₁ spaces and continua
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~arg1.uniquely-homogeneous, ~arg2.uniquely-homogeneous, result.uniquely-homogeneous]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~arg1.compact-open-homeo-group, result.compact-open-homeo-group]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.countable-dense-homogeneous]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~arg1.finite-homeomorphism-group, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~arg1.countable-homeomorphism-group, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~arg1.abelian-homeomorphism-group, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~arg1.torsion-homeomorphism-group, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~arg1.homeomorphism-fixed-point-property, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~result.open-orbits, arg1.open-orbits]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~result.open-orbits, arg2.open-orbits]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~result.homogeneous, arg1.homogeneous]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~result.homogeneous, arg2.homogeneous]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~result.bihomogeneous, arg1.bihomogeneous]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~result.bihomogeneous, arg2.bihomogeneous]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~result.strongly-2-homogeneous, arg1.subsingleton, arg2.subsingleton]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~result.strongly-locally-homogeneous, arg2.subsingleton, arg1.discrete]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~result.strongly-locally-homogeneous, arg1.subsingleton, arg2.discrete]
  - [~arg1.connected, ~arg1.t1, ~arg1.countable, ~arg2.t2, ~arg2.connected, ~arg2.compact, ~arg1.separable, ~result.countable-dense-homogeneous, arg2.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.SplitProduct.sierpinski
lean_proof: "TopologyByExample.HomeoGroups.SplitProduct.sierpinski (X := X) (Y := Y)"
---
## Statement

Let $X$ be a nonempty [countable](../properties/countable.md)
[connected](../properties/connected.md) [T₁](../properties/t1.md) space.
Let $Y$ be a continuum, that is, a nonempty [compact](../properties/compact.md)
connected [Hausdorff](../properties/t2.md) space.

Every homeomorphism of $X\times Y$ is a product of homeomorphisms.
In particular, the following assertions hold.

* If both homeomorphism groups are finite, countable, abelian or torsion,
  then the homeomorphism group of $X\times Y$ has the same property.
  If the homeomorphism group of $X$ is a
  [topological group in the compact-open topology](../properties/compact-open-homeo-group.md),
  so is that of $X\times Y$.
* [Unique homogeneity](../properties/uniquely-homogeneous.md) and the
  [homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md)
  pass from the two factors to their product.
* [Homogeneity](../properties/homogeneous.md),
  [bihomogeneity](../properties/bihomogeneous.md),
  [finiteness of the orbit count](../properties/finitely-many-orbits.md)
  and [openness of all orbits](../properties/open-orbits.md) pass
  from the product to each factor.
* [Countable dense homogeneity](../properties/countable-dense-homogeneous.md)
  passes from the product to a factor if the other factor is separable.
* If the product is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md),
  one factor is a singleton. If the product is
  [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md),
  each factor is discrete whenever the other has at least two points.

The same holds with the two factors exchanged.

## Proof

A continuous map from $Y$ into $X$ partitions the continuum $Y$ into
countably many disjoint closed fibres. By [Sierpiński's theorem](sierpinski-theorem.md)
at most one fibre is nonempty. Conversely a continuous map from $X$ into
$Y$ has countable connected image. If the image contained two distinct
points, a continuous real-valued function separating those points would
map it onto a nondegenerate interval, contradicting countability.

For a homeomorphism of $X\times Y$, the first coordinate is therefore
constant on each $\{x\}\times Y$, and the second on each $X\times\{y\}$.
The same holds for the inverse. Thus the two coordinate maps are
homeomorphisms of the factors, giving the
[direct product description](product-split-alexandrov.md) and its
consequences for the action.

Finally, the compact-open homeomorphism group of the
[compact Hausdorff factor](compact-t2-implies-compact-open-homeo-group.md)
is a topological group. The coordinate maps are recovered continuously
by restriction and projection. Since $Y$ is locally compact, the reverse
operation of [forming their product](product-split-alexandrov-compact-open.md)
is also continuous, after interchanging the factors. This proves the
compact-open assertion.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
