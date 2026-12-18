---
name: 'Every GO-space has dimension at most one'
kind: implication
hypotheses: [go-space]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.dimAtMostOne
---
## Statement

Every [GO-space](../properties/go-space.md) has
[dimension at most one](../properties/dim-at-most-one.md).

## Proof

Use the [two colour classes](go-space-avoidable-partitions.md)
each of which can be covered by disjoint open neighbourhoods of any
two disjoint closed sets. This implies normality, so a finite open
cover $(U_i)_{i<m}$ has a closed shrinking $(F_i)_{i<m}$. Indeed,
replace each member in turn by an open set containing the closed set
missed by all the other current members, with closure inside the
original member. Take closures after the last replacement.

For one colour class $S$ take disjoint open neighbourhoods $P_i,Q_i$
of $F_i$ and $X\setminus U_i$, respectively, with $S\subseteq P_i\cup Q_i$.
The open sets
$$
V_i=P_i\cap\bigcap_{j<i}Q_j
$$
are pairwise disjoint and lie in the corresponding $U_i$. They cover
$S$, since for $x\in S$ the least $i$ with $x\in P_i$ satisfies
$x\in V_i$. Repeat for the other colour and unite the two families
index by index. The result covers $X$ with multiplicity at most two. $\blacksquare$
