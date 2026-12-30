---
name: Locally Lindelöf topological groups are strongly paracompact
kind: implication
hypotheses: [admits-topological-group-structure, locally-lindelof]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.AdmitsTopologicalGroupStructure.stronglyParacompact_of_locallyLindelof
---
## Statement

Every [locally Lindelöf](../properties/locally-lindelof.md) space
that [admits a topological group structure](../properties/admits-topological-group-structure.md)
is [strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Fix a compatible group structure and a Lindelöf neighbourhood $L$
of the identity. Choose a symmetric open identity neighbourhood
$U$ with $UU^{-1}\subseteq L$. By Zorn's lemma choose a maximal set
$A$ such that $a^{-1}b\notin U$ for distinct $a,b\in A$.
Unions of chains preserve this condition. By symmetry and maximality
the translates $aU$ for $a\in A$ cover the group.

Each Lindelöf subspace meets $A$ in a countable set. Indeed, each
point has an open neighbourhood $W$ with $W^{-1}W\subseteq U$.
Such a $W$ contains at most one point of $A$, and countably many
such neighbourhoods suffice to cover the subspace.

For any $x$, if $xU$ meets $aU$ then $a\in xUU^{-1}\subseteq xL$.
Hence $xU$ meets only countably many members of the cover by $aU$.
Given any open cover, for each $a\in A$ choose countably many of
its members covering $aL$ and intersect them with $aU$.
The resulting open refinement is locally countable.

The group is therefore [para-Lindelöf](../properties/para-lindelof.md).
It is [completely regular](admits-group-implies-completely-regular.md),
so the [strong paracompactness theorem for locally Lindelöf spaces](locally-lindelof-para-lindelof-regular-imply-strongly-paracompact.md)
applies. $\blacksquare$
