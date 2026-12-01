---
name: A countable set converging towards the dispersion point
status: lean
lean: TopologyByExample.RefinedErdosInfinity.exists_deletedSet
---
## Statement

In the original complete Erdős dispersion space $X$, there is a countable
set $K$ such that $p\notin K$, $p\in\overline K$, $K\cup\{p\}$ is closed
and $X\setminus K$ is dense.

## Proof

The original space is a nontrivial connected Hausdorff space, so it has no
isolated points: an open singleton would also be closed and would disconnect
the space. It is first countable and Baire because it is completely metrizable.
Apply the [convergent-set theorem](../../../theorems/refinement-sequence-set.md)
at $p$. $\blacksquare$
