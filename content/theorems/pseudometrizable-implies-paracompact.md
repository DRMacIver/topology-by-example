---
name: Pseudometrizable spaces are paracompact
kind: implication
hypotheses: [pseudometrizable]
conclusion: paracompact
status: lean
lean: TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
---
## Statement

Pseudometrizable spaces are paracompact.

## Proof

Identify points at distance zero. The pseudometric descends to a
metric on the quotient since replacing either point by one at distance
zero leaves the distance unchanged. Open sets are unions of balls, so
each is the preimage of an open set in the metric quotient.

An open cover therefore descends to an open cover of the quotient.
By [paracompactness of metric spaces](metrizable-implies-paracompact.md),
this cover has a locally finite open refinement. Its inverse images
refine the original cover, and pulling back neighbourhoods witnessing
local finiteness gives local finiteness upstairs. $\blacksquare$
