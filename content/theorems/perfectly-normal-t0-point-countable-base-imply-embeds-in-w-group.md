---
name: Perfect normality and a point-countable basis give a W-group embedding
kind: implication
hypotheses: [t0, perfectly-normal, point-countable-base]
conclusion: embeds-in-w-group
status: lean
lean: TopologyByExample.EmbedsInWGroup.of_perfect_point_countable
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md)
[$T_0$](../properties/t0.md) space with a
[point-countable basis](../properties/point-countable-base.md)
[embeds in a topological $W$-group](../properties/embeds-in-w-group.md).

## Proof

In a perfectly normal space each closed set is a [zero set](../glossary/zero-and-cozero-sets.md). Thus every
member of the basis is a cozero set, and the
[cozero basis criterion](point-countable-cozero-base-w-group.md) applies. $\blacksquare$
