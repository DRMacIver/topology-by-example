---
name: Uniform-height cones and $W$-spaces
kind: transfer
operator: uniform-cone
rule: iff-all
property: w-space
status: lean
lean: TopologyByExample.UniformCone.wSpace_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is a [$W$-space](../properties/w-space.md) if and only if $X$ is.

## Proof

*If $X$ is a $W$-space.* At the apex, the first player chooses the strip $\{z\in C_u(X):h(z)<1/(n+1)\}$ in round $n$, where $h$ is the height function. Every neighbourhood of the apex contains a strip $\{z:h(z)<\varepsilon\}$ with $\varepsilon>0$, so the chosen points converge to the apex.

Now consider a point $(x,t)$ with $t>0$. The interval $(0,1]$ is first countable and hence [a $W$-space](first-countable-implies-w-space.md). So [the product $X\times(0,1]$ is a $W$-space](product-w-space.md). It is an open subspace of $C_u(X)$, so a winning strategy at $(x,t)$ in $X\times(0,1]$ consists of neighbourhoods of $(x,t)$ in $C_u(X)$, and all points chosen from them lie in $X\times(0,1]$. So it is also a winning strategy in $C_u(X)$.

*If $C_u(X)$ is a $W$-space.* The copy $X\times\{1\}$ at height $1$ is a subspace homeomorphic to $X$. Let $x$ be a point of this subspace. The first player wins at $x$ in the subspace by intersecting the neighbourhoods of a winning strategy at $x$ in $C_u(X)$ with the subspace. $\blacksquare$
