---
name: 'Locally path connected pseudoradial spaces with unique sequential limits and countable fan tightness are locally arc connected'
kind: implication
hypotheses: [pseudoradial, unique-sequential-limits, countable-fan-tightness, locally-path-connected]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.FanSequenceImages.locally_arc
lean_proof: "TopologyByExample.FanSequenceImages.locally_arc (h := h3)"
---
## Statement

A [locally path connected](../properties/locally-path-connected.md)
[pseudoradial](../properties/pseudoradial.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md) and
[countable fan tightness](../properties/countable-fan-tightness.md) is
[locally arc connected](../properties/locally-arc-connected.md).

## Proof

Each point has a base of open neighbourhoods in which any two distinct
points can be joined by an [injective path](unique-sequential-limits-locally-path-connected-implies-locally-injectively-path-connected.md).
The image of each closed subset of the interval is
[closed in the whole space](pseudoradial-us-fan-compact-images.md).
Thus the path is an embedding, also when regarded as a map into the neighbourhood.
$\blacksquare$
