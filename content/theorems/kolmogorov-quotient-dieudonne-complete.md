---
name: Dieudonné completeness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: dieudonne-complete
status: lean
lean: TopologyByExample.KolmogorovQuotient.dieudonneComplete_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [Dieudonné complete](../properties/dieudonne-complete.md) if and only if $X$ is.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

Let $\mathcal U$ be a compatible uniformity on $X$ and give $Y$ the pullback of
$\mathcal U$ along $g$. Its topology is the given one, because the open sets of
$Y$ are the inverse images under $g$ of open sets of $X$. If a filter $F$ on $Y$
has $g(F)\to x$, then $F\to f(x)$: an open neighbourhood $V$ of $f(x)$ gives the
neighbourhood $f^{-1}(V)$ of $x$, and $g^{-1}(f^{-1}(V))=V$.

Now let $\mathcal U$ be complete and $F$ a Cauchy filter on $Y$. Then $g(F)$ is
Cauchy on $X$, so it converges, and therefore so does $F$. $\blacksquare$
