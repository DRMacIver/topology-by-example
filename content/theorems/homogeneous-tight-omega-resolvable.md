---
name: Resolving homogeneous countably tight spaces without countable neighbourhoods
kind: implication
hypotheses: [homogeneous, countable-tightness, ~locally-countable]
conclusion: omega-resolvable
status: lean
lean: TopologyByExample.ThinCDH.homogeneous
---
## Statement

A [homogeneous](../properties/homogeneous.md)
[countably tight](../properties/countable-tightness.md) space that
is not [locally countable](../properties/locally-countable.md)
is [$\omega$-resolvable](../properties/omega-resolvable.md).

## Proof

A countable nonempty open set could be moved by homeomorphisms
to give a countable neighbourhood of every point. Therefore every
nonempty open set is uncountable. Apply the
[countable tightness criterion](countably-tight-uncountable-open-omega-resolvable.md). $\blacksquare$
