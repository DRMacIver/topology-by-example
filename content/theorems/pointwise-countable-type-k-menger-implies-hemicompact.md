---
name: Hemicompactness from pointwise countable type and $k$-Menger selection
kind: implication
hypotheses: [pointwise-countable-type, k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.PointwiseCountableType.hemicompact
---
## Statement

Every [$k$-Menger](../properties/k-menger.md) space
[of pointwise countable type](../properties/pointwise-countable-type.md)
is [hemicompact](../properties/hemicompact.md).

## Proof

Use the forward direction of the
[$k$-Menger characterisation of hemicompactness](pointwise-countable-type-k-menger-hemicompact.md).
At each point the countable outer base of a compact set through it
supplies the required sequence of neighbourhoods. $\blacksquare$
