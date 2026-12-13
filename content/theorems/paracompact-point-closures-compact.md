---
name: Point closures in paracompact spaces are compact
kind: general
concerns:
  properties: [paracompact, compact]
status: lean
lean: TopologyByExample.compact_point_closure_of_paracompact
---
## Statement

In every [paracompact](../properties/paracompact.md) space the closure
of each singleton is [compact](../properties/compact.md).

## Proof

Given a cover of $K=\overline{\{x\}}$ by open sets of the space, add
$X\setminus K$ and take a locally finite open refinement. Every member
meeting $K$ contains $x$, so only finitely many members meet $K$. Each
of these is contained in one of the original open sets. They therefore
give a finite subcover of $K$. $\blacksquare$
