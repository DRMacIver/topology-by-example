---
name: 'Compactness of countably compact sets separated by $G_\delta$ sets'
kind: general
concerns: {properties: [compact, countably-compact, gdelta-points]}
status: lean
lean: TopologyByExample.CompactGDelta.compact_of_separated
---
## Statement

Let $A\subseteq K\subseteq X$, with $A$
[countably compact](../properties/countably-compact.md) and $K$
[compact](../properties/compact.md). Suppose each point of $K\setminus A$
belongs to a $G_\delta$ set in $X$ missing $A$. Then $A$ is compact.

## Proof

Suppose $A$ has a cover by open sets of $X$ with no finite subcover.
Extend it to a maximal family $\mathcal M$ of open sets with no finite
subfamily covering $A$. This is possible by Zorn’s lemma since every
finite subfamily of the union of a chain occurs in one member of the
chain.

Some $x\in K$ misses all members of $\mathcal M$, since otherwise
compactness gives a finite subcover of $K$. Then $x\notin A$, so
choose open neighbourhoods $U_n$ of $x$ whose intersection misses $A$.
For each $n$, maximality gives a finite family
$\mathcal F_n\subseteq\mathcal M$ such that $U_n$ and the members of
$\mathcal F_n$ cover $A$. Now $\bigcup_n\mathcal F_n$ is a countable
cover of $A$, so has a finite subcover, a contradiction. $\blacksquare$
