---
name: Nontrivial point stabilizers pass to a product
kind: transfer
operator: product
clauses:
  - [~arg1.nontrivial-point-stabilizers, result.nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.RigidChainProduct.stabilizers
---
## Statement

If every point of $X$ has
[nontrivial stabilizer](../properties/nontrivial-point-stabilizers.md),
then so does every point of the [product](../operators/product.md)
$X\times Y$.

## Proof

Given $(x,y)$, take a nonidentity homeomorphism of $X$ fixing $x$.
Its product with the identity of $Y$ fixes $(x,y)$. If the original
map moves $z$, the product moves $(z,y)$.
