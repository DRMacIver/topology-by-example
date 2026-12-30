---
name: 'Only the identity homeomorphism of a line with translated rows of bridges has a fixed point'
kind: general
concerns:
  properties: [nontrivial-point-stabilizers, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.LineBridges.Pattern.free
---
## Statement

In a [line with translated rows of bridges](translated-line-bridge-periods.md),
a homeomorphism of the space onto itself which fixes a point is the
identity.

## Proof

A translation with nonzero displacement fixes no point on the
line and carries every bridge to a different row. Displacement
zero gives the identity. These are all the homeomorphisms by
the [period description](translated-line-bridge-periods.md).
$\blacksquare$
