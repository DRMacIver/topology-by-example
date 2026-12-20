---
name: Tightness of a product from its finite subproducts
kind: general
concerns:
  operators: [product, countable-power]
  properties: [countable-tightness, t1, nondegenerate]
status: lean
lean: TopologyByExample.MixedPowers.product_eq
---
## Statement

Let $(X_j)_{j\in J}$ be a family of [nondegenerate](../properties/nondegenerate.md)
[$T_1$](../properties/t1.md) spaces. Write $t(X)$ for the least infinite
cardinal $\kappa$ such that whenever $x\in\overline A$ there is a subset
$B\subseteq A$ of size at most $\kappa$ with $x\in\overline B$. Then
$$
 t\left(\prod_{j\in J} X_j\right)
 = \max\left\{|J|,\ \sup_{F\subseteq J,\ F\text{ finite}}
 t\left(\prod_{j\in F} X_j\right)\right\}.
$$

## Proof

Write $\kappa$ for the right hand side. Suppose $x\in\overline A$ in
the product. For each finite $F$ the projection of $x$ lies in the
closure of the projection of $A$. Choose at most $\kappa$ projected
points witnessing this, and lift each to one point of $A$. The union of
the resulting sets over all finite $F$ has size at most $\kappa$. It
meets every basic neighbourhood of $x$ since each depends on just
finitely many coordinates.

Each finite subproduct embeds by fixing the remaining coordinates.
Tightness is hereditary, since the closure of a subset in a subspace is
its ambient closure intersected with that subspace.

Finally, choose distinct $p_j,q_j$ in each $X_j$. The point $q=(q_j)_j$
is in the closure of the points differing from $p=(p_j)_j$ at only
finitely many coordinates. For each $j$ the condition $x_j\ne p_j$ is
an open neighbourhood of $q$. Hence the finite sets of changed
coordinates of any witnessing family must cover $J$. For infinite
$J$ this requires at least $|J|$ points, and for finite $J$ the bound
follows from the convention that tightness is infinite. $\blacksquare$
