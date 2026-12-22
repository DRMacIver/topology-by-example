---
name: Local simple connectedness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-simply-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.localSimple_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [locally simply connected](../properties/locally-simply-connected.md) if and only if $X$ is.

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

Let $y\in Y$ and let $W$ be an open neighbourhood of $y$. Then $f^{-1}(W)$ is
an open neighbourhood of $g(y)$, so it contains an open simply connected neighbourhood $S$
of $g(y)$. The set $g^{-1}(S)$ is an open neighbourhood of $y$ contained in
$W$, and $f(S)\subseteq g^{-1}(S)$. Each $t\in g^{-1}(S)$ is indistinguishable
from $f(g(t))$, where $g(t)\in S$. Choosing such points as above gives a
homotopy equivalence between $g^{-1}(S)$ and $S$.
Hence $g^{-1}(S)$ is simply connected. $\blacksquare$
