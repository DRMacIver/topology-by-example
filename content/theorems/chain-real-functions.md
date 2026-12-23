---
name: Real functions on chains along thick families
kind: general
status: lean
lean: TopologyByExample.JonesChain.exists_const
---
## Statement

Let $f\colon C_A(Z)\to\mathbb R$ be a continuous function on a [chain](../glossary/chain-along-thick-family.md). Then there is $c\in\mathbb R$ such that $f$ has the value $c$ at every apex, and for every $n\in\mathbb Z$ we have $f(\kappa_n(z_{i,0}))=c$ for all but countably many $i\in I$.

## Proof

For every $n$ the function $f\circ\kappa_n$ is [constant on the thick family up to countably many points](thick-family-real-functions.md). Let $c_n$ be this value. As $\kappa_n(z_{i,1})=\kappa_{n+1}(z_{i,0})$, the function $f$ has both the value $c_n$ and the value $c_{n+1}$ at this point for all but countably many $i$. Since $I$ is uncountable, $c_n=c_{n+1}$. So all $c_n$ are equal to one number $c$.

Suppose that $f(+\infty)\ne c$. Then $\{f\ne c\}$ is an open neighbourhood of $+\infty$. So for all sufficiently large $n$ the set $\{z:f(\kappa_n(z))\ne c\}$ belongs to the chain filter, and by the third property of a chain filter it contains all but countably many points of the thick family. This contradicts the choice of $c_n=c$. The argument for $-\infty$ is the same. $\blacksquare$
