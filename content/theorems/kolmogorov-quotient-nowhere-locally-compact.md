---
name: Nowhere local compactness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: nowhere-locally-compact
status: lean
lean: TopologyByExample.KolmogorovQuotient.nowhereLocallyCompact_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [nowhere locally compact](../properties/nowhere-locally-compact.md) if and only if $X$ is.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

Let $K$ be compact in one of the two spaces, say $K\subseteq X$, and let
$T\subseteq Y$ contain $f(K)$ while each point of $T$ is indistinguishable from
a point of $f(K)$. Then $T$ is compact: a finite subcover of $f(K)$ from an open
cover of $T$ also covers $T$.

Suppose that $K\subseteq Y$ is compact and $y$ is an interior point of $K$. Let
$S\subseteq X$ be the set of points indistinguishable from some point of $g(K)$.
By the observation above, applied to $g$, the set $S$ is compact. It contains
the open set $f^{-1}(\operatorname{int}K)$, because $x$ is indistinguishable
from $g(f(x))$. That open set contains $g(y)$. So $S$ has nonempty interior,
which is impossible when $X$ is nowhere locally compact. $\blacksquare$
