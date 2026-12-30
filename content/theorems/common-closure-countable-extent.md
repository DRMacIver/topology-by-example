---
name: Countable extent from common closure points
kind: general
concerns: {properties: [countable-extent, second-countable]}
status: lean
lean: TopologyByExample.UltrafilterRows.CommonClosure.extent
---
## Statement

Suppose $e:X\to Y$ is an injection into a second countable space and
satisfies the [common closure condition](common-closure-countable-intersections.md).
Then $X$ has [countable extent](../properties/countable-extent.md).

## Proof

Take a closed discrete $D$ and choose a countable $A\subseteq D$
with $e[A]$ dense in $e[D]$. Both $A$ and $D\setminus A$ are closed
in $X$. Their images have closures in $Y$ with countable intersection
by the [empty intersection criterion](common-closure-countable-intersections.md)
applied to a sequence repeating the two sets. That intersection
contains $e[D\setminus A]$, so $D$ is countable. $\blacksquare$
