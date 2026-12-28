---
name: Indiscrete compact connected subsets of quasi-sober R₀ nodec spaces
kind: general
concerns:
  properties: [nodec, quasi-sober, r0, compact, connected, indiscrete]
status: lean
lean: TopologyByExample.NodecSpace.compact_inseparable
---
## Statement

Every [compact](../properties/compact.md)
[connected](../properties/connected.md) subset of a
[quasi-sober](../properties/quasi-sober.md)
[$R_0$](../properties/r0.md) [nodec](../properties/nodec.md)
space is [indiscrete](../properties/indiscrete.md).

## Proof

Let $V$ be a nonempty hyperconnected open set. Its closure is
irreducible and hence has a generic point. By $R_0$ each point
of $\overline V$ is topologically indistinguishable from that
generic point, hence from every other point of $\overline V$.
Thus $V=\overline V$ and $V$ is indiscrete.

A connected set meeting such a $V$ lies entirely in $V$, since
$V$ is clopen. A compact set meeting no such $V$ consists of
[only finitely many closed points](nodec-compact-hyperconnected.md).
It is discrete, so if connected it has at most one point.
$\blacksquare$
