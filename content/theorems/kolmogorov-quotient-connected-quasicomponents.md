---
name: Connected quasicomponents and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: connected-quasicomponents
status: lean
lean: TopologyByExample.KolmogorovQuotient.connectedQuasicomponents_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ has [connected quasicomponents](../properties/connected-quasicomponents.md) if and only if $X$ does.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

Suppose $y'$ is not in the component of $y$ in $Y$. Then $g(y')$ is not in the
component of $g(y)$ in $X$. Otherwise $f(g(y'))$ would lie in the component of
$f(g(y))$, and components are closed, so they contain all points
indistinguishable from their members. Hence $y'$ would lie in the component of
$y$. By assumption some clopen set $C\subseteq X$ contains $g(y)$ and misses
$g(y')$. Then $g^{-1}(C)$ is clopen, contains $y$ and misses $y'$. $\blacksquare$
