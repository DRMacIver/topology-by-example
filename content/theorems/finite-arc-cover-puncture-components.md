---
name: Finite unions of arcs meet finitely many puncture components
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.HasFiniteArcCover.finite_componentTrace_image
---
## Statement

Suppose a space $X$ is covered by finitely many subsets, each of which is
the range of a continuous injective map from $I$ or is a singleton.
If $f:X\to Y$ is a continuous injection and $c\in Y$, only finitely many
components of $Y\setminus\{c\}$ meet $f(X)\setminus\{c\}$.

## Proof

By hypothesis, $X = \bigcup_{k=1}^{n} h_k(I)$ for finitely many continuous maps
$h_k : I \to X$, each of which is either injective or constant. For each $k$,
consider the composite $g = f \circ h_k : I \to Y$; since $f$ is a continuous
injection, $g$ is again either a continuous injection or constant.

If $g$ is constant, its image is a singleton and meets at most one component of
$Y \setminus \{c\}$. If $g$ is injective and $c \notin g(I)$, then $g(I)$ is a
connected subset of $Y \setminus \{c\}$, so it lies in a single component of
$Y \setminus \{c\}$. If $g$ is injective and $g(t) = c$, injectivity makes
$t \in I$ unique, and the images $g([0, t))$ and $g((t, 1])$ are connected
subsets of $Y \setminus \{c\}$ (possibly empty if $t = 0$ or $t = 1$), so each
meets at most one component of $Y \setminus \{c\}$.

Thus each $f(h_k(I)) \setminus \{c\}$ meets at most two components of
$Y \setminus \{c\}$. Taking the union over the finitely many $k$ shows that
$f(X) \setminus \{c\}$ meets only finitely many components of
$Y \setminus \{c\}$. $\blacksquare$
