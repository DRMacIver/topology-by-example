---
value: false
status: lean
lean: TopologyByExample.CoherentContinuum.not_homeomorphismFixedPointProperty
---
A node of level $1$ is given by its value at $0$, which can be any rational number. Adding $1$ to this value is an automorphism
$\sigma$ of the ordered set $N_1$. By [step (4) of the proof of strong local homogeneity](strongly-locally-homogeneous.md)
it acts on the set $B_1$ of nodes of level at least $1$ by adding $1$ to the value at $0$, and it induces a homeomorphism $\hat\sigma$ of $X$ such
that $\sigma(a)\in\hat\sigma(p)$ if and only if $a\in p$.

Suppose that $\hat\sigma(p)=p$. Then $\sigma(a)\in p$ for all $a\in p\cap B_1$. As $B_1$ meets every open interval of $B$, there is $a\in p\cap B_1$, and
so $p$ contains nodes whose values at $0$ are arbitrarily large. Every node $b$ is less than one of them. So $p=B$, a
contradiction. $\blacksquare$
