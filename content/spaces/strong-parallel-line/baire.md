---
value: true
status: lean
lean: TopologyByExample.StrongParallelLine.baireSpace
---
## Proof

The upper line $B$ is [open and dense](results/finer-than-double-arrow.md), so by the theorem that
[a space with a dense open Baire subspace is a Baire space](../../theorems/baire-dense-open-subspace.md)
it suffices to show that $B$, with the subspace topology, is a Baire space.

The map $\pi : B \to [0, 1)$ is continuous, since the identity map $X \to D$ and the projection of
$D$ onto $[0, 1]$ are continuous, and it is surjective. The interval $[0, 1)$ is a Baire space: it
is the intersection of a closed and an open subset of $\mathbb{R}$, so it is completely
metrizable, and [completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md).
A nonempty open subset of $B$ contains, by the
[description of the neighbourhoods](results/neighbourhoods.md), a set $\{s \in B : (x, 1) \le s < u\}$
with $u > (x, 1)$, and so the preimage under $\pi$ of the nonempty open interval
$(x, \pi(u)) \cap [0, 1)$. By the theorem that
[a space mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets is Baire](../../theorems/baire-continuous-surjection.md),
$B$ is a Baire space. $\blacksquare$
