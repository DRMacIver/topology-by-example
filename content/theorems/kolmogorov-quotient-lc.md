---
name: LC spaces and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: lc
status: lean
lean: TopologyByExample.KolmogorovQuotient.lc_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [$LC$](../properties/lc.md) if and only if $X$ is.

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

Let $y\in Y$ and let $N$ be a neighbourhood of $y$ with interior $W$. As $X$
is $LC$, there is a neighbourhood $S\subseteq f^{-1}(W)$ of $g(y)$ whose
inclusion into $f^{-1}(W)$ is homotopic to a constant. The set $T$ is a
neighbourhood of $y$, and it lies in $W$ because an open set contains every
point indistinguishable from one of its points. The composite
$$T\xrightarrow{a}S\hookrightarrow f^{-1}(W)\xrightarrow{f}N$$
is homotopic to a constant, and it is pointwise indistinguishable from the
inclusion $T\hookrightarrow N$, hence homotopic to it. $\blacksquare$
