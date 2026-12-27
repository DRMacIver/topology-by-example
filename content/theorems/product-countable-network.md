---
name: "Countable networks in binary products"
kind: transfer
operator: product
lean_universe: shared
rule: iff-all
property: countable-network
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CountableNetwork.prod
status: lean
lean: TopologyByExample.CountableNetwork.prod_iff
---
## Statement

A [product](../operators/product.md) of two spaces with
[countable networks](../properties/countable-network.md) has a countable
network. The converse holds when both factors are nonempty.

## Proof

If $\mathcal A$ and $\mathcal B$ are countable networks, the sets
$A\times B$ with $A\in\mathcal A$ and $B\in\mathcal B$ form a countable
network. Given a point in an open rectangle, choose in each coordinate
a network element containing the coordinate and contained in the prescribed
open set. Conversely, if both factors are nonempty, fix one coordinate
and intersect a countable network with the resulting copy of the other
factor. $\blacksquare$
