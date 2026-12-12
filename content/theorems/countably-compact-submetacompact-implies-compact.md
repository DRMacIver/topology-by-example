---
name: Countably compact submetacompact spaces are compact
kind: implication
hypotheses: [countably-compact, submetacompact]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_submeta
---
## Statement

Countably compact submetacompact spaces are compact.

## Proof

Given an open cover of a closed countably compact subset $S$, take open representatives in $X$ and adjoin $X\setminus S$. Choose a sequence of open refinements attaining finite order at each point. At each stage let $D$ consist of the points of $S$ belonging to only countably many members of that refinement.

Finitely many points of $D$ suffice for the members containing one of them to cover $D$. Otherwise recursively choose points of $D$, each outside all members containing any earlier point. A cluster point in $S$ lies in an open member, which would then contain infinitely many terms, a contradiction.

Thus each $D$ is covered by countably many refinement members meeting $S$. Combining these over all stages and passing back to the original sets gives a countable subcover of $S$, hence a finite one. In particular the conclusion holds for $S=X$. $\blacksquare$
