---
name: "Separating closed sets by countable unions of clopen sets"
kind: general
concerns: {properties: [ultranormal]}
status: lean
lean: TopologyByExample.UltranormalSpace.of_countable_clopen_unions
---
## Statement

Suppose every open subset of $X$ is a countable union of
clopen sets. Then $X$ is [ultranormal](../properties/ultranormal.md).

## Proof

Given disjoint closed sets $A,B$, write
$X\setminus B=\bigcup_n U_n$ and $X\setminus A=\bigcup_n V_n$
with all $U_n,V_n$ clopen. Put
$$
W_n=U_n\setminus\bigcup_{k\le n} V_k,
\qquad W=\bigcup_n W_n.
$$
Each $W_n$ is clopen and $A\subseteq W\subseteq X\setminus B$.
If $x\notin W$, choose $j$ with $x\in V_j$. Then
$V_j\setminus\bigcup_{n<j} W_n$ is an open neighbourhood of $x$
disjoint from $W$. Hence $W$ is clopen. $\blacksquare$
