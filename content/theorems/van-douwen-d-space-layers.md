---
name: D-spaces with closed initial unions
kind: general
concerns: {properties: [van-douwen-d-space, weakly-sigma-discrete]}
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_layers
---
## Statement

Suppose $X=\bigcup_{n<\omega}D_n$, where each $D_n$ is a
[D-space](../properties/van-douwen-d-space.md) and each finite
initial union $F_n=\bigcup_{i<n}D_i$ is closed in $X$. Then $X$ is
a D-space. In particular a countable closed cover by D-spaces suffices.

## Proof

Given a neighbourhood assignment $N$, write $U(S)=\bigcup_{x\in S}N(x)$.
Start with $S_0=\varnothing$. Suppose $S_n$ is closed discrete and
$F_n\subseteq U(S_n)$. Then
$$
A_n=F_{n+1}\setminus U(S_n)
$$
is closed in $X$ and contained in $D_n$. It is a
[closed subspace of a D-space](closed-subspace-van-douwen-d-space.md).
Choose a closed discrete kernel $B_n$ for the restricted assignment
on $A_n$. It is closed discrete in $X$, so $S_{n+1}=S_n\cup B_n$
is closed discrete and $F_{n+1}\subseteq U(S_{n+1})$.

The union $S=\bigcup_n S_n$ is a kernel. Every point belongs to
some $U(S_n)$, and no centre chosen later belongs to that open set.
Thus $S$ agrees locally with a closed discrete set. $\blacksquare$
