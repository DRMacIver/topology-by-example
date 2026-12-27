---
name: "Regular open sets in hyperconnected spaces"
kind: implication
hypotheses: [hyperconnected]
conclusion: countably-many-regular-open-sets
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.of_preirreducible
---
## Statement

A [hyperconnected](../properties/hyperconnected.md) space has
[countably many regular open sets](../properties/countably-many-regular-open-sets.md).

## Proof

Any two nonempty open sets meet. Thus a pairwise disjoint family of
nonempty open sets has at most one member. Apply the
[finite regular open algebra criterion](finite-regular-open-algebra.md). $\blacksquare$
