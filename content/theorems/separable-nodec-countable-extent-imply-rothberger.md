---
name: 'Separable nodec spaces of countable extent are Rothberger'
kind: implication
hypotheses: [separable, nodec, countable-extent]
conclusion: rothberger
status: lean
lean: TopologyByExample.RigidTraces.rothberger
---
## Statement

Every [separable](../properties/separable.md)
[nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md) is
[Rothberger](../properties/rothberger.md).

## Proof

Fix a countable dense set $D$. The complement of every open
neighbourhood of $D$ is nowhere dense. All subsets of this
complement are nowhere dense and thus closed. The complement
is closed discrete and hence countable. Apply the
[countable concentration criterion](countable-concentration-rothberger.md). $\blacksquare$
