---
name: Indecomposability
status: lean
lean: TopologyByExample.BucketHandle.indecomposable
---
## Statement

The bucket-handle continuum $B$ is indecomposable.

## Proof

Apply the [inverse-limit criterion](../../../theorems/indecomposable-inverse-limit-criterion.md)
to the tent map $T$. If a connected subset of $I$ contains $0$ and
$1/2$, its image under $T$ is all of $I$. The same holds for a connected
subset containing $1/2$ and $1$.

Let connected sets $A,C$ cover $I$. If one contains $0,1/2$ or $1/2,1$,
its tent image is full. In the remaining case, the set containing
$1/2$ contains neither endpoint, so the other set contains both endpoints.
Connectedness then makes that other set all of $I$, and its image is
again full. The criterion proves indecomposability. $\blacksquare$
