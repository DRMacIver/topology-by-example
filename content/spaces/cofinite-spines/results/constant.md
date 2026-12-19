---
name: Continuous real functions are constant
order: 1
status: lean
lean: TopologyByExample.CofiniteSpines.constant
---
## Statement

Every continuous function $f$ from the
[space of spines of cofinite layers](../index.md) to $\mathbb R$
is constant.

## Proof

An enumeration without repetition of $L_{x,n}$ converges to every
point of this layer. For $n>0$ it also converges to $a_{x,n-1}$.
The image sequence has a unique limit in $\mathbb R$, so $f$ is
constant on each layer and has the same value on consecutive layers.
Now $a_{x,n}\to p$ as $n\to\infty$, so the common value on every
spine is $f(p)$. $\blacksquare$
