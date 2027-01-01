---
name: 'The least family closed below $\mathfrak b$'
kind: general
status: lean
lean: TopologyByExample.Alpha.rowHull.closed
---
## Statement

For $\mathcal I\subseteq\mathcal P(\mathbb N)$ define its *hull* by
$$
 \operatorname{Hull}(\mathcal I)=
 \bigcup\{\mathcal G^{\perp\perp}\mid
     \mathcal G\subseteq\mathcal I,\ |\mathcal G|<\mathfrak b\}.
$$
Here $\mathcal G^\perp$ is the [orthogonal](transversal-single-ideal.md),
the sets meeting every member of $\mathcal G$ finitely, and
$\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).

The hull is [closed below $\mathfrak b$](alpha-row-closure.md).

## Proof

*Combining small families.* The cardinal $\mathfrak b$ is
[regular](../glossary/ordinal-and-cofinality.md). Otherwise an
unbounded family of size $\mathfrak b$ could be written as a union
of fewer than $\mathfrak b$ families each of size below $\mathfrak b$.
Taking an eventual bound for each part and then a common eventual
bound for those bounds would bound the whole family.

Let $\mathcal J\subseteq\operatorname{Hull}(\mathcal I)$ have
size below $\mathfrak b$. For each $A\in\mathcal J$ choose a
witness $\mathcal G_A$ in the definition. Their union $\mathcal G$
still has size below $\mathfrak b$ by regularity. Thus
$\mathcal J\subseteq\mathcal G^{\perp\perp}$ by monotonicity
of the double orthogonal. Every member of $\mathcal G^\perp$
therefore belongs to $\mathcal J^\perp$, giving
$$
 \mathcal J^{\perp\perp}\subseteq\mathcal G^{\perp\perp}
 \subseteq\operatorname{Hull}(\mathcal I).
$$

$\blacksquare$

*Corollary.* This is the least closed family containing $\mathcal I$.
For $A\in\mathcal I$ use the singleton family
$\{A\}$ to put $A$ in the hull. Any family closed below
$\mathfrak b$ containing $\mathcal I$ contains each double
orthogonal in the union. Applying this to an already closed family gives
back the same family, so taking the hull twice is the same as
taking it once.

The double orthogonal of the empty family consists of all finite
sets, so these belong to every hull.
It is [full exactly when $\mathcal I$ has a small hitting subfamily](alpha-hitting-full.md).
When $\mathfrak b=\mathfrak d$ and $|\mathcal I|\le\mathfrak b$ it
[occurs as a cofinite row ideal](alpha-hitting-display-hull.md).

A [list of simultaneous requirements](alpha-row-prescribe.md)
gives another interpretation of the hull.
