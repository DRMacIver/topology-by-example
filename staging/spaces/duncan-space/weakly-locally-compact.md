---
value: false
status: lean
lean: TopologyByExample.DuncanSpace.not_weaklyLocallyCompactSpace
---
Let $C$ be compact and $x\in X$. Each coordinate projection of $C$ is a
finite subset of the discrete natural numbers. Choose $b_n$ bounding its
$n$th projection.

Delete $b_n+1$ successive terms of $x$, starting at index $n$, to obtain
$y^{(n)}$. Its $n$th term is $x_{n+b_n+1}>b_n$, so $y^{(n)}\notin C$.
The deletion [preserves density](results/finite-changes.md), and every fixed
initial segment eventually remains unchanged. Thus $y^{(n)}\to x$.
Consequently $C$ cannot be a neighbourhood of $x$. $\blacksquare$
