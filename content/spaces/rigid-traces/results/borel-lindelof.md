---
name: 'The Borel Lindelöf subspaces'
order: 80
status: lean
lean: TopologyByExample.RigidTraces.borel_lindelof
---
## Statement

A subspace of $X$ is both Borel and Lindelöf exactly when it is
countable.

## Proof

A nonmeagre Borel set contains a closed discrete subset of size
$\mathfrak c$ by the [large set argument](inner-category.md), so it
cannot be Lindelöf. A meagre Lindelöf set must be countable by
the [Luzin criterion](lindelof-subspaces.md), applied to the set
itself. Conversely, countable subspaces are Lindelöf and their
points are closed in $X$. $\blacksquare$
