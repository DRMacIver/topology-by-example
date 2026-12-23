---
name: Open components and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: open-components
status: lean
lean: TopologyByExample.KolmogorovQuotient.openComponents_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ has [open components](../properties/open-components.md) if and only if $X$ does.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

Given $y\in Y$, take a connected neighbourhood $S$ of $g(y)$. Let $T$ be the
set of points indistinguishable from some point of $f(S)$. It contains
$g^{-1}(S)$, so it is a neighbourhood of $y$. It lies between the connected set
$f(S)$ and its closure, so it is connected. $\blacksquare$
