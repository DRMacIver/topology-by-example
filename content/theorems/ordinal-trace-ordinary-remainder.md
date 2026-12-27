---
name: 'Extensions of the discrete integers with ordinal remainder'
kind: general
concerns:
  properties: [locally-compact, t2, separable]
status: lean
lean: TopologyByExample.CompactTraces.ordinary_remainder
---
## Statement

A [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space with a countably infinite dense
set of isolated points and remainder homeomorphic to
[$\omega_1$](../spaces/omega-one/index.md) is homeomorphic
to an [ordinal trace extension](../families/ordinal-trace-extensions/index.md)
with $K_\alpha=[0,\alpha]$.

## Proof

Enumerate the dense set by $\mathbb N$.
The whole of $\omega_1$ is a [closed carrier](../families/ordinal-patches/results/carrier.md)
yielding precisely these patches with the ordinary topology.
Apply [reconstruction](integer-trace-reconstruction.md)
using the [compact open base of cuts](../families/ordinal-patches/results/base.md). $\blacksquare$
