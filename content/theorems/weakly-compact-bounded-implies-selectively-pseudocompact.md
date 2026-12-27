---
name: 'Weak compact-boundedness implies selective pseudocompactness'
kind: implication
hypotheses: [weakly-compact-bounded]
conclusion: selectively-pseudocompact
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.selectivelyPseudocompact
---
## Statement

Every [weakly compact-bounded](../properties/weakly-compact-bounded.md) space
is [selectively pseudocompact](../properties/selectively-pseudocompact.md).

## Proof

Take a compact set meeting infinitely many of the given nonempty open
sets, counting indices. Choose points in its intersections with these
sets. This subsequence has a cluster point by compactness. Make arbitrary
choices at the other indices. The cluster point persists. $\blacksquare$
