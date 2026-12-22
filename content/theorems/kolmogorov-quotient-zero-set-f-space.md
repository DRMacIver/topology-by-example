---
name: Zero-set F-spaces and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: zero-set-f-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.zeroSetFSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [an F-space in the zero-set sense](../properties/zero-set-f-space.md) if and only if $X$ is.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

Let $U,V$ be disjoint cozero sets of $Y$. Their inverse images under $f$ are
disjoint cozero sets of $X$, so they lie in disjoint zero sets $A,B$. Then
$g^{-1}(A)$ and $g^{-1}(B)$ are disjoint zero sets. They contain
$g^{-1}(f^{-1}(U))=U$ and $V$ respectively. $\blacksquare$
