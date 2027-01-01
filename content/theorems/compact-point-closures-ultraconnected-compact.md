---
name: 'An ultraconnected space with compact point closures is compact'
kind: implication
hypotheses: [compact-point-closures, ultraconnected]
conclusion: compact
status: lean
lean: TopologyByExample.CompactPointClosures.compact_of_ultraconnected
---
## Statement

An [ultraconnected](../properties/ultraconnected.md) space with
[compact point closures](../properties/compact-point-closures.md)
is [compact](../properties/compact.md).

## Proof

Suppose the space is nonempty and choose $x$. From any open cover
take finitely many members covering $\overline{\{x\}}$. Given any $y$,
choose $z\in\overline{\{x\}}\cap\overline{\{y\}}$. One of the chosen
open sets contains $z$, hence also $y$. Thus those sets cover the
space. The empty space is compact as well. $\blacksquare$
