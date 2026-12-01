---
name: A closed copy of the continuum power
status: lean
lean: TopologyByExample.NaturalsSupercontinuumPower.exists_isClosedEmbedding
---
## Statement

The [continuum power](../../naturals-continuum-power/index.md) $\mathbb N^I$ embeds as a closed subspace of
$\mathbb N^{\mathcal P(I)}$.

## Proof

Use the singleton inclusion $a\mapsto\{a\}$. Extend each function by zero at
all nonsingleton coordinates. This map and the restriction back to singleton
coordinates are continuous, and restriction is a left inverse. The image is the
intersection of the closed conditions prescribing zero at every nonsingleton
coordinate. $\blacksquare$
