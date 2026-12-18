---
name: 'Biconnected Alexandrov spaces are door spaces in cardinality at least four'
kind: implication
hypotheses: [biconnected, alexandrov, at-least-four-points]
conclusion: door
status: lean
lean: TopologyByExample.DoorSpace.of_biconnected
---
## Statement

Every [biconnected](../properties/biconnected.md) [Alexandrov](../properties/alexandrov.md) space with [at least four points](../properties/at-least-four-points.md) is a [door space](../properties/door.md).

## Proof

By the [classification of biconnected Alexandrov spaces](biconnected-alexandrov-stars.md),
there is a point $p$ such that either every set containing $p$ is open
or every set omitting $p$ is open. In either case, for every subset
one of it and its complement is open. $\blacksquare$
