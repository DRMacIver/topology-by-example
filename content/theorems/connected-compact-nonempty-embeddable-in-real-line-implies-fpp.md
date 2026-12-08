---
name: Nonempty compact connected subspaces of the real line have the fixed-point property
kind: implication
hypotheses:
- connected
- compact
- embeddable-in-real-line
conditions:
- nonempty
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.PolishSpaces.connected_compact_nonempty_embeddableInRealLine_fixedPointProperty
---
## Statement

Every nonempty [compact](../properties/compact.md) [connected](../properties/connected.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

The image in $\mathbb{R}$ is a nonempty compact interval $[a, b]$. Every continuous self-map of $[a, b]$ has a fixed point by the intermediate value theorem applied to $x \mapsto f(x) - x$. $\blacksquare$
