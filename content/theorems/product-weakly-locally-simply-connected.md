---
name: Simply connected neighbourhoods in a binary product
kind: transfer
operator: product
rule: all-implies
property: weakly-locally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.WeakLocalSimple.prod
lean_proof: TopologyByExample.LocalHomotopy.WeakLocalSimple.prod h1 h2
---
## Statement

If $X$ and $Y$ are [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
then so is their [product](../operators/product.md).

## Proof

At $(x,y)$ take the product of a simply connected neighbourhood of
$x$ and one of $y$. This is a neighbourhood of $(x,y)$ and carries
the product of the subspace topologies. It is path connected, and
any loop contracts by combining contractions of its coordinate loops.
$\blacksquare$
