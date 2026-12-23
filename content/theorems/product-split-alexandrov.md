---
name: Homeomorphisms of products with a connected T₀ Alexandrov factor
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~arg1.uniquely-homogeneous, ~arg2.uniquely-homogeneous, result.uniquely-homogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~arg1.uniquely-homogeneous, ~arg1.compact-open-homeo-group, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.countable-dense-homogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~arg1.finite-homeomorphism-group, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~arg1.countable-homeomorphism-group, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~arg1.abelian-homeomorphism-group, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~arg1.torsion-homeomorphism-group, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~arg1.homeomorphism-fixed-point-property, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.open-orbits, arg1.open-orbits]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.open-orbits, arg2.open-orbits]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.homogeneous, arg1.homogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.homogeneous, arg2.homogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.bihomogeneous, arg1.bihomogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.bihomogeneous, arg2.bihomogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.strongly-2-homogeneous, arg1.subsingleton, arg2.subsingleton]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.strongly-locally-homogeneous, arg2.subsingleton, arg1.discrete]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.strongly-locally-homogeneous, arg1.subsingleton, arg2.discrete]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~arg1.separable, ~result.countable-dense-homogeneous, arg2.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.SplitProduct.alexandrov
lean_proof: "TopologyByExample.HomeoGroups.SplitProduct.alexandrov (X := X) (Y := Y)"
---
## Statement

Let $X$ and $Y$ be nonempty [connected](../properties/connected.md) spaces.
Suppose $X$ is [T₀](../properties/t0.md) and [Alexandrov](../properties/alexandrov.md),
and $Y$ is [T₁](../properties/t1.md).

If both factors are [uniquely homogeneous](../properties/uniquely-homogeneous.md),
then so is $X\times Y$. If $X$ is uniquely homogeneous and both factors
have [compact-open topological homeomorphism groups](../properties/compact-open-homeo-group.md),
so does the product. If the product is
[countable dense homogeneous](../properties/countable-dense-homogeneous.md),
then each factor is countable dense homogeneous whenever the other is separable.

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

Every continuous map $X\to Y$ is constant because the point fibres are
closed and arbitrary unions of closed subsets of $X$ are closed. Thus
the fibres are clopen, and connectedness gives the claim.
For a homeomorphism $h$ of the product it follows that the second
coordinate of $h(x,y)$ depends only on $y$. The same holds for the inverse,
so $h(x,y)=(f_y(x),g(y))$ where $g$ is a homeomorphism of $Y$ and each
$f_y$ is a homeomorphism of $X$. The coordinate maps and their inverses
are continuous by restriction and projection.

Write $p\le q$ if $p$ lies in the closure of $\{q\}$. The smallest open
neighbourhood of $p$ is then its upper set. For fixed $x$ and $b$, the maps
$y\mapsto f_y(x)$ and $y\mapsto f_y^{-1}(f_b(x))$ are continuous. For the
second, take the first coordinate of $h^{-1}(f_b(x),g(y))$. Hence near $b$,
$$
f_b(x)\le f_y(x),\qquad x\le f_y^{-1}(f_b(x)).
$$
Applying $f_y$ to the second inequality and using antisymmetry gives
$f_y(x)=f_b(x)$. This locally constant function is constant on $Y$.

All product homeomorphisms therefore have the form $f\times g$, and
all such pairs act. The group is the direct product, which gives the
algebraic assertions. In the torsion case the product of the two orders
annihilates the pair. Fixed points combine in pairs. Given the image of
one point, unique homogeneity of each factor determines both maps.
Orbits are products of orbits and project openly onto them. Projecting
a homeomorphism that matches or interchanges a pair gives the corresponding
homeomorphisms on each factor. To match two countable dense sets in one
factor, take their products with a common countable dense set in the
other, match the products and project.

Equality of first coordinates is preserved, ruling out strong
2-homogeneity when both factors have two distinct points. For strong
local homogeneity, suppose $Y$ has at least two points and take a proper
nonempty open $W$ in $Y$. For any $x\in X$ and $y\in W$ take an open
neighbourhood of $(x,y)$ in $X\times W$ on which homeomorphisms supported
there act transitively. Each fixes an entire copy of $X$ outside
$X\times W$, so its first coordinate is the identity. Thus the
neighbourhood projects onto $\{x\}$, which is open. The same argument
works in the other direction since each factor is T₀.

Finally suppose $X$ is uniquely homogeneous and both homeomorphism groups
are topological in the compact-open topology. The inequalities above
apply also to the family of all homeomorphisms of $X$ indexed by their
own group. Evaluation at a fixed point and inversion are continuous, so
evaluation at a point is locally constant. It is injective by unique
homogeneity. Thus the first group is discrete.

Restriction to a fixed slice followed by projection recovers each
coordinate continuously in the compact-open topology. Conversely, for
fixed $f$ the map $g\mapsto f\times g$ is continuous by
[extension by the identity](product-compact-open-homeo-group-second-factor.md)
and postcomposition with $f\times\operatorname{id}_Y$. Discreteness of
the first group gives joint continuity. The compact-open topology is
therefore the product group topology.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
