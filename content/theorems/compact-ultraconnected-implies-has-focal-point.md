---
name: Every nonempty compact ultraconnected space has a focal point
kind: implication
hypotheses: [compact, ultraconnected]
conclusion: has-focal-point
conditions: [nonempty]
status: lean
lean: TopologyByExample.HasFocalPoint.of_compact
---
## Statement

Every nonempty compact ultraconnected space has a focal point.

## Proof

The closures of singletons have the finite intersection property.
Indeed, a finite intersection containing a point $x$ contains $\overline{\{x\}}$
and therefore meets every further singleton closure by ultraconnectedness.
The empty intersection is nonempty by hypothesis. Compactness gives a point $p$
common to all the closures. Every neighbourhood of $p$ thus meets every
singleton, so $p$ is a focal point. $\blacksquare$
