---
name: Compact second countable images without Cantor copies
kind: general
concerns: {properties: [contains-cantor-set, t2, second-countable, compact, countable]}
status: lean
lean: TopologyByExample.ContainsCantorSet.countable_range
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md) space containing no [Cantor set](../properties/contains-cantor-set.md). Every continuous map
from a compact second countable space to $X$ has [countable](../properties/countable.md) range.

## Proof

The image is compact Hausdorff and has a countable network given by
the images of the members of a countable base. Hence it has a
[countable base](compact-hausdorff-countable-network-second-countable.md)
and is [metrizable](regular-t2-second-countable-implies-metrizable.md).
An uncountable image would [contain a Cantor set](uncountable-compact-metrizable-cantor.md). $\blacksquare$
