---
name: 'Reflection of countable dense homogeneity'
order: 10
status: lean
lean: TopologyByExample.ThinDeletion.cdh_iff
when: [regular]
---
## Statement

For regular $X$, the space $X_\kappa$ is
[countable dense homogeneous](../../../properties/countable-dense-homogeneous.md)
if and only if $X$ is.

## Proof

*From $X$ to the refinement.* A pair of countable dense sets
remains such a pair in the [original topology](density.md).
A homeomorphism taking the first onto the second [lifts](symmetries.md).

*From the refinement to $X$.* A countable dense set in $X$ stays
dense. A matching homeomorphism between such sets in the refinement
[descends](symmetries.md) by regularity. $\blacksquare$
