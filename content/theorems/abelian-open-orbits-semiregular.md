---
name: Semiregular spaces with open orbits and commuting homeomorphisms are preregular
kind: implication
hypotheses: [open-orbits, abelian-homeomorphism-group, semiregular]
conclusion: r1
status: lean
lean: TopologyByExample.OpenOrbitSeparation.preregular
---
## Statement

A [semiregular](../properties/semiregular.md) space with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [preregular](../properties/r1.md).

## Proof

Two points that have no disjoint open neighbourhoods
[belong to the same regular open sets](abelian-open-orbits-semi-hausdorff.md).
This part of the argument uses only the open orbits and commutativity.
In a semiregular space regular open sets form a base, so the points
are topologically indistinguishable. $\blacksquare$
