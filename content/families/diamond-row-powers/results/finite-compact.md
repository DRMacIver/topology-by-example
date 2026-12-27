---
name: 'Countably compact subspaces of finite powers'
order: 12
status: lean
lean: TopologyByExample.DiamondRows.Construction.compact_countable
when: [finite]
---
## Statement

Every countably compact subspace of a finite power of $X_C$ is countable.

## Proof

Such a subspace has a [countable base](compact.md) and is therefore
[first countable](subspaces.md). The
[finite power result](finite-first.md) gives countability.
$\blacksquare$
