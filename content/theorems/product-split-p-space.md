---
name: Homeomorphisms of products with a hyperconnected P-space
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~arg1.finite-homeomorphism-group, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~arg1.countable-homeomorphism-group, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~arg1.abelian-homeomorphism-group, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~arg1.torsion-homeomorphism-group, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~arg1.homeomorphism-fixed-point-property, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.open-orbits, arg1.open-orbits]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.open-orbits, arg2.open-orbits]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.homogeneous, arg1.homogeneous]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.homogeneous, arg2.homogeneous]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.bihomogeneous, arg1.bihomogeneous]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.bihomogeneous, arg2.bihomogeneous]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.strongly-2-homogeneous, arg1.subsingleton, arg2.subsingleton]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.strongly-locally-homogeneous, arg2.subsingleton, arg1.discrete]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.strongly-locally-homogeneous, arg1.subsingleton, arg2.discrete]
  - [~arg1.hyperconnected, ~arg1.t0, ~arg1.p-space, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~arg1.separable, ~result.countable-dense-homogeneous, arg2.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.SplitProduct.pSpace
lean_proof: "TopologyByExample.HomeoGroups.SplitProduct.pSpace (X := X) (Y := Y)"
---
## Statement

Let $X$ be a nonempty [hyperconnected](../properties/hyperconnected.md) [T₀](../properties/t0.md)
[P-space](../properties/p-space.md), and let $Y$ be a nonempty [connected](../properties/connected.md)
[separable](../properties/separable.md) [Hausdorff](../properties/t2.md) space.

If both homeomorphism groups are
[finite](../properties/finite-homeomorphism-group.md), [countable](../properties/countable-homeomorphism-group.md),
[abelian](../properties/abelian-homeomorphism-group.md) or [torsion](../properties/torsion-homeomorphism-group.md),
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
each factor is discrete whenever the other has at least two points. If $X$ is separable and $X\times Y$ is
[countable dense homogeneous](../properties/countable-dense-homogeneous.md), then so is $Y$.

The same holds with the two factors exchanged.

## Proof

Let $h$ be a homeomorphism of $X\times Y$. A continuous map from a hyperconnected space to a Hausdorff
space is constant, since two values would have disjoint open neighbourhoods with disjoint nonempty preimages. So the second coordinate of $h(x,y)$ depends only on $y$. The same holds for $h^{-1}$.
Hence $h(x,y)=(f_y(x),g(y))$, where $g$ is a homeomorphism of $Y$ and each $f_y$ is a homeomorphism
of $X$. We show that $f_y$ does not depend on $y$.

Write $p\le q$ if $p$ lies in the closure of $\{q\}$, and fix a countable dense set $D\subseteq Y$.

*Claim.* Let $k\colon Y\to X$ be continuous and $b\in Y$. Then $b$ has an open neighbourhood $V$ such that
$k(b)\le k(d)$ for all $d\in D\cap V$. Indeed, let $K$ be the union of the closures of the points
$k(d)$ with $d\in D$ and $k(b)\not\le k(d)$. A countable union of closed subsets of a P-space is closed,
so $K$ is closed, and $k(b)\notin K$. Take $V=k^{-1}(X\setminus K)$.

Fix $x\in X$ and $b\in Y$. The maps $y\mapsto f_y(x)$ and $y\mapsto f_y^{-1}(f_b(x))$ are continuous,
since the second is the first coordinate of $h^{-1}(f_b(x),g(y))$. By the claim $b$ has an open neighbourhood $V_b$ with
$$
f_b(x)\le f_d(x),\qquad x\le f_d^{-1}(f_b(x))\qquad(d\in D\cap V_b).
$$
Applying $f_d$ to the second inequality and using that $X$ is T₀, we get $f_d(x)=f_b(x)$ for all
$d\in D\cap V_b$. Now let $c\in V_b$, and choose $V_c$ in the same way for $c$. The open set
$V_b\cap V_c$ contains a point $d$ of $D$, and $f_c(x)=f_d(x)=f_b(x)$. So $y\mapsto f_y(x)$ is locally
constant, hence constant as $Y$ is connected.

All homeomorphisms of the product therefore have the form $f\times g$, and all such pairs occur.
The assertions now follow as in the
[direct product argument](product-split-alexandrov.md). Its treatment of the group, orbits, dense sets and the
two strong homogeneity properties uses only this splitting and that both factors are nonempty and T₀, together with
separability of $X$ for the assertion on dense sets.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
