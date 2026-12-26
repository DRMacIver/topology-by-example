---
name: Products of locally contractible spaces
kind: transfer
operator: product
rule: all-implies
property: locally-contractible
status: lean
lean: TopologyByExample.LocalHomotopy.LocalContractible.prod
lean_proof: TopologyByExample.LocalHomotopy.LocalContractible.prod h1 h2
---
## Statement

If $X$ and $Y$ are [locally contractible](../properties/locally-contractible.md),
then so is their [product](../operators/product.md).

## Proof

Choose a basis of contractible open sets in each factor. The products
of pairs of these sets form a basis of open rectangles in $X \times Y$.
Each rectangle carries the product of the two subspace topologies, so
[it is contractible](product-contractible.md). $\blacksquare$
