---
name: Star-Lindelöf P-spaces are functionally countable
kind: implication
hypotheses: [p-space, star-lindelof]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_pSpace_starLindelof
---
## Statement

Every [star-Lindelöf](../properties/star-lindelof.md)
[P-space](../properties/p-space.md) is
[functionally countable](../properties/functionally-countable.md).

## Proof

Every continuous real-valued function on a P-space is
[locally constant](p-space-maps-to-gdelta-points.md),
since real singletons are $G_\delta$ sets. The star-Lindelöf
property then gives
[countable range](star-lindelof-locally-constant-countable-range.md). $\blacksquare$
