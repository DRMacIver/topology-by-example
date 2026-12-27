---
name: "Open subspaces of almost hereditarily Lindelöf spaces"
kind: general
concerns: {properties: [almost-hereditarily-lindelof]}
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.of_openEmbedding
---
## Statement

Every open subspace of an [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md) space is almost hereditarily Lindelöf.

## Proof

An open set of the subspace is open in the ambient space. Make the
selection there and intersect the resulting closures with the subspace
to obtain the relative closures. $\blacksquare$
