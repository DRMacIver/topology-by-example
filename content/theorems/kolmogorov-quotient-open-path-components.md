---
name: Open path components and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: open-path-components
status: lean
lean: TopologyByExample.KolmogorovQuotient.openPathComponents_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ has [open path components](../properties/open-path-components.md) if and only if $X$ does.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

Given $y\in Y$, take a path connected neighbourhood $S$ of $g(y)$. Let $T$ be
the set of points indistinguishable from some point of $f(S)$. It contains
$g^{-1}(S)$, so it is a neighbourhood of $y$. Two indistinguishable points are
joined by a path, one that takes the first value at time $0$ and the second
afterwards. So every point of $T$ is joined in $T$ to a point of the path
connected set $f(S)$, and $T$ is path connected. $\blacksquare$
