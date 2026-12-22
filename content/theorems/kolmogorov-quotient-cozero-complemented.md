---
name: Cozero complementation and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: cozero-complemented
status: lean
lean: TopologyByExample.KolmogorovQuotient.cozeroComplemented_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [cozero complemented](../properties/cozero-complemented.md) if and only if $X$ is.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

If $V$ is a cozero set of $Y$, then $f^{-1}(V)$ is a cozero set of $X$. Take a
cozero set $W\subseteq X$ disjoint from it with $f^{-1}(V)\cup W$ dense. Then
$g^{-1}(W)$ is a cozero set disjoint from $g^{-1}(f^{-1}(V))=V$. The inverse
image under $f$ of the open set $G=V\cup g^{-1}(W)$ is $f^{-1}(V)\cup W$. A
nonempty open subset of $Y$ disjoint from $G$ would have a nonempty open
inverse image under $f$ disjoint from this dense set. So $G$ is dense. $\blacksquare$
