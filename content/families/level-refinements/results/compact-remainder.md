---
name: A compact remainder retains its usual topology
order: 13
when: [bounded-remainder]
status: lean
lean: TopologyByExample.LevelRefinement.Beta.free_homeomorph
---
## Statement

If $h$ is bounded on $R$, the refined remainder is homeomorphic to
the ordinary Stone–Čech remainder.

## Proof

The ordinary remainder is a [compact](../../../spaces/stone-cech-remainder/compact.md)
subset of $\beta\mathbb N$. Since $h$ is bounded on it, it is
[compact in the refinement](../../../theorems/level-ideal-compactness.md)
as well. The identity from the refined remainder to the ordinary one
is a continuous bijection from a compact space to a Hausdorff space.
It is therefore a homeomorphism. $\blacksquare$
