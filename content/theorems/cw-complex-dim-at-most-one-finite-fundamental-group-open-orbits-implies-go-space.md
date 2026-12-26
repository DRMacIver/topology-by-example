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

Every CW-complex is Hausdorff and locally connected, so each connected component $C$ of $X$ is clopen. Because closed cells are connected, every closed cell of $X$ either lies entirely in $C$ or is disjoint from $C$, so $C$ inherits a CW-complex structure of covering dimension at most $1$ (in particular, $C$ has no cells of dimension greater than $1$). Collapsing $X \setminus C$ to a chosen basepoint $x \in C$ defines a continuous retraction $X \to C$, which induces an injection $\pi_1(C, x) \hookrightarrow \pi_1(X, x)$, so $C$ has finite fundamental group. Moreover, $C$ is homogeneous: given $y, z \in C$, the hypothesis of open orbits places $y$ and $z$ in the same homeomorphism orbit of $X$ (since $C$ is connected and orbits are open, every orbit is clopen in $C$ and hence equals $C$), and any autohomeomorphism of $X$ taking $y$ to $z$ maps the component $C$ onto itself.

We show that every connected component $C$ is either a singleton or homeomorphic to $\mathbb{R}$. If $C$ has no $1$-cells, then every closed cell of $C$ is a singleton ($0$-cell), so every subset of $C$ intersects every closed cell in a finite (hence closed) set; by the weak topology $C$ is discrete, and by connectedness $C$ is a singleton. Otherwise, $C$ contains a $1$-cell $e^1$. Because $C$ has no cells of dimension greater than $1$, $e^1$ is open in $C$ and homeomorphic to the open unit ball $(-1, 1) \cong \mathbb{R}$. By homogeneity, every point of $C$ has an open neighbourhood homeomorphic to $\mathbb{R}$. Furthermore, every finite-dimensional homogeneous CW-complex is locally compact, and every connected locally compact CW-complex is Polish and hence second countable. By the classification of connected Hausdorff second-countable $1$-manifolds, $C$ is homeomorphic either to $\mathbb{R}$ or to the circle $S^1$. The circle is ruled out because $\pi_1(S^1) \cong \mathbb{Z}$ is infinite, contradicting that $C$ has finite fundamental group. Thus $C \cong \mathbb{R}$.

Finally, well-order the set of connected components of $X$, and for each component $C \cong \mathbb{R}$ fix a homeomorphism $e_C : C \to \mathbb{R}$ (mapping singleton components constantly to $0$). Endow $X$ with the lexicographic linear order induced by component index and coordinate in $\mathbb{R}$. Every singleton component $\{x\}$ is open and order-convex, and for each component $C \cong \mathbb{R}$ the open intervals $e_C^{-1}((a, b))$ are open in $X$ and order-convex; together these sets form a base for the topology of $X$. Since $X$ is also T₁ (being Hausdorff), $X$ is a generalised ordered space. $\blacksquare$
