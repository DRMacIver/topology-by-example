---
name: Proximality and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: proximal
status: lean
lean: TopologyByExample.KolmogorovQuotient.proximal_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [proximal](../properties/proximal.md) if and only if $X$ is.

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

Now let $\mathcal U$ carry a winning strategy for the entourage player. On $Y$,
answer a history $y_0,\ldots,y_{n-1}$ with the pullback under $g\times g$ of the
entourage $D_n$ chosen on $X$ against $g(y_0),\ldots,g(y_{n-1})$. A legal play
$(y_n)$ on $Y$ maps to a legal play $(g(y_n))$ on $X$. If no point lies in all the balls on $Y$, the entourage player has won. Otherwise a point $z$ in all of them gives the point $g(z)$ in all the balls on $X$, so $g(y_n)$ converges to some $x$, and then $y_n$ converges to $f(x)$. $\blacksquare$
