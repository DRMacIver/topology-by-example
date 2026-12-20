---
name: Strongly locally homogeneous Urysohn spaces are regular
kind: implication
hypotheses: [strongly-locally-homogeneous, urysohn]
conclusion: regular
status: lean
lean: TopologyByExample.StrongLocalRegularity.regular
---
## Statement

A [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[Urysohn](../properties/urysohn.md) space is [regular](../properties/regular.md).

## Proof

Fix $x$ and an open neighbourhood $V$ of $x$. Choose an open neighbourhood
$U\subseteq V$ of $x$ on which the homeomorphisms fixing every point outside $U$
act transitively. If $U=\{x\}$ then $U$ is already closed. Otherwise choose
such a homeomorphism $h$ moving $x$, and disjoint closed neighbourhoods
$A,B$ of $x,h(x)$ respectively. Then $A\cap h^{-1}(B)$ is a closed
neighbourhood of $x$. It lies in $U$, since any point of it fixed by $h$
would belong to $A\cap B$. $\blacksquare$
