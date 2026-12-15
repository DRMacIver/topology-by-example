---
name: Locally compact zero-dimensional topological groups with a torsion homeomorphism group are compact
kind: implication
hypotheses: [locally-compact, zero-dimensional, admits-topological-group-structure, torsion-homeomorphism-group]
conclusion: compact
status: lean
lean: TopologyByExample.HomeoGroups.compactSpace_of_admitsTopologicalGroupStructure_locallyCompact_zeroDimensional_torsion
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[zero-dimensional](../properties/zero-dimensional.md) space that
[admits a topological group structure](../properties/admits-topological-group-structure.md)
and has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) is
[compact](../properties/compact.md).

## Proof

Fix a compatible group structure on the space $G$. By local compactness the identity has a
compact neighbourhood, and since $G$ has a basis of clopen sets it contains a clopen
neighbourhood $K$ of the identity; being closed in a compact set, $K$ is compact.

The map $x \mapsto xK$ is locally constant: since $K$ is compact and open, the tube lemma gives a neighbourhood $U$ of the identity with $UK \subseteq K$, and then $yK = xK$ whenever $x^{-1}y$ and $y^{-1}x$ lie in $U$. Its fibres
therefore form a partition of $G$ into clopen sets, and left translations carry any fibre onto
any other. Hence every permutation of the set of fibres lifts to a homeomorphism of $G$, which
acts on each fibre by a suitable translation. If there were infinitely many fibres, a
permutation with infinite order would lift to a homeomorphism of infinite order. So there are
only finitely many fibres, and $G$ is covered by finitely many translates $xK$ of the compact
set $K$; thus $G$ is compact. $\blacksquare$
