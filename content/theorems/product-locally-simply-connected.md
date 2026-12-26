---
name: Products of locally simply connected spaces
kind: transfer
operator: product
rule: all-implies
property: locally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.LocalSimple.prod
lean_proof: TopologyByExample.LocalHomotopy.LocalSimple.prod h1 h2
---
## Statement

If $X$ and $Y$ are [locally simply connected](../properties/locally-simply-connected.md),
then so is their [product](../operators/product.md).

## Proof

Take a basis of simply connected open sets in each factor. Pairing
the two bases gives a basis of open rectangles in $X \times Y$.
Each rectangle carries the product of the two subspace topologies, so
[it is simply connected](product-simply-connected.md). $\blacksquare$
