---
name: 'Door spaces that fail anticompactness are almost discrete'
kind: implication
hypotheses: [door, ~anticompact]
conclusion: almost-discrete
status: lean
lean: TopologyByExample.DoorSpace.almostDiscrete_of_not_anticompact
cross_ids:
  pi-base: [T000700]
---
## Statement

A door space containing an infinite compact subset is almost discrete.

## Proof

Let $K$ be an infinite compact set. There must be a nonisolated
point, since discrete spaces have only finite compact subsets.
Suppose there are two distinct nonisolated points $p,q$.

Every infinite subset of $K$ contains a subset that is not closed.
Otherwise that infinite subset would be closed in $K$ and discrete,
contradicting compactness. Taking two disjoint infinite subsets
avoiding $p,q$ gives disjoint sets $A,B$ avoiding $p,q$, neither closed.

Every nonisolated point $x$ belongs to $\overline A$. Otherwise
$A\cup\{x\}$ would still fail to be closed, hence be open by the door
property. Intersecting it with the complement of $\overline A$ would
isolate $x$. Now $A\cup\{p\}$ omits $q$ but its closure contains $q$, so it too
is open. The same holds for $B\cup\{p\}$. Their intersection isolates
$p$, a contradiction. $\blacksquare$
