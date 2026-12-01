---
name: A product of two nonempty spaces has a σ-locally finite base iff both factors do
kind: transfer
operator: product
rule: iff-all
property: sigma-locally-finite-base
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.sigmaLocallyFiniteBase_prod
status: lean
lean: TopologyByExample.sigmaLocallyFiniteBase_prod_iff
---
## Statement

The product of two spaces with [σ-locally finite bases](../properties/sigma-locally-finite-base.md)
has a σ-locally finite base. Conversely, if both spaces are nonempty and their
product has a σ-locally finite base, then each factor has one.

## Proof

Write the bases as $\bigcup_i\mathcal B_i$ and $\bigcup_j\mathcal C_j$, with
each family locally finite. The rectangles $B\times C$ from these bases form
a base of the product. For each pair $(i,j)$, the rectangles with
$B\in\mathcal B_i$ and $C\in\mathcal C_j$ form a locally finite family.
Indeed, at $(x,y)$ choose neighbourhoods of $x$ and $y$ meeting only finitely
many members of the respective families. Their product meets only rectangles
formed from these finitely many choices. There are countably many pairs $(i,j)$.

For the converse, restricting a σ-locally finite base to any subspace gives a
base of that subspace, and each restricted family remains locally finite.
Fixing a point in either factor embeds the other as a subspace of the product.
$\blacksquare$
