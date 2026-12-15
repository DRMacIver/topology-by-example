---
name: Hereditarily connected spaces are hereditarily collectionwise normal
kind: implication
hypotheses: [hereditarily-connected]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.SatV3.hereditarilyCollectionwiseNormalSpace_of_hereditarilyConnected
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space is [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

Every subspace $D$ of a hereditarily connected space is hereditarily connected, hence [ultraconnected](hereditarily-connected-implies-ultraconnected.md), so any two nonempty closed subsets of $D$ meet: if $x \in F$ and $y \in G$, a point of the closure of $\{x\}$ and the closure of $\{y\}$ lies in $F \cap G$.

Distinct members of a discrete family of closed sets are disjoint. So such a family in $D$ has at most one nonempty member. Give that member the whole space $D$ as its open neighbourhood and every empty member the empty set; the neighbourhoods are pairwise disjoint. Thus $D$ is collectionwise normal. $\blacksquare$
