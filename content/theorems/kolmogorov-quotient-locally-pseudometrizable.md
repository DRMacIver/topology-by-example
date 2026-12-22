---
name: Local pseudometrizability and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-pseudometrizable
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallyPseudoMetrizable_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [locally pseudometrizable](../properties/locally-pseudometrizable.md) if and only if $X$ is.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

The open sets of $Y$ are exactly the inverse images under $g$ of open sets of
$X$. Given $y\in Y$, take a pseudometrizable neighbourhood $S$ of $g(y)$. Then
$g^{-1}(S)$ is a neighbourhood of $y$, and its topology is induced by the map
$g:g^{-1}(S)\to S$. Pulling a pseudometric on $S$ back along this map gives a
pseudometric for $g^{-1}(S)$. $\blacksquare$
