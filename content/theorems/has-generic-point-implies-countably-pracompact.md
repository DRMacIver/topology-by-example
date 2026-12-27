---
name: 'Spaces with a generic point are countably pracompact'
kind: implication
hypotheses: [has-generic-point]
conclusion: countably-pracompact
status: lean
lean: TopologyByExample.HasGenericPoint.countablyPracompact
---
## Statement

Every space with a [generic point](../properties/has-generic-point.md) is
[countably pracompact](../properties/countably-pracompact.md).

## Proof

The generic point forms a dense compact singleton, which
[witnesses countable pracompactness](dense-compact-implies-countably-pracompact.md). $\blacksquare$
