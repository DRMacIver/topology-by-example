---
name: Compact open bases and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: compact-open-basis
status: lean
lean: TopologyByExample.KolmogorovQuotient.prespectral_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ has [a basis of compact open sets](../properties/compact-open-basis.md) if and only if $X$ does.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

Let $K$ be compact in one of the two spaces, say $K\subseteq X$, and let
$T\subseteq Y$ contain $f(K)$ while each point of $T$ is indistinguishable from
a point of $f(K)$. Then $T$ is compact: a finite subcover of $f(K)$ from an open
cover of $T$ also covers $T$.

Let $V$ be an open neighbourhood of $y$ in $Y$. Then $f^{-1}(V)$ is an open
neighbourhood of $g(y)$, so there is a compact open $W$ with
$g(y)\in W\subseteq f^{-1}(V)$. The set $g^{-1}(W)$ is open, contains $y$ and
lies in $V$. It contains $f(W)$, and each of its points $t$ is indistinguishable
from $f(g(t))\in f(W)$. So it is compact. $\blacksquare$
