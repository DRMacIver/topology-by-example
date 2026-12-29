---
name: Strongly zero-dimensional spaces with countably many clopen sets are pseudocompact
kind: implication
hypotheses: [countably-many-clopen-sets, strongly-zero-dimensional]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.CountablyManyClopenSets.pseudocompact
---
## Statement

Every [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
space with [countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [pseudocompact](../properties/pseudocompact.md).

## Proof

The real line is metrizable and second countable, so it is
[perfectly normal](metrizable-implies-perfectly-normal.md) and
[hereditarily Lindelöf](second-countable-implies-hereditarily-lindelof.md).
The image of any continuous real function on the space is therefore
[countably compact](countable-clopens-strongly-zero-dimensional-countably-compact-images.md)
and Lindelöf, hence [compact](lindelof-countably-compact-implies-compact.md)
and bounded. $\blacksquare$
