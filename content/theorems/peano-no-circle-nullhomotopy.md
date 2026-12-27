---
name: Nullhomotopies of maps from Peano continua
kind: general
concerns:
  properties: [compact, connected, locally-connected, second-countable, t2]
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.nullhomotopic
---
## Statement

Every continuous map from a nonempty compact connected locally
connected second countable space to a Hausdorff space with no
simple closed curve is nullhomotopic.

## Proof

Factor the map through its [image](peano-image-dendrite.md), which
is a [contractible dendrite](dendrite-contractible.md).
$\blacksquare$
