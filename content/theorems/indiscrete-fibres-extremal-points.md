---
name: Generic and focal points over indiscrete fibres
kind: general
concerns: {properties: [has-generic-point, has-focal-point]}
status: lean
lean: TopologyByExample.IndiscreteFibres.extremal_points
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md).
Then $Y$ has a [generic point](../properties/has-generic-point.md)
if and only if $X$ does, and $Y$ has a
[focal point](../properties/has-focal-point.md) if and only if $X$ does.

## Proof

The nonempty open sets of $Y$ are precisely the inverse images of
nonempty open sets of $X$. A point of $Y$ belongs to them all precisely
when its image belongs to every nonempty open set of $X$. The same
argument with closed sets gives the assertion about focal points. $\blacksquare$
