---
name: Strong Fréchet selection on uniform-height cones
kind: transfer
operator: uniform-cone
rule: iff-all
property: strongly-frechet-urysohn
status: lean
lean: TopologyByExample.UniformCone.strong_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$ is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
if and only if $X$ is.

## Proof

The property passes from the cone to the copy of $X$ at height one.

Conversely, suppose $X$ is strongly Fréchet–Urysohn. Let $A_n$
decrease in the cone and let
$p$ belong to all their closures. If $p$ has positive height it lies
in the open cylinder $X\times(0,1]$. The traces of $A_n$ there still
have $p$ in their closures. Use
[strong selection in a product with a first-countable factor](product-strongly-frechet-urysohn-first-countable.md).
At the apex choose from $A_n$ a point of height less than $1/(n+1)$.
These points converge to the apex by its neighbourhood base of
uniform strips. $\blacksquare$
