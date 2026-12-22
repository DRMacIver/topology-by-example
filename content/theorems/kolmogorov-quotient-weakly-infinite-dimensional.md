---
name: Weak infinite dimension and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: weakly-infinite-dimensional
status: lean
lean: TopologyByExample.KolmogorovQuotient.weaklyInfiniteDimensional_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md) if and only if $X$ is.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

Let $(A_n,B_n)$ be pairs of disjoint closed subsets of $Y$. The sets
$f^{-1}(A_n),f^{-1}(B_n)$ are pairs of the same kind in $X$, so they have
partitions $L_n$ with $\bigcap_n L_n=\varnothing$. Then $g^{-1}(L_n)$ is a
partition between $g^{-1}(f^{-1}(A_n))=A_n$ and $B_n$, using the inverse images
under $g$ of the two open sets. Finally
$\bigcap_n g^{-1}(L_n)=\varnothing$. $\blacksquare$
