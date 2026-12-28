---
name: 'Compactness from a countable clopen algebra in dimension zero'
kind: implication
hypotheses: [countably-many-clopen-sets, zero-dimensional]
conclusion: compact
status: lean
lean: TopologyByExample.CountablyManyClopenSets.compact_of_zero
---
## Statement

A [zero-dimensional](../properties/zero-dimensional.md) space with
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [compact](../properties/compact.md).

## Proof

The space is [second countable](countable-clopens-zero-dimensional-imply-second-countable.md)
and hence [Lindelöf](second-countable-implies-lindelof.md).
Thus it is [ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md).
The [disjoint refinement argument](countable-clopens-ultraparacompact-imply-compact.md)
now gives compactness. $\blacksquare$
