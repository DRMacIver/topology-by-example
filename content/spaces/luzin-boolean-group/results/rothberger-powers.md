---
name: All subspaces of all finite powers are Rothberger
status: lean
lean: TopologyByExample.LuzinBoolean.hereditary_rothberger_powers
order: 6
---
## Statement

For every $n\in\mathbb N$, each subspace of $G^n$ is
[Rothberger](../../../properties/rothberger.md).

## Proof

Use induction, starting at the singleton $G^0$. Suppose every subspace
of $G^n$ is Rothberger. For each nowhere dense $M\subseteq K^{n+1}$,
the [decomposition](meagre-decomposition.md) covers
$G^{n+1}\cap M$ by countably many continuous images of $G^n$.

Every subspace of such an image is Rothberger. Pull its covers back
to the preimage subspace of $G^n$, select one member per cover, and use
the corresponding original members. Every subset of the union is
Rothberger too, by dividing the sequence into infinite blocks, one
for the intersection with each image.

Now $K^{n+1}$ is a separable compact Hausdorff group. Apply the
[nowhere dense remainder criterion](../../../theorems/rothberger-separable-baire-group-remainders.md)
to $G^{n+1}$ inside it. $\blacksquare$
