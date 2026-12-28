---
name: Only the lower endpoint of the spine is pseudo-unstable on the spine
status: lean
lean: TopologyByExample.PseudoArcSubsetCone.Extended.pseudoSpine
order: 2
---
## Statement

For $-1\le s\le1$, the point $\sigma(s)$ is
[pseudo-unstable](../../../theorems/pseudo-unstable-point-criterion.md)
if and only if $s=-1$.

## Proof

*At the lower endpoint.* The [contraction to the apex](../contractible.md)
raises the height strictly at every positive time below the apex.
Using $[0,1]$ as the parameter space gives a pseudo-deformation off
$\sigma(-1)$.

*At all other heights.* Every sufficiently small perturbation of the
identity must hit the prescribed point, by
[stability on the interior of the spine](../../../theorems/weighted-subset-cone-stability.md)
for $-1<s<1$ and [stability of the apex](../../../theorems/weighted-subset-cone-apex.md)
for $s=1$. Both apply because the
[pseudo-arc has only constant paths](../../pseudo-arc/totally-path-disconnected.md).
The [small connected family criterion](../../../theorems/pseudo-unstable-point-criterion.md)
rules out pseudo-instability. $\blacksquare$
