---
name: Second countable Artinian spaces have only countably many open sets
kind: implication
hypotheses: [artinian, second-countable]
conclusion: countably-many-open-sets
status: lean
lean: TopologyByExample.ArtinianSpace.countablyManyOpenSets
---
## Statement

A second countable [Artinian space](../properties/artinian.md) has
[at most countably many open sets](../properties/countably-many-open-sets.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) remains
[Artinian](kolmogorov-quotient-artinian.md) and
[second countable](kolmogorov-quotient-second-countable.md). It is
[Alexandrov](artinian-implies-alexandrov.md), so
[countable](t0-alexandrov-second-countable-implies-countable.md).
Each closed set in the quotient is the
[closure of a finite subset](artinian-subsets-have-finite-cofinal-sets.md).
There are only countably many such subsets and hence only countably
many open sets. Their inverse images are all the open sets of the
original space. $\blacksquare$
