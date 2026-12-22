---
name: $LC^1$ spaces and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: lc-one
status: lean
lean: TopologyByExample.KolmogorovQuotient.lcOne_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [$LC^1$](../properties/lc-one.md) if and only if $X$ is.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

For $S\subseteq X$, let $T$ be the set of points of $Y$ indistinguishable
from some point of $f(S)$. It contains $g^{-1}(S)$. Choose for each $t\in T$
a point $a(t)\in S$ with $f(a(t))$ indistinguishable from $t$. Then $a(t)$ is
indistinguishable from $g(t)$. A map that is pointwise indistinguishable from
a continuous map is continuous, and two such maps are homotopic. Hence
$a:T\to S$ is continuous, and $a$ and $f|_S:S\to T$ are homotopy inverse.

Let $y\in Y$ and let $N$ be a neighbourhood of $y$ with interior $W$. Take a
path connected neighbourhood $S\subseteq f^{-1}(W)$ of $g(y)$ such that paths in
$S$ with common endpoints are homotopic in $f^{-1}(W)$. Then $T$ is a
neighbourhood of $y$ contained in $W$, and it is path connected, being homotopy
equivalent to $S$.

Let $p,q$ be paths in $T$ from $b$ to $c$. There is a homotopy $H$ in
$f^{-1}(W)$, relative to endpoints, from $a\circ p$ to $a\circ q$. The square
$f\circ H$ in $W$ has sides pointwise indistinguishable from $p$, $q$, $b$ and
$c$. Replace its values on the boundary of the square by those of $p$, $q$, $b$
and $c$. The result is still continuous and is a homotopy from $p$ to $q$ in $N$
relative to endpoints. $\blacksquare$
