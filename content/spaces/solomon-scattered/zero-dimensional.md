---
value: false
status: lean
lean: TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
sources:
- {source: solomon-1976-scattered, locator: "Claim 3, p. 240"}
---
Suppose a clopen neighbourhood $U$ of $o$ is contained in
$f^{-1}((1/2,1])$, where $f(o)=1$. Let $A$ be its isolated trace in the usual
real interval. The apex condition puts a final interval in $A$, while
$A\subseteq(1/2,1)$. Set
$$D=(0,1)\setminus\overline A,\qquad t=\sup D.$$
Then $0<t<1$, and every point of $(t,1)$ belongs to $\overline A$.
Since $D$ is open, each of its points lies strictly below $t$.

There are gaps in $\overline A$ arbitrarily close to $t$ from below. Reflect
a sufficiently small open part of such a gap across $t$. Its reflection lies
in $(t,1)$ and therefore meets $A$. Reflecting a point of this intersection
back gives a point $x\notin A$ with $2t-x\in A$. Such points approach $t$
from below, so they contain the range of a strictly increasing sequence from
the permitted interval $(t-i_t,t)$ converging to $t$.

Maximality supplies $s\in\mathcal F_t$ meeting this range infinitely. If
$p_{t,s}\in U$, openness requires cofinitely much of $s$ to lie in $A$,
contradicting the chosen points. If $p_{t,s}\notin U$, openness of the
complement requires cofinitely much of $s^*$ to lie outside $A$, contradicting
their reflected points. Thus the indicated apex neighbourhood contains no
clopen apex neighbourhood, and the space is not zero-dimensional. $\blacksquare$
