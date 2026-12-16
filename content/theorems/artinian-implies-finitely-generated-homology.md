---
name: Artinian spaces have finitely generated total homology
kind: implication
hypotheses: [artinian]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.ArtinianSpace.fgHomology
---
## Statement

Every [Artinian](../properties/artinian.md) space has
[finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

Otherwise choose a minimal open subset $A$ without finitely generated
total homology. It is nonempty, since the homology of the empty space
vanishes. Moreover $A$ is Alexandrov, being a subspace of an
[Alexandrov space](artinian-implies-alexandrov.md).

If $A$ is ultraconnected it is
[weakly contractible](alexandrov-ultraconnected-nonempty-implies-weakly-contractible.md)
and therefore [acyclic](weakly-contractible-implies-acyclic.md), so it
[has finitely generated total homology](acyclic-implies-finitely-generated-homology.md).

Otherwise two points have disjoint closures in $A$. The complements
of those closures are proper open subsets covering $A$. By minimality
both of them and their intersection have finitely generated total
homology. The [Mayer–Vietoris argument](finite-generation-homology-open-union.md)
gives the same conclusion for $A$, again a contradiction. $\blacksquare$
