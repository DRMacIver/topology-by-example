---
name: Strong zero-dimensionality and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: strongly-zero-dimensional
status: lean
lean: TopologyByExample.KolmogorovQuotient.stronglyZeroDimensional_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md) if and only if $X$ is.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

Let $A,B$ be disjoint zero sets of $Y$. Their inverse images under $f$ are
disjoint zero sets of $X$, separated by a clopen set $C$. The clopen set
$g^{-1}(C)$ contains $g^{-1}(f^{-1}(A))=A$ and misses
$g^{-1}(f^{-1}(B))=B$. The equalities hold because the inverse images also
match on closed sets. $\blacksquare$
