---
name: CW-complexes are sequential
kind: implication
hypotheses: [cw-complex]
conclusion: sequential
status: lean
lean: TopologyByExample.CWComplexes.cw_sequential
---
## Statement

Every [CW-complex](../properties/cw-complex.md) is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. Its preimage under each characteristic
map is sequentially closed in a closed Euclidean ball, hence closed
and compact. Its image back in the complex is precisely the
intersection of $A$ with the corresponding closed cell.
That intersection is compact and therefore closed since the space
is Hausdorff. The weak topology now gives that $A$ is closed. $\blacksquare$
