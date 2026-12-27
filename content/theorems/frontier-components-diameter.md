---
name: 'Component diameters on the frontier'
kind: general
concerns: {properties: [compact, totally-disconnected]}
status: lean
lean: TopologyByExample.diam_connectedComponentIn_frontier
---
## Statement

Let $K$ be compact in a real normed space and suppose its complement
is connected and nonempty. At each $x\in\partial K$, the components
of $x$ in $K$ and in $\partial K$ have equal diameter.

## Proof

By the [component correspondence](frontier-components.md), the
frontier of the component $C$ of $x$ in $K$ is precisely its component
in $\partial K$. If $C$ is a singleton the conclusion follows.
Otherwise a pair attaining the positive diameter of the compact set
$C$ must have both endpoints on its frontier. An endpoint in the
interior could be moved a little farther from the other along their line. $\blacksquare$
