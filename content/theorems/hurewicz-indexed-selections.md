---
name: Finite selections with eventual coverage
kind: general
concerns: {properties: [hurewicz]}
status: lean
lean: TopologyByExample.SelectionPrinciples.hurewicz_iff_indexed
---
## Statement

A space $X$ is [Hurewicz](../properties/hurewicz.md) if and only if, for every
sequence of indexed open covers $(U_{n,i})_{i\in I_n}$, one can choose finite
$F_n\subseteq I_n$ such that each $x\in X$ belongs to $\bigcup_{i\in F_n}U_{n,i}$
for every sufficiently large $n$. The covers may have repeated members or include $X$.

## Proof

Suppose $X$ is Hurewicz. Each open cover has a countable subcover.
Indeed, if it has no finite subcover, apply the definition to the constant sequence
of that cover and take the union of the chosen families. For nonempty $X$,
list a countable subcover of each given cover, repeating labels if necessary.
The [initial segment argument](hurewicz-powers-groupable.md) for countable
covers gives a finite initial part of each list with the required eventual coverage.
For empty $X$ take empty selections.

Conversely, apply the indexed condition to covers with no finite subcover.
The chosen unions are proper. None can occur infinitely often, since any point
outside it would then be missed infinitely often. There are therefore infinitely
many distinct unions, and each point misses only finitely many of them. $\blacksquare$
