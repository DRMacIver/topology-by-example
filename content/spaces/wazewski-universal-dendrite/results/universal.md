---
name: Universality for dendrites
status: lean
lean: TopologyByExample.UniversalDendriteConstruction.universal
references:
  - {source: nadler-continuum-theory, locator: "10.37, pp. 183–185"}
---
## Statement

Every dendrite has a closed topological embedding in $D_\omega$.
The source dendrite may be a singleton.

## Proof

The set $P$ of retained ports is nonempty and countable. It
[meets every nondegenerate subcontinuum](branch-points-continuumwise-dense.md),
and removing any of its points leaves
[infinitely many components](branch-points.md).
The [branching-dendrite universality criterion](../../../theorems/branching-dendrite-universality.md)
therefore gives a closed embedding of every dendrite into $D_\omega$.
$\blacksquare$
