---
name: Singleton saturations in first countable almost P-spaces
kind: general
concerns: {properties: [almost-p-space, first-countable]}
status: lean
lean: TopologyByExample.AlmostPSpace.interior_saturation
---
## Statement

In a [first countable](../properties/first-countable.md)
[almost P-space](../properties/almost-p-space.md),
the saturation of each singleton has nonempty interior.

## Proof

The saturation of $\{x\}$ is the intersection of all open neighbourhoods
of $x$. It is already the intersection of a countable open neighbourhood
base at $x$. Hence it is a nonempty $G_\delta$ set and has nonempty
interior. $\blacksquare$
