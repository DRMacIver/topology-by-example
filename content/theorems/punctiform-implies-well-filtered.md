---
name: Punctiform spaces are well-filtered
kind: implication
hypotheses: [punctiform]
conclusion: well-filtered
status: lean
lean: TopologyByExample.wellFiltered_of_punctiform
---
## Statement

Every [punctiform](../properties/punctiform.md) space is
[well-filtered](../properties/well-filtered.md).

## Proof

Let $\mathcal K$ be a nonempty filtered family of compact saturated sets,
and suppose that a closed set $F$ meets every member. We show that
$F$ meets their intersection.

Fix $K\in\mathcal K$ and work in the compact subspace $K$. The members
of $\mathcal K$ contained in $K$ still form a filtered family, and every
member of $\mathcal K$ contains one of them. Choose a minimal closed
subset $A$ of $K$ contained in $F\cap K$ and meeting every member of
this smaller family. Such a set exists by Zorn's lemma, since the
intersection of a decreasing chain still meets each member by compactness
of that member.

If two relatively open sets in $K$ meet $A$, removing either one from
$A$ leaves a proper closed subset. By minimality each open set therefore
contains the trace on $A$ of some member of the smaller family.
Filteredness gives a common refinement whose nonempty trace lies in
both open sets. Thus $A$ is irreducible and in particular connected.

Being closed in $K$, the set $A$ is compact. Punctiformity makes it
a singleton, and its point lies in $F$ and in every member of
$\mathcal K$. $\blacksquare$
