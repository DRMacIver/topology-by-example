---
name: Wedge of a dispersion tail and the open extension of the rationals and Arens space
construction:
  operator: wedge
  args: [dispersion-tail-nat, open-extension-rationals-sum-arens-space]
lean:
  type: TopologyByExample.ClosedPointWedge TopologyByExample.DispersionTailNat (TopologyByExample.OpenExtension (ℚ ⊕ TopologyByExample.ArensSpace))
  module: TopologyByExample.Spaces.DispersionWedges
forms:
  subject: the wedge of a dispersion tail and the open extension of the rationals and Arens space
---
## Definition

Take the [closed-point wedge](../../operators/wedge.md) of the
[dispersion tail over the discrete naturals](../dispersion-tail-nat/index.md)
and the [open extension of the disjoint sum of the rationals and Arens space](../open-extension-rationals-sum-arens-space/index.md).
The construction identifies a closed dispersion point of the first summand
with a closed dispersion point of the second. The [glued point](has-dispersion-point.md) is
a dispersion point of the wedge.
