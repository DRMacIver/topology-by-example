---
value: true
status: lean
lean: instance
---
The original space $X$ is
[completely metrizable](../complete-erdos-dispersion-space/completely-metrizable.md),
and hence [Baire](../../theorems/completely-metrizable-implies-baire.md). Since
$K$ is countable and the original topology is Hausdorff, each complement
$X \setminus \{x\}$ ($x \in K$) is open in the original topology, so
$D = \bigcap_{x \in K} (X \setminus \{x\})$ is a countable intersection of open
sets in the original topology. It is dense in the original topology by choice
of $K$, so $D$ is a [Baire subspace](../../theorems/dense-gdelta-baire-subspace.md)
of $X$.

Declaring a dense Baire subspace open
[preserves the Baire property](../../theorems/dense-open-refinement-baire.md).
Applying this to $D$ shows that the refined space is Baire. $\blacksquare$
