---
name: Recognising pseudo-unstable points by small connected families
kind: general
concerns:
  properties: [compact, connected, metrizable]
status: lean
lean: TopologyByExample.UnstablePoint.pseudoAvoids_iff_small
---
## Statement

A *pseudo-deformation off a set* $S\subseteq X$ is a continuous
$H:X\times T\to X$ with $T$ a nondegenerate compact connected metric
space and $a\in T$ such that $H(x,a)=x$ for every $x$, whereas
$H(x,t)\notin S$ for every $x$ and every $t\ne a$. A point $p$ is
*pseudo-unstable* if there is a pseudo-deformation off $\{p\}$.

Let $X$ be compact metric and $S$ a nonempty closed subset.
A pseudo-deformation off $S$ exists if and only if for every
$\varepsilon>0$ the uniform $\varepsilon$-ball about the identity in
$C(X,X)$ contains a compact connected set containing both the identity
and a map missing $S$.

## Proof

Given $H$, the map $t\mapsto H(\cdot,t)$ is continuous in the uniform
metric by compactness of $X$. The inverse image of the ball contains
a nondegenerate subcontinuum through $a$. Indeed, take a closed ball
about $a$ inside this inverse image with positive radius small enough
to omit a point of $T$. By boundary bumping its component through
$a$ meets its boundary. The image of this component is the required
family.

Conversely, the maps missing $S$ form an open right ideal in $C(X,X)$
under composition. Openness follows from compactness of the image and
closedness of $S$, and precomposition can only reduce the image.
By the [open right ideal theorem](open-right-ideal-continuum.md)
there is a connected family $P$ of maps missing $S$ with the identity
in its closure, such that $T=P\cup\{\mathrm{id}_X\}$ is compact.
As $S$ is nonempty, $T$ is nondegenerate. Evaluation $H(x,t)=t(x)$
is the required pseudo-deformation. $\blacksquare$
