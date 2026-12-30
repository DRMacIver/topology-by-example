---
name: A closed D-space with discrete complement
kind: general
concerns: {properties: [van-douwen-d-space, discrete]}
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_discrete_compl
---
## Statement

Suppose $Y$ is a closed subspace of $X$ and $X\setminus Y$ is
[discrete](../properties/discrete.md). If $Y$ is a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md),
then so is $X$.

## Proof

Given an assignment of open neighbourhoods $U_x$ in $X$, apply
the D-property in $Y$ to $y\mapsto U_y\cap Y$. Obtain a closed
discrete subset $D$ of $Y$ with $Y\subseteq\bigcup_{d\in D}U_d$.
It is closed in $X$ since $Y$ is.

The uncovered set $C=X\setminus\bigcup_{d\in D}U_d$ is closed
in $X$ and discrete since it lies in $X\setminus Y$.
The union $D\cup C$ is closed and discrete, and its assigned
neighbourhoods cover $X$. $\blacksquare$
