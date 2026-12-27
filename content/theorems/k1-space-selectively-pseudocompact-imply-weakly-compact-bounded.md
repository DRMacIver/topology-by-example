---
name: 'Weak compact-boundedness of selectively pseudocompact $k_1$-spaces'
kind: implication
hypotheses: [k1-space, selectively-pseudocompact]
conclusion: weakly-compact-bounded
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.of_selectivelyPseudocompact
---
## Statement

Every [selectively pseudocompact](../properties/selectively-pseudocompact.md)
[$k_1$-space](../properties/k1-space.md) is
[weakly compact-bounded](../properties/weakly-compact-bounded.md).

## Proof

Given a sequence of nonempty open sets, choose points with a cluster
point. A [compact set contains a subsequence](k1-space-clustering-sequence-compact.md),
so this compact set meets the given open sets at infinitely many indices. $\blacksquare$
