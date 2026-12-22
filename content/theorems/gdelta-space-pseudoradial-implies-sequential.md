---
name: Sequentiality of pseudoradial Gδ spaces
kind: implication
hypotheses: [gdelta-space, pseudoradial]
conclusion: sequential
status: lean
lean: TopologyByExample.RadialMore.Pseudo.sequential_of_gdeltaSpace
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md)
[$G_\delta$ space](../properties/gdelta-space.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. For $x\notin A$ the closure of $\{x\}$
misses $A$, since the space is [$R_0$](gdelta-space-implies-r0.md)
and a point in their intersection would give a constant sequence in
$A$ converging to $x$.

Write $\overline{\{x\}}=\bigcap_n U_n$ with $U_n$ open. Suppose a
transfinite sequence $(y_i)$ in $A$ converges to $x$. Choose $i_n$
such that $y_j\in U_0\cap\cdots\cap U_n$ whenever $j\ge i_n$.
For each $j$ the point $y_j$ misses some $U_m$, so $i_n>j$ for every
$n\ge m$. Hence the ordinary sequence $(y_{i_n})$ converges to $x$,
a contradiction. Thus $A$ is radially closed and pseudoradiality
makes it closed. $\blacksquare$
