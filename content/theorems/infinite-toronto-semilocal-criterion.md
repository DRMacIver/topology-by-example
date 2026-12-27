---
name: Semilocal and global simple connectivity in infinite Toronto spaces
kind: general
concerns: {properties: [toronto, path-connected, semilocally-simply-connected, simply-connected]}
status: lean
lean: TopologyByExample.TorontoSpace.semiSimple_iff_simplyConnected
---
## Statement

Let $X$ be an infinite [path connected](../properties/path-connected.md)
[Toronto space](../properties/toronto.md). Then $X$ is
[semilocally simply connected](../properties/semilocally-simply-connected.md)
if and only if it is [simply connected](../properties/simply-connected.md).

## Proof

Simple connectivity gives the semilocal condition using $X$ itself
at each point. Conversely $X$ is
[locally path connected](path-connected-toronto-implies-locally-path-connected.md)
and [hyperconnected](infinite-path-connected-toronto-implies-hyperconnected.md).
Every nonempty open set is therefore dense, so $X$ is extremally
disconnected. Now apply the
[covering criterion](extremally-disconnected-connected-locally-path-connected-semilocally-simply-connected-implies-simply-connected.md).
$\blacksquare$
