---
name: 'Products preserve σ-locally finite $k$-networks'
kind: transfer
operator: product
rule: all-implies
property: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.product
---
## Statement

If both factors have a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md),
so does their [product](../operators/product.md).

## Proof

Write the two $k$-networks as $\bigcup_i\mathcal B_i$ and
$\bigcup_j\mathcal C_j$ with each family locally finite. Use all
rectangles formed from their members.

For fixed $i,j$ take neighbourhoods of the coordinates meeting only
finitely many members of $\mathcal B_i$ and $\mathcal C_j$ respectively.
Their product meets only finitely many of the rectangles in that
layer. Each compact set therefore meets finitely many rectangles
in the layer, by taking finitely many such neighbourhoods to cover
it. There are countably many layers, so the
[rectangle criterion](k-network-rectangles-countable-compact-intersections.md)
gives a $k$-network. $\blacksquare$
