---
name: Cardinality of semi-Hausdorff spaces with countable π-weight and open orbits
kind: implication
hypotheses: [countable-pi-weight, open-orbits, semi-hausdorff]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RegularOpenOrbitCodes.cardinality_open
---
## Statement

A [semi-Hausdorff](../properties/semi-hausdorff.md) space with
[countable π-weight](../properties/countable-pi-weight.md) and [open orbits](../properties/open-orbits.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

A countable π-base supplies a countable dense set and refines every nonempty open set.
Regular open sets distinguish all points, so the
[regular open count](regular-open-orbit-codes.md) applies to the whole space. $\blacksquare$
