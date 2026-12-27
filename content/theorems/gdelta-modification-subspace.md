---
name: Subspaces and $G_\delta$ modifications
kind: general
concerns: {operators: [gdelta-modification]}
status: lean
lean: TopologyByExample.GDeltaModification.embedding
---
## Statement

An embedding $X\to Y$ induces an embedding of the
[$G_\delta$ modifications](../operators/gdelta-modification.md)
$X_\delta\to Y_\delta$. In particular the modification of a subspace
has the subspace topology from the modified ambient space.

## Proof

The [inducing map theorem](gdelta-modification-inducing.md) gives
the required topology, and the map remains injective. $\blacksquare$
