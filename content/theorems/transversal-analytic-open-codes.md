---
name: 'An analytic topology on a countable space gives the full transversal dichotomy'
kind: general
concerns:
  properties: [full-transversal-dichotomy, countable]
  spaces: [baire-space, cantor-set]
status: lean
lean: TopologyByExample.Alpha.full_of_analytic_openCodes
---
## Statement

Let $f\colon\mathbb N\to X$ be a surjection. Suppose the family
of open sets coded by $f$,
$$
 \mathcal O_f=\{f^{-1}(U)\mid U\text{ is open in }X\},
$$
is [analytic](../glossary/analytic-and-projective-sets.md) in
[Cantor space](../spaces/cantor-set/index.md), identifying a set
of indices with its characteristic function. Then $X$ satisfies
the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).
The enumeration $f$ may have repetitions.

## Proof

*Coding avoidance of a neighbourhood.* Fix $x=f(k)$. This step
needs only that $x$ belongs to the range of $f$. The family
$\mathcal O_f$ contains $\emptyset$, so by analyticity there is
a continuous map from [Baire space](../spaces/baire-space/index.md)
onto its codes. Write $J_p$ for the set coded at $p$.

For $I\subseteq\mathbb N$, the image $f[I]$ misses some neighbourhood
of $x$ if and only if
$$
 \text{there is a }p\text{ with } k\in J_p
 \quad\text{and}\quad I\cap J_p=\emptyset.
$$
Indeed every neighbourhood contains an open neighbourhood.
The condition $k\in f^{-1}(U)$ says exactly that $x\in U$, and
$I\cap f^{-1}(U)=\emptyset$ says that $f[I]$ misses $U$.

The pairs $(I,p)$ satisfying the two conditions form a closed
subset of $2^{\mathbb N}\times\mathbb N^{\mathbb N}$. Failure of
the first condition is open by continuity, and failure of the
second is witnessed by an index belonging to both $I$ and $J_p$,
also an open condition. Projecting onto the first coordinate
therefore gives an [analytic family](../glossary/analytic-and-projective-sets.md).

*Applying the test at every point.* By surjectivity every $x\in X$
has such an index $k$. The [criterion using one enumeration](transversal-analytic-point.md)
applies at $x$ with the family just obtained. This gives the
dichotomy throughout $X$. $\blacksquare$

## Fréchet–Urysohn spaces

If the space is also [Fréchet–Urysohn](../properties/frechet-urysohn.md),
analyticity of the open codes gives
[both dichotomies](transversal-analytic-frechet.md). At each point,
convergence of sequences is then
[either $F_{\sigma\delta}$ or complete coanalytic](transversal-convergence-dichotomy.md).

With $F_\sigma$ open codes on a Fréchet–Urysohn space,
[analytic convergence at a point](transversal-low-base.md)
characterises a countable local base there.
