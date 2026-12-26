---
name: Instantaneous avoidance on neighbourhoods mapping properly to spaces with property C
kind: general
concerns:
  properties: [metrizable, paracompact, normal, countable-dimensional, finite-dimensional]
status: lean
lean: TopologyByExample.UnstablePoint.smallPushes_iff_instantPush_of_proper_propertyC
---
## Statement

Suppose a neighbourhood $K$ of a point $a$ in a metric space $X$
admits a continuous closed map with compact fibres into a normal
paracompact space with [Haver's property $C$](haver-compatible-indices.md).
Then $a$ is [homotopically unstable](unstable-point-localization.md)
if and only if a homotopy of $X$ starting at the identity misses $a$
at every positive time.

## Proof

Both [homotopical instability](unstable-point-local-invariance.md)
and [instantaneous avoidance](instantaneous-avoidance-local-invariance.md)
can be tested on $K$. For the forward implication apply the
[deformation theorem for maps](haver-instantaneous-deformation.md)
to the identity of $K$. The reverse implication follows by supporting
an instantaneous deformation in a ball of arbitrarily small radius.
$\blacksquare$

## Examples

The identity map works when $K$ itself has property $C$, as it does
for any [second countable countable-dimensional metric space](haver-countable-dimensional.md).
This includes the [second countable finite-dimensional case](finite-dimensional-second-countable-regular-implies-countable-dimensional.md).
For the product of such a space with a compact metric space, use the
projection onto the first factor.
