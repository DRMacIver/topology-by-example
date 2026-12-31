---
name: Basically disconnected spaces with countably many clopen sets are functionally countable
kind: implication
hypotheses: [countably-many-clopen-sets, basically-disconnected]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.CountablyManyClopenSets.functionallyCountable_of_basicallyDisconnected
---
## Statement

Every [basically disconnected](../properties/basically-disconnected.md)
space with [countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [functionally countable](../properties/functionally-countable.md).

## Proof

Basic disconnectedness implies
[strong zero-dimensionality](basically-disconnected-implies-strongly-zero-dimensional.md)
and the [F-space property in the zero-set sense](basically-disconnected-implies-zero-set-f-space.md).
The real line is [perfectly normal](metrizable-implies-perfectly-normal.md)
and Hausdorff, so every continuous real function has
[finite range](countable-clopens-zero-set-f-space-finite-images.md). $\blacksquare$
