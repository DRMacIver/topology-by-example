---
value: true
status: lean
lean: instance
---
The original space is [completely metrizable](../complete-erdos-dispersion-space/completely-metrizable.md),
and hence [Baire](../../theorems/completely-metrizable-implies-baire.md).
Since $K$ is countable and the original topology is Hausdorff,
$D=\bigcap_{x\in K}(X\setminus\{x\})$ is a countable intersection of open sets.
It is dense by its choice. Therefore $D$ is a
[Baire subspace](../../theorems/dense-gdelta-baire-subspace.md) of the original space.

Declaring a dense Baire subspace open
[preserves the Baire property](../../theorems/dense-open-refinement-baire.md).
Applying this to $D$ proves the claim. $\blacksquare$
