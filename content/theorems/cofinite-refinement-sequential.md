---
name: Sequentiality and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.CofiniteRefinement.sequentialSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [sequential](../properties/sequential.md) if and only if $X$ is.

## Proof

Write $S_z$ for the intersection of the original neighbourhoods of $z$.
Assume $X$ is sequential and $A$ is sequentially closed in $R(X)$.
Suppose $x$ is in the refined closure of $A$ but outside $A$.
Then $A\cap S_x$ is finite, since otherwise an injective sequence there
converges to $x$ in $R(X)$. Consequently $x$ is in the original closure
of $D=A\setminus S_x$.

Consider $C=\{z:S_z\cap D\ne\varnothing\}$. This set contains $D$ and
misses $x$. We show it is sequentially closed in $X$, contradicting
sequentiality. Given $z_n\in C$ converging to $z$, choose
$a_n\in S_{z_n}\cap D$. Then $a_n\to z$ in $X$. If $z\in S_x$,
we also have $a_n\to x$ in $X$. Each value of this sequence misses
some neighbourhood of $x$, so the sequence eventually avoids any finite
set and converges to $x$ in $R(X)$, a contradiction. Thus $z\notin S_x$.
If $S_z$ misses $D$, the same finite avoidance argument gives $a_n\to z$
in $R(X)$, so $z\in A$ and hence $z\in D$. This contradicts $z\in S_z$.
Thus $z\in C$ as required.

Conversely, every sequentially closed set $A$ in $X$ is sequentially
closed in $R(X)$, hence closed there if $R(X)$ is sequential. At any
$x\notin A$, constant sequences show $S_x\cap A=\varnothing$.
The [finite exclusion argument](cofinite-refinement-countable-tightness.md)
now puts $x$ outside the original closure too. $\blacksquare$
