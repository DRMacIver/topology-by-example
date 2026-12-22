---
name: F-spaces and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: f-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.fSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [an F-space](../properties/f-space.md) if and only if $X$ is.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

For open $V\subseteq Y$ we have $\overline V=g^{-1}(\overline{f^{-1}(V)})$. The right side contains the left because $g^{-1}(\overline{f^{-1}(V)})$
is closed and contains $g^{-1}(f^{-1}(V))=V$. It is contained in
$g^{-1}(f^{-1}(\overline V))=\overline V$, since the inverse images also match on
closed sets.

If $U,V$ are disjoint cozero sets of $Y$, then $f^{-1}(U),f^{-1}(V)$ are
disjoint cozero sets of $X$. Their closures are therefore disjoint, and so are
the inverse images of these closures under $g$, which are $\overline U$ and
$\overline V$. $\blacksquare$
