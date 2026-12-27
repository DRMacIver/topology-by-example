---
name: 'Closed points and least elements'
order: 10
status: lean
lean: TopologyByExample.RayPowers.closed_point_iff
---
## Statement

The power $X$ has a [closed point](../../../properties/has-closed-point.md)
if and only if $A$ has a least element.

## Proof

*A least element.* The function constantly equal to it has closed
singleton by [specialisation](specialisation.md).

*A closed point.* If $\{x\}$ is closed, then every coordinatewise
lower point must equal $x$. Lowering one coordinate is therefore
impossible, so its value is a least element. $\blacksquare$
