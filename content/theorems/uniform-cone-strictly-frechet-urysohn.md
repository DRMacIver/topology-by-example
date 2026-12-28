---
name: Strict Fréchet selection on uniform-height cones
kind: transfer
operator: uniform-cone
rule: iff-all
property: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.UniformCone.strict_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$ is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md)
if and only if $X$ is.

## Proof

The property passes to the copy of $X$ at height one.
Conversely, suppose $X$ is strictly Fréchet–Urysohn and $p$ belongs
to the closure of each set $A_n$ in the cone. At positive height
the traces of the sets on the open cylinder still have $p$ in their
closures, so [strict selection in the product](product-strictly-frechet-urysohn-first-countable.md)
gives points of $A_n$ converging to $p$. At the apex choose a point
of $A_n$ of height less than $1/(n+1)$. Every neighbourhood of the apex
contains all points of sufficiently small height. $\blacksquare$
