---
name: Compact closure of a countably compact set in a Lindelöf subspace
kind: general
concerns: {properties: [regular, countably-compact, lindelof, compact]}
status: lean
lean: TopologyByExample.SpreadClosure.compact_trace
---
## Statement

In a regular space let $D\subseteq L$, with $D$ countably compact
and $L$ Lindelöf. Then $L\cap\overline D$ is compact.

## Proof

Take an open cover of $L\cap\overline D$ by ambient open sets.
By regularity, around each point choose a closed neighbourhood lying
in one member of the cover. Their interiors cover the closed
subspace $L\cap\overline D$ of $L$, hence a countable family of
these interiors suffices. Finitely many cover $D$ by countable
compactness. The corresponding closed neighbourhoods then cover
$\overline D$, and their original cover members give the required
finite subcover. $\blacksquare$
