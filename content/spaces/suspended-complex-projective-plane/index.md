---
name: Suspension of the complex projective plane
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWPower.negative_nonempty}
lean:
  type: TopologyByExample.CWPower.Negative
  module: TopologyByExample.Spaces.CWPowerNegative
forms:
  subject: the suspension of the complex projective plane
---
## Definition

Let $P$ be the [complex projective plane](../complex-projective-plane/index.md).
Take the quotient of $P\times[0,1]$ that identifies all points at height
zero to one pole and all points at height one to a second pole. Leave
each point at intermediate height in a class of its own.

## Description

This [simply connected](simply-connected.md) [finite CW-complex](cw-complex.md)
has [Euler characteristic $-1$](euler-characteristic-zero.md).
Nevertheless, [every continuous self-map has a fixed point](fixed-point-property.md).
The two nonzero [reduced integral homology groups](torsion-free-homology.md)
occur in odd degrees. The multipliers of a self-map on these groups have
the same parity, forcing its Lefschetz number to be odd.
