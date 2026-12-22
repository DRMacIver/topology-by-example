---
name: Finitely many open sets and an abelian homeomorphism group force finiteness
kind: implication
hypotheses: [finitely-many-open-sets, abelian-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.FiniteOpens.finite_of_abelian
---
## Statement

A space with [finitely many open sets](../properties/finitely-many-open-sets.md)
and an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Group the points by the open sets containing them. There are only finitely
many classes. If three distinct points $x,y,z$ belonged to one class,
the transpositions $(x\,y)$ and $(y\,z)$ would preserve every open set.
These homeomorphisms do not commute. Hence every class has at most two
points. $\blacksquare$
