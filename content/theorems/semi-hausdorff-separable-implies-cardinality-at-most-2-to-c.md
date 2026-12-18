---
name: A cardinal bound for separable semi-Hausdorff spaces
kind: implication
hypotheses: [semi-hausdorff, separable]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.NetworkMultiplicity.cardinal_of_semiHausdorff_separable
---
## Statement

Every [separable](../properties/separable.md)
[semi-Hausdorff](../properties/semi-hausdorff.md) space
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

The trace of a regular open set on a countable dense set determines it
by taking the interior of the closure. Thus there are at most
$\mathfrak c$ regular open sets. They separate points, so the map sending
a point to the family of regular open sets containing it is injective.
The power set of the family has size at most $2^{\mathfrak c}$. $\blacksquare$
