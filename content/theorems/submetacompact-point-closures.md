---
name: 'Compact point closures in submetacompact spaces'
kind: implication
hypotheses: [submetacompact]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.isCompact_closure_singleton_of_submetacompact
---
## Statement

Every [submetacompact](../properties/submetacompact.md) space has
[compact point closures](../properties/compact-point-closures.md).

## Proof

Given a cover of $K=\overline{\{x\}}$ by open sets in $X$, adjoin
$X\setminus K$. From the sequence of open refinements covering $X$,
choose one in which $x$ belongs to only finitely many members.
Every member meeting $K$ contains $x$. Those finitely many members
therefore cover $K$, and each lies in a member of the original cover. $\blacksquare$
