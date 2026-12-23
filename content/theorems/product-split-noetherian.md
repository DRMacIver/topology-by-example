---
name: Homeomorphisms of products with a connected Noetherian factor
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~arg1.uniquely-homogeneous, ~arg2.uniquely-homogeneous, result.uniquely-homogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.countable-dense-homogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~arg1.finite-homeomorphism-group, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~arg1.countable-homeomorphism-group, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~arg1.abelian-homeomorphism-group, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~arg1.torsion-homeomorphism-group, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~arg1.homeomorphism-fixed-point-property, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~result.open-orbits, arg1.open-orbits]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~result.open-orbits, arg2.open-orbits]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~result.homogeneous, arg1.homogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~result.homogeneous, arg2.homogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~result.bihomogeneous, arg1.bihomogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~result.bihomogeneous, arg2.bihomogeneous]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~result.strongly-2-homogeneous, arg1.subsingleton, arg2.subsingleton]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~result.strongly-locally-homogeneous, arg2.subsingleton, arg1.discrete]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~result.strongly-locally-homogeneous, arg1.subsingleton, arg2.discrete]
  - [~arg1.connected, ~arg1.t0, ~arg1.noetherian, ~arg2.t2, ~arg2.connected, ~arg1.separable, ~result.countable-dense-homogeneous, arg2.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.SplitProduct.noetherian
lean_proof: "TopologyByExample.HomeoGroups.SplitProduct.noetherian (X := X) (Y := Y)"
---
## Statement

Let $X$ and $Y$ be nonempty [connected](../properties/connected.md)
spaces. Suppose $X$ is [T₀](../properties/t0.md) and
[Noetherian](../properties/noetherian.md), and $Y$ is
[Hausdorff](../properties/t2.md).

If $Y$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md),
so does $X\times Y$.
If both factors are [uniquely homogeneous](../properties/uniquely-homogeneous.md),
then so is the product. If the product is
[countable dense homogeneous](../properties/countable-dense-homogeneous.md),
then each factor is countable dense homogeneous whenever the other is separable.

If both homeomorphism groups are finite, countable, abelian or torsion,
the product group has the corresponding property. If both spaces have the
[homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md),
so does $X\times Y$.

Each of the following properties passes from the product to both factors.

* [Finitely many orbits](../properties/finitely-many-orbits.md)
* [Open orbits](../properties/open-orbits.md)
* [Homogeneity](../properties/homogeneous.md)
* [Bihomogeneity](../properties/bihomogeneous.md)

If $X\times Y$ is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md),
one factor is a singleton. If it is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md),
each factor is discrete whenever the other has at least two points.

The same holds with the two factors exchanged.

## Proof

Every continuous map from $X$ to $Y$ is constant. Indeed, every subset
of its image is compact, hence closed. So this connected image is discrete.
Consequently the second coordinates of a homeomorphism $h$ of $X\times Y$
and of its inverse depend only on $y$. Thus $h$ permutes the fibres and
has the form
$$
h(x,y)=(f_y(x),g(y)),
$$
where $f_y$ and $g$ are homeomorphisms of $X$ and $Y$, respectively.
The maps $(y,x)\mapsto f_y(x)$ and $(y,x)\mapsto f_y^{-1}(x)$ are
continuous, the latter being the first coordinate of $h^{-1}(x,g(y))$.

Fix $b\in Y$ and an open set $U\subseteq X$. Both $U$ and
$W=f_b^{-1}[U]$ are compact. Hence by the tube lemma the inclusions
$$
f_y[W]\subseteq U,\qquad f_y^{-1}[U]\subseteq W
$$
hold throughout some neighbourhood of $b$. This makes $f_y^{-1}[U]$
locally constant in $y$, hence constant by connectedness. Since the
open sets distinguish points of $X$, all $f_y$ agree.

Now every homeomorphism acts separately on the coordinates. The
[direct product argument](product-split-alexandrov.md) gives the
algebraic, fixed point, orbit and homogeneity assertions. The first
factor is locally compact since every neighbourhood is compact.
Thus [assembling the two maps is continuous](product-split-alexandrov-compact-open.md)
in the compact-open topologies. Restriction and projection recover
the maps continuously, and the
[first group is topological](noetherian-implies-compact-open-homeo-group.md).
This proves the compact-open assertion.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
