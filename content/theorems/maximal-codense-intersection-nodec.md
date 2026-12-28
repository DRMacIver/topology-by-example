---
name: Refinements by intersections of maximal codense ideals are nodec
kind: general
concerns: {properties: [nodec]}
status: lean
lean: TopologyByExample.LocalRefinement.nodec_iInf
---
## Statement

Let $\mathcal I$ be the intersection of a family of
[maximal codense ideals](../glossary/maximal-codense-ideal.md)
on a space $X$. The topology with basis all $U\setminus E$
for $U$ open in $X$ and $E\in\mathcal I$ is [nodec](../properties/nodec.md).

## Proof

Suppose $A$ is nowhere dense in the refinement. If $A$ lies outside
one of the maximal codense ideals $\mathcal M$, maximality gives
$E\in\mathcal M$ and a nonempty open set $U$ of $X$ contained in
$E\cup A$.

For any $x\in U$, consider a basic neighbourhood $V\setminus F$ of
$x$ in the refinement. Since $E\cup F\in\mathcal M$, codensity
gives a point of $U\cap V$ outside $E\cup F$. This point belongs to
$A\cap(V\setminus F)$. Hence the refined closure of $A$ contains $U$,
a contradiction since $U$ is still open.

Thus $A\in\mathcal I$, so $X\setminus A$ is basic open and $A$ is closed.
$\blacksquare$
