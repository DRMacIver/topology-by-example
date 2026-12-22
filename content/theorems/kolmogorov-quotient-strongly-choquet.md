---
name: The strong Choquet game and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: strongly-choquet
status: lean
lean: TopologyByExample.KolmogorovQuotient.stronglyChoquet_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [strongly Choquet](../properties/strongly-choquet.md) if and only if $X$ is.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

Play with arbitrary neighbourhoods of the marked points. Turn a move $(y,N)$
of the first player on $Y$ into the move $(g(y),f^{-1}(\operatorname{int}N))$
on $X$. If the winning strategy on $X$ answers with $M$, answer on $Y$ with
$g^{-1}(\operatorname{int}M)$. This is a neighbourhood of $y$ contained in
$\operatorname{int}N$. If the next neighbourhood $N'$ of the first player lies
in it, then $f^{-1}(\operatorname{int}N')$ lies in
$f^{-1}(g^{-1}(\operatorname{int}M))=\operatorname{int}M$, so the translated play
on $X$ is legal. A point $x$ in all its neighbourhoods
$f^{-1}(\operatorname{int}N_n)$ gives the point $f(x)$ in every $N_n$. $\blacksquare$
