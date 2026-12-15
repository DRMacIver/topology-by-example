---
name: 'Every GO-space is radial'
kind: implication
hypotheses: [go-space]
conclusion: radial
status: lean
lean: TopologyByExample.radial_go
---
## Statement

Every GO-space is radial.

## Proof

Suppose $x$ belongs to the closure of $A$. If $x\in A$ use the constant sequence. Otherwise $x$
lies in the closure of the part of $A$ to its left or to its right. Reverse the order if
necessary to take the first case.

Choose a cofinal well-ordered subset of $A\cap(-\infty,x)$, for example by successively choosing
a strict upper bound in this set as long as one exists. The process must stop since all choices
are distinct. Each convex neighbourhood of $x$ contains a point of $A$ below $x$, so it contains
every term from some stage onward. These neighbourhoods form a base. $\blacksquare$
