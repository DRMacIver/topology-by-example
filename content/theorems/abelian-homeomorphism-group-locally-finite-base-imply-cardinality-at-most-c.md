---
name: A locally finite base and commuting autohomeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, locally-finite-base]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.cardinality_of_abelian
---
## Statement

Every space $X$ with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and a [locally finite base](../properties/locally-finite-base.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

The base is [point-finite](locally-finite-base-implies-point-finite-base.md),
so $X$ is [Alexandrov](point-finite-base-implies-alexandrov.md).
By [counting pointed components](alexandrov-countable-components-homeomorphisms.md)
it suffices to prove that every connected component $C$ is countable.

Intersecting the basic opens with $C$ gives a locally finite base for
$C$, hence a [locally countable base](locally-finite-base-implies-locally-countable-base.md).
Thus $C$ is [second countable](locally-countable-base-connected-imply-second-countable.md).
Its points have least open neighbourhoods, and each of these must
belong to any base. There are therefore only countably many of them.

Points of $C$ with the same least neighbourhood belong to exactly the
same open subsets of $X$. Any transposition of two such points preserves
every open set and is an autohomeomorphism. Three such points would
give two transpositions that do not commute. There are thus at most two
points for each least neighbourhood, so $C$ is countable. $\blacksquare$
