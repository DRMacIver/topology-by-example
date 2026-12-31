---
name: CW-complexes of covering dimension at most 1 with finite fundamental group and open orbits are generalised ordered spaces
kind: implication
hypotheses:
  - cw-complex
  - dim-at-most-one
  - finite-fundamental-group
  - open-orbits
conclusion: go-space
status: lean
lean: TopologyByExample.generalizedOrderedSpace_of_cw_dimAtMostOne_finitePi1_openOrbits
---
## Statement

Every [CW-complex](../properties/cw-complex.md) of [covering dimension at most $1$](../properties/dim-at-most-one.md) with [finite fundamental group](../properties/finite-fundamental-group.md) and [open orbits](../properties/open-orbits.md) is a [generalised ordered space](../properties/go-space.md).

## Proof

Every CW-complex is [Hausdorff](cw-complex-implies-t2.md) and
[locally connected](cw-complex-implies-locally-connected.md), so each
component $C$ is clopen. Each closed cell is connected and thus lies
in a single component. Consequently $C$ inherits a CW-complex structure.
A cell of dimension at least two would contain a copy of the closed
square inside its open ball. Such a copy is compact and hence closed
in $X$. A closed subspace inherits the covering dimension bound, by
[extending covers and restricting shrinkings](closed-subspace-finite-dimensional.md).
This contradicts the [dimension of the square](../spaces/closed-square/dim-at-most-one.md).

Collapsing $X\setminus C$ to a point $x\in C$ defines a retraction onto
$C$. Hence $\pi_1(C,x)$ embeds in $\pi_1(X,x)$ and is finite.
For $y\in C$ its orbit in $X$ is open, and so is the union of the
other orbits. The intersection of the orbit of $y$ with $C$ is nonempty
and clopen in $C$, so equals $C$. Thus for every $z\in C$ some
homeomorphism of $X$ takes $y$ to $z$. It maps their common component
onto itself, proving homogeneity of $C$.

We show that every connected component $C$ is either a singleton or homeomorphic to $\mathbb{R}$. If $C$ has no $1$-cells, then every closed cell of $C$ is a singleton ($0$-cell), so every subset of $C$ intersects every closed cell in a finite (hence closed) set; by the weak topology $C$ is discrete, and by connectedness $C$ is a singleton. Otherwise, $C$ contains a $1$-cell $e^1$. Because $C$ has no cells of dimension greater than $1$, $e^1$ is open in $C$ and homeomorphic to the open unit ball $(-1, 1) \cong \mathbb{R}$. By homogeneity, every point of $C$ has an open neighbourhood homeomorphic to $\mathbb{R}$. In particular $C$ is locally compact. As a connected locally compact
CW-complex, $C$ is
[completely metrizable](cw-connected-locally-compact-implies-completely-metrizable.md)
and [separable](cw-complex-connected-locally-compact-implies-separable.md),
hence second countable. By the
[classification of connected one-manifolds](connected-one-manifold-characterisation.md),
$C$ is homeomorphic to the line or the circle. The circle has
[infinite fundamental group](../spaces/circle/finite-fundamental-group.md).
Thus $C \cong \mathbb{R}$.

Finally, well-order the set of connected components of $X$, and for each component $C \cong \mathbb{R}$ fix a homeomorphism $e_C : C \to \mathbb{R}$ (mapping singleton components constantly to $0$). Endow $X$ with the lexicographic linear order induced by component index and coordinate in $\mathbb{R}$. Every singleton component $\{x\}$ is open and order-convex, and for each component $C \cong \mathbb{R}$ the open intervals $e_C^{-1}((a, b))$ are open in $X$ and order-convex; together these sets form a base for the topology of $X$. Since $X$ is also T₁ (being Hausdorff), $X$ is a generalised ordered space. $\blacksquare$
