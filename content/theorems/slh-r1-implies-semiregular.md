---
name: Strongly locally homogeneous R₁ spaces are semiregular
kind: implication
hypotheses: [strongly-locally-homogeneous, r1]
conclusion: semiregular
status: lean
lean: TopologyByExample.StrongLocalRegularity.semiregular
---
## Statement

A [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[R₁](../properties/r1.md) space is [semiregular](../properties/semiregular.md).

## Proof

Given an open neighbourhood $V$ of $x$, choose an open neighbourhood
$U\subseteq V$ of $x$ on which the homeomorphisms fixing every point
outside $U$ act transitively. If every point of $U$ is indistinguishable
from $x$, then $U$ is exactly the indistinguishability class of $x$.
This class is closed by R₁, so $U$ is clopen.

Otherwise choose such a homeomorphism $h$ taking $x$ to a distinguishable
point of $U$. Take disjoint open neighbourhoods $A,B$ of $x,h(x)$ and
put $W=A\cap h^{-1}(B)$. Then $\operatorname{int}\overline W$ is a
regular open neighbourhood of $x$. It lies in
$\operatorname{int}\overline A\cap h^{-1}(\overline B)$, which contains
no fixed point of $h$. Indeed, $B$ misses $\overline A$, so its closure
misses $\operatorname{int}\overline A$. Hence
$\operatorname{int}\overline W\subseteq U\subseteq V$. $\blacksquare$
