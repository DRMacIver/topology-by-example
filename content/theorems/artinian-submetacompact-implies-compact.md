---
name: Submetacompact Artinian spaces are compact
kind: implication
hypotheses: [artinian, submetacompact]
conclusion: compact
status: lean
lean: TopologyByExample.ArtinianSpace.compact_of_submetacompact
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[Artinian](../properties/artinian.md) space is compact.

## Proof

Let $\mathcal U$ be an open cover. Choose a
[finite set of points whose singleton closures cover the space](artinian-subsets-have-finite-cofinal-sets.md).
For each such point $x$ choose an open refinement of $\mathcal U$
covering the space in which only finitely many members contain $x$.
The refinement may depend on $x$.

Every open set meeting $\overline{\{x\}}$ contains $x$. Hence those
finitely many members cover $\overline{\{x\}}$. Replacing each of them
by a member of $\mathcal U$ containing it and taking all the chosen
points together gives a finite subcover. $\blacksquare$
