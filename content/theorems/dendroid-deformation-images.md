---
name: Images of deformations of a noncontractible dendroid
kind: general
concerns:
  properties: [contractible, locally-connected, arc-connected]
status: lean
lean: TopologyByExample.Dendroids.not_locallyConnected_range
---
## Statement

If $f:X\to X$ is homotopic to the identity of a noncontractible
[dendroid](dendroid-endpoints-exist.md), then $f(X)$ is not
locally connected.

## Proof

The image is a nonempty compact connected metrizable space.
The ambient dendroid has no simple closed curve, since the two
closed semicircles would have disconnected intersection. If the
image were locally connected, the inclusion $f(X)\to X$ would be
[nullhomotopic](peano-no-circle-nullhomotopy.md). Composing with
the map onto the image would contract $f$, and hence the identity.
$\blacksquare$
