---
name: 'No torsion in degree two'
status: lean
lean: TopologyByExample.QuadraticEscapePairs.torsionFree_second_homology
order: 95
---
## Statement

The abelian group $H_2(\mathcal E;\mathbb Z)$ is torsion-free.

## Proof

If a nonzero class had finite order, a multiple would have prime
order $p$. As in the [field test](../../../theorems/homology-vanishing-field-test.md),
such a class requires a nonzero class in degree three modulo $p$.
This contradicts [vanishing over fields](higher.md). $\blacksquare$
