---
name: P-spaces contain no Cantor set
kind: implication
hypotheses: [contains-cantor-set]
conclusion: ~p-space
status: lean
lean: TopologyByExample.ContainsCantorSet.not_pSpace
---
## Statement

A space [containing a Cantor set](../properties/contains-cantor-set.md)
cannot be a [P-space](../properties/p-space.md).

## Proof

A copy of Cantor space in a P-space would
[itself be a P-space](p-space-subspace.md). As a first countable
$T_1$ space, it would then be [discrete](p-space-first-countable-discrete.md).
But fixing finitely many coordinates in $\{0,1\}^{\mathbb N}$ never
isolates a point. $\blacksquare$
