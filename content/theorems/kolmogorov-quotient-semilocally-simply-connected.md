---
name: Semilocal simple connectedness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: semilocally-simply-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.semiSimple_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [semilocally simply connected](../properties/semilocally-simply-connected.md) if and only if $X$ is.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

Given $y\in Y$, take a neighbourhood $S$ of $g(y)$ such that every loop in
$S$ based at $g(y)$ is trivial in $X$. Then $g^{-1}(S)$ is a neighbourhood of
$y$. Let $p$ be a loop in $g^{-1}(S)$ at $y$. There is a homotopy $H$ in $X$,
relative to endpoints, from the loop $g\circ p$ to the constant loop. The square
$f\circ H$ has sides pointwise indistinguishable from $p$, from the constant
loop, and from the point $y$. A map that is pointwise indistinguishable from a
continuous map is continuous. So we may replace the values of $f\circ H$ on the
boundary of the square by those of $p$, the constant loop and $y$. This gives a
homotopy from $p$ to the constant loop relative to endpoints. $\blacksquare$
