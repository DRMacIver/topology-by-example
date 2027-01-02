---
name: "Locally path connected, Abelian fundamental group, Trivial first homology implies Finite fundamental group"
kind: implication
hypotheses: [locally-path-connected, abelian-fundamental-group, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.FiniteT0.finiteFundamentalGroup_of_abelian_of_trivialFirstHomology
---
## Statement

Every [locally path connected](../properties/locally-path-connected.md) space with an [abelian fundamental group](../properties/abelian-fundamental-group.md) and [trivial first homology](../properties/trivial-first-homology.md) has a [finite fundamental group](../properties/finite-fundamental-group.md).

## Proof

Every
[space with an abelian fundamental group and trivial first homology has a finite fundamental group](abelian-fundamental-group-trivial-first-homology-implies-finite-fundamental-group.md),
whether or not it is locally path connected. $\blacksquare$
