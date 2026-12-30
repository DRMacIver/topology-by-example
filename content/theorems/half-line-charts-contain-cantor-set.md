---
name: Nonempty spaces with half-line charts contain a Cantor set
kind: implication
hypotheses: [locally-half-line]
conclusion: contains-cantor-set
conditions: [nonempty]
status: lean
lean: TopologyByExample.HalfLineBridges.Bends.cantor
---
## Statement

Every nonempty space [locally a Euclidean half-line](../properties/locally-half-line.md)
[contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

The image of a chart is a nonempty relatively open subset of $[0,\infty)$.
It contains a nonempty open interval of positive reals, even if the chosen
point has coordinate zero. This gives an open copy of the real line in the
space. The real line contains a
[copy of the Cantor set](../spaces/cantor-set/index.md), so the ambient
space contains one too. $\blacksquare$
