---
name: Hyperconnected spaces of second category are Baire
kind: implication
hypotheses: [hyperconnected, second-category]
conclusion: baire
status: lean
lean: TopologyByExample.baireSpace_of_preirreducible_not_meagre
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space of
[second category](../properties/second-category.md) is
[Baire](../properties/baire.md).

## Proof

Let $U$ be a nonempty open set and let $G_n$ be dense open sets.
By hyperconnectedness $U$ is dense too. If $U$ missed the intersection
of all the $G_n$, their complements together with the complement of
$U$ would form a countable cover by nowhere dense sets, a contradiction.
$\blacksquare$
