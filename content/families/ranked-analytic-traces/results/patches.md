---
name: 'Countably many exceptional copies'
order: 12
status: lean
lean: TopologyByExample.RankedTrace.cover_patches
---
## Statement

From any open cover of $A\subseteq L(r)$ one can select countably
many members covering all of $A$ except for a subset of a countable
union of copies $g[K]$.

## Proof

At each point of $A$ choose a basic neighbourhood inside a member
of the cover. The ordinary open parts cover $A$, so countably many
of them suffice. Keep the corresponding cover members. Every missed
point lies in one of the finitely many copies involved in one of the
selected neighbourhoods. $\blacksquare$
