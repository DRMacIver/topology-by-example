---
name: Restricting countable deletions to the condensed part
status: lean
lean: TopologyByExample.CondensedLuzinDeletion.deletion_equiv
---
## Statement

The subspace on the condensed part $C$ of the
[generic Luzin set with countable deletions](../../refined-generic-luzin/index.md)
is homeomorphic to the [countable-deletion refinement](../../../families/countable-deletions/index.md)
of the [condensed generic Luzin set](../../condensed-generic-luzin-set/index.md).

## Proof

The identity on $C$ is a homeomorphism. If $V$ is open in the generic
Luzin set $H$ and $A$ is countable, then
$$
C\cap(V\setminus A)=(C\cap V)\setminus(C\cap A).
$$
The right side is open in the refinement of $C$. Every basic open set
of the refinement of $C$ has this form, since one can take $A\subseteq C$.
Thus the two bases agree. $\blacksquare$
