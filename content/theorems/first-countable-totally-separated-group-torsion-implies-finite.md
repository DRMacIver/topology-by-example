---
name: First-countable totally separated topological groups with a torsion homeomorphism group are finite
kind: implication
hypotheses: [first-countable, totally-separated, admits-topological-group-structure, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_admitsTopologicalGroupStructure_firstCountable_totallySeparated_torsion
---
## Statement

Every [first-countable](../properties/first-countable.md)
[totally separated](../properties/totally-separated.md) space that
[admits a topological group structure](../properties/admits-topological-group-structure.md)
and has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) is
[finite](../properties/finite.md).

## Proof

Fix a compatible group structure. A discrete space with a torsion homeomorphism group is
[finite](discrete-torsion-homeo-implies-finite.md), so it suffices to show that the group $G$ is
discrete. Suppose not; by homogeneity no point is isolated.

Inside any nonempty clopen set, a small translation can be used to swap two disjoint clopen
pieces while fixing a prescribed finite set. Applying such swaps one after another delays a
chosen point's first return for as many steps as we like, and the displacement of the
resulting map can be kept inside any prescribed neighbourhood of the identity.

Choose pairwise disjoint nonempty clopen sets $U_n$ accumulating only at the identity, a
countable neighbourhood base $(B_n)$ at the identity, and on $U_n$ a homeomorphism $f_n$,
fixing everything outside $U_n$ and with displacement in $B_n$, under which a point $p_n \in
U_n$ does not return within $n$ steps. Combine the $f_n$ into a single map that is the identity
outside $\bigcup U_n$. Because the displacements tend to the identity, this map and its inverse
are continuous even where the sets $U_n$ accumulate. If it had finite order $n$, then $p_n$
would return to itself after $n$ steps, a contradiction. $\blacksquare$
