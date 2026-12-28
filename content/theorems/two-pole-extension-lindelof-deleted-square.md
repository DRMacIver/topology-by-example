---
name: The deleted square of a two-pole extension is compact
kind: transfer
operator: two-pole-extension
clauses:
  - [result.lindelof-deleted-square]
status: lean
lean: TopologyByExample.TwoPoleExtension.lindelofDeletedSquare
---
## Statement

Every [two-pole extension](../operators/two-pole-extension.md)
has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md).
In fact its deleted square is compact.

## Proof

Write $p,q$ for the two poles and $X$ for the original space.
Given an open cover of the deleted square, choose members
containing $(p,q)$ and $(q,p)$. The first contains every
off-diagonal pair in $(X\cup\{p\})\times(X\cup\{q\})$,
because every neighbourhood of either pole contains $X$.
The second covers every off-diagonal pair in the opposite
rectangle. Together they cover the deleted square. $\blacksquare$
