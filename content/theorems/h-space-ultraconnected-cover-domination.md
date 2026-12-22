---
name: A member of a finite ultraconnected cover dominating an H-space
kind: general
concerns:
  properties: [h-space, path-connected, ultraconnected]
status: lean
lean: TopologyByExample.UnitCover.dominated
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md)
[H-space](../properties/h-space.md) with a finite open cover
$(U_i)_{i\in I}$ by nonempty [ultraconnected](../properties/ultraconnected.md)
sets. Then some $U_j$ dominates $X$ up to homotopy. That is, there is
a continuous map $g:X\to U_j$ whose composite with the inclusion is
homotopic to the identity of $X$.

## Proof

Write $xy$ for the multiplication. For each $x$, left and right
translation by $x$ are homotopic to the identity. Move $x$ to the
unit along a path and then apply the unit homotopy.

Choose a minimal subset $S\subseteq I$ such that the sets indexed by
$S$ cover the image of some map $f:X\to X$ homotopic to the identity.
Fix such an $f$. For each $x\in X$ and $i\in S$ we can choose
$\sigma_x(i)\in S$ with
$$
f(xU_i)\subseteq U_{\sigma_x(i)}.
$$
Indeed $f(xU_i)$ is ultraconnected as a continuous image of $U_i$.
Any finite open cover of an ultraconnected space contains the whole
space as a member, since finitely many nonempty closed sets have
nonempty intersection.

Every choice of $\sigma_x$ is a permutation of $S$. The sets indexed
by its image cover the image of $z\mapsto f(xf(z))$, a map homotopic
to the identity. Minimality forces $\sigma_x$ to be onto, and $S$ is
finite. In particular each $\sigma_x(i)$ is uniquely determined,
since changing a single value of a permutation destroys bijectivity.

Fix $i\in S$. For any $k\in I$ we may choose the same index for all
$x\in U_k$. Indeed, the image of $U_k\times U_i$ under $(x,y)\mapsto
f(xy)$ is ultraconnected by the [product theorem](product-ultraconnected.md),
so one member indexed by $S$ contains this entire image. By uniqueness,
$x\mapsto\sigma_x(i)$ is locally constant and hence constant, say
with value $j$.

Take $y\in U_i$. Now $x\mapsto f(xy)$ takes values in $U_j$ and is
homotopic to the identity, as required. $\blacksquare$
