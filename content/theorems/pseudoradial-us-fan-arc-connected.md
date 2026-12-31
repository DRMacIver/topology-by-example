---
name: 'Path connected pseudoradial spaces with unique sequential limits and countable fan tightness are arc connected'
kind: implication
hypotheses: [pseudoradial, unique-sequential-limits, countable-fan-tightness, path-connected]
conclusion: arc-connected
status: lean
lean: TopologyByExample.FanSequenceImages.arc
lean_proof: "TopologyByExample.FanSequenceImages.arc (h := h3)"
---
## Statement

A [path connected](../properties/path-connected.md)
[pseudoradial](../properties/pseudoradial.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md) and
[countable fan tightness](../properties/countable-fan-tightness.md) is
[arc connected](../properties/arc-connected.md).

## Proof

Any two distinct points can be joined by an
[injective path](unique-sequential-limits-path-connected-implies-injectively-path-connected.md).
The image of each closed subset of the interval is
[closed in the whole space](pseudoradial-us-fan-compact-images.md).
Thus the path is an embedding.
$\blacksquare$
