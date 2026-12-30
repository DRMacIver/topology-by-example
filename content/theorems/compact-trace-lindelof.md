---
name: In a regular space a countably compact subset of a Lindelöf subspace has compact closure in that subspace
kind: general
concerns: {properties: [regular, countably-compact, lindelof, compact]}
status: lean
lean: TopologyByExample.SpreadClosure.compact_trace
---
## Statement

In a [regular](../properties/regular.md) space let $D\subseteq L$, with $D$
[countably compact](../properties/countably-compact.md) and $L$
[Lindelöf](../properties/lindelof.md). Then $L\cap\overline D$ is
[compact](../properties/compact.md).

## Proof

Take an open cover of $L\cap\overline D$ by ambient open sets.
By regularity, around each point choose a closed neighbourhood lying
in one member of the cover. Their interiors cover the closed
subspace $L\cap\overline D$ of $L$, hence a countable family of
these interiors suffices. Finitely many cover $D$ by countable
compactness. The corresponding closed neighbourhoods then cover
$\overline D$, and their original cover members give the required
finite subcover. $\blacksquare$
