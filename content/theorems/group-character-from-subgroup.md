---
name: 'The character of a group is at most the weight of a subgroup of countable outer character'
kind: general
concerns:
  properties: [admits-topological-group-structure, first-countable]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.character_le
---
## Statement

Let $K$ be a subgroup with a countable neighbourhood base in a
[topological group](../properties/admits-topological-group-structure.md)
$G$. The character of $G$ is at most the weight of $K$, taking both
cardinals to be at least $\aleph_0$. Here character is the least bound
on the sizes of local bases.

## Proof

Let $(U_n)$ be a neighbourhood base at $K$. From a base of size $w(K)$
in $K$ take all members $B$ containing the identity. For each such $B$,
[regularity](admits-group-implies-completely-regular.md) gives a closed
identity neighbourhood $F_B$ in $G$ with $F_B\cap K\subseteq B$.

Given an open identity neighbourhood $O$ in $G$, choose $B\subseteq O\cap K$.
The open set $O\cup(G\setminus F_B)$ contains $K$, hence contains some
$U_n$. Then $F_B\cap U_n\subseteq O$. The interiors of the sets
$F_B\cap U_n$ give a base at the identity of size at most $w(K)$.
Translations give the same bound at all other points. $\blacksquare$
