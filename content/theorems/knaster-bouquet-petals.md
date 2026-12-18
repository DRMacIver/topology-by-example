---
name: 'Category and convergent sequences in Knaster–Kuratowski bouquets'
kind: transfer
operator: knaster-bouquet
conditions: [arg1.nonempty]
clauses:
  - [result.second-category]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.MediumCluster10.knasterBouquet_not_isMeagre_univ
lean_proof: "⟨TopologyByExample.MediumCluster10.knasterBouquet_not_isMeagre_univ, TopologyByExample.MediumCluster10.knasterBouquet_not_sequentiallyDiscreteSpace⟩"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) over a nonempty space is of second category
and has a convergent sequence that is not eventually constant.

## Proof

Each open petal is a nonempty open subspace of the
[Baire fan](../spaces/knaster-kuratowski-fan/baire.md), hence is Baire.
Meagreness of the bouquet would imply meagreness of this open subspace.
The petal has no isolated points, since it is open in the connected
nondegenerate metric fan. A sequence of distinct points converging
to a given point can therefore be chosen in the petal. $\blacksquare$
