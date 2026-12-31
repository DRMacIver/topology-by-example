---
name: 'Groups of pointwise countable type have compact subgroups of countable outer character'
kind: general
concerns:
  properties: [pointwise-countable-type, admits-topological-group-structure, compact]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.compact_subgroup
---
## Statement

Every [topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
has a [compact](../properties/compact.md) subgroup $K$ with a countable
neighbourhood base in the group.

## Proof

*Shrinking to a subgroup.* Take a compact set $C$ containing the identity
with a countable neighbourhood base $(U_n)_{n\ge0}$. Starting at $V_0=G$,
choose closed symmetric identity neighbourhoods with
$V_{n+1}V_{n+1}\subseteq V_n\cap U_n$. This uses continuity of multiplication
and inversion and [regularity](admits-group-implies-completely-regular.md).
The $V_n$ decrease. Their intersection $K$ is closed under inversion
and multiplication. It is contained in every open set containing $C$,
hence in $\overline C$ by regularity. The latter is compact. Indeed each
open set containing $C$ contains $\overline C$ by regularity and compactness
of $C$, so a finite subcover of $C$ from any open cover of $\overline C$
also covers $\overline C$. Thus $K$ is compact.

*The neighbourhood base.* Each $V_n$ is a neighbourhood of $K$, since
$xV_{n+1}\subseteq V_n$ for $x\in K$. For any open $O$ containing $K$,
the increasing open sets $O\cup(G\setminus V_m)$ cover $C$. By compactness
one of them contains $C$, hence contains some $U_n$. Consequently
$V_{\max(m,n+1)}\subseteq O$. $\blacksquare$
