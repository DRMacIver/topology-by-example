---
name: Clopen separation in small strategically Menger F-spaces
kind: implication
hypotheses: [f-space, cardinality-less-than-2-to-c, strategically-menger]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.FSpace.stronglyZeroDimensional_of_strategicallyMenger
---
## Statement

Every [strategically Menger](../properties/strategically-menger.md)
[F-space](../properties/f-space.md) of
[cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md)
is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Every continuous real-valued function has
[countable image](strategically-menger-f-space-countable-images.md)
and therefore misses a value of $[0,5]$. This gives
[clopen separators for disjoint zero sets](strongly-zero-dimensional-from-interval-omission.md).
$\blacksquare$
