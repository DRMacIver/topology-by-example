---
name: 'Weakly Volterra spaces are nonempty'
kind: implication
hypotheses: [weakly-volterra]
conclusion: ~empty-space-property
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.not_empty
---
## Statement

A [weakly Volterra](../properties/weakly-volterra.md) space is
[nonempty](../properties/empty-space-property.md).

## Proof

Taking both dense $G_\delta$ sets equal to the whole space shows
that the whole space is nonempty. $\blacksquare$
