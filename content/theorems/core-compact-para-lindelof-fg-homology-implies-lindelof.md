---
name: Core compactness and finitely generated homology in para-Lindelöf spaces
kind: implication
hypotheses: [core-compact, para-lindelof, finitely-generated-homology]
conclusion: lindelof
status: lean
lean: TopologyByExample.ParaLindelofComponents.core_fg
---
## Statement

Every [core-compact](../properties/core-compact.md)
[para-Lindelöf](../properties/para-lindelof.md) space $X$ with
[finitely generated total homology](../properties/finitely-generated-homology.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

The path components form a basis of the finitely generated free abelian
group $H_0(X; \mathbb Z)$, so there are only finitely many.
The [refinement argument for core-compact para-Lindelöf spaces](connected-core-compact-para-lindelof-implies-lindelof.md)
gives an open refinement of any open cover in which each member meets
only countably many others. This step uses no connectedness assumption.
The [chain argument on each path component](strongly-paracompact-fg-homology-implies-lindelof.md)
now gives a countable subcover. $\blacksquare$
