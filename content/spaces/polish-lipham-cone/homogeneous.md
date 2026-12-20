---
value: false
status: lean
lean: TopologyByExample.LiphamPolishCone.asymmetric
lean_proof: TopologyByExample.LiphamPolishCone.asymmetric required_pos_vidnyanszky_2d_coanalytic_2d_induction
---
## Proof

Every neighbourhood of a point of the fibre contains a copy of $R$.
Its trace on $R^{\mathbb N}$ contains a basic neighbourhood restricting
only finitely many coordinates. Varying one unrestricted coordinate and
fixing all others gives the copy.

Remove the points over the marks from the open graph. This
leaves a nonempty open set which, by the
[description of the unmarked part of $M$](../polish-biconnected-vl/index.md),
embeds in $(\Lambda\times C)\times\mathbb R$. Here
$\Lambda=\mathbb N^{\mathbb N}\times\mathbb N$ and $C$ is Cantor space.
Every subspace of this product has
[dimension at most one](../../properties/dim-at-most-one.md). Indeed,
splitting the real coordinate into rationals and irrationals gives two
zero-dimensional subspaces, so the dimension bound follows from the
[strip argument](../../theorems/product-zero-dimensional-real-line-subspace.md).

The [Rubin–Schori–Walsh space](../rsw-space/index.md) has dimension
greater than one. Thus no homeomorphism can send a point of the fibre
into this open set. $\blacksquare$
