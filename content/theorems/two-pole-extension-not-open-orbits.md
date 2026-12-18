---
name: The two-pole extension of a nonempty space does not have open homeomorphism orbits
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.open-orbits]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.TwoPoleExtension.not_openOrbitsSpace
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) of a nonempty space does not
have [open homeomorphism orbits](../properties/open-orbits.md).

## Proof

The two poles are the only closed points of $S(X)$, so the homeomorphism orbit of a pole
is the two-point set of poles. Because $X$ is nonempty, every open set containing a pole
contains all of $X$ and therefore cannot be contained in the set of poles. Hence the orbit
of a pole is not open. $\blacksquare$

The nonemptiness condition is needed: the two-pole extension of the empty space is the
two-point discrete space, whose single orbit is open.
