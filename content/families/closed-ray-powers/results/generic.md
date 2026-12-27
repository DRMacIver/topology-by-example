---
name: 'Generic points and greatest elements'
order: 11
status: lean
lean: TopologyByExample.RayPowers.generic_iff
---
## Statement

The power $X$ has a [generic point](../../../properties/has-generic-point.md)
if and only if $A$ has a greatest element.

## Proof

*A greatest element.* The corresponding constant function dominates
every point, so it is generic by [specialisation](specialisation.md).

*A generic point.* It must dominate every constant function. Its
value at any one coordinate is therefore a greatest element. $\blacksquare$
