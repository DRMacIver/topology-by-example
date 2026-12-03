---
name: Same cardinality as Rudin’s space
status: lean
lean: TopologyByExample.LexicographicDowkerCone.cardinality
---
## Statement

The lexicographic Dowker cone has the same cardinality as Rudin’s space $X$,
namely $\aleph_\omega^{\aleph_0}$.

## Proof

Rudin’s space has [cardinality](../../rudin-dowker-space/results/cardinality.md)
$\aleph_\omega^{\aleph_0}\geq2^{\aleph_0}=\mathfrak c$, so the
[cardinality of the cone](../../../theorems/pathless-cone-cardinality.md) is $|X|$,
which is $\aleph_\omega^{\aleph_0}$ by the cardinality formula for Rudin’s space above. $\blacksquare$
