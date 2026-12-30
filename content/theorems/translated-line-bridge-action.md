---
name: 'Free action on a line with translated rows of bridges'
kind: general
concerns:
  properties: [nontrivial-point-stabilizers, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.LineBridges.Pattern.free
---
## Statement

In the [space with translated rows of bridges](translated-line-bridge-periods.md),
every point has trivial stabilizer.

## Proof

A translation with nonzero displacement fixes no point on the
line and carries every bridge to a different row. Displacement
zero gives the identity. These are all the homeomorphisms by
the [period description](translated-line-bridge-periods.md).
$\blacksquare$
