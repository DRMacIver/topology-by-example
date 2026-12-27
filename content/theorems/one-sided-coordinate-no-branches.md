---
name: A one-sided coordinate precludes two branches
kind: general
concerns:
  properties: [homeomorphism-fixed-point-property, path-connected]
status: lean
lean: TopologyByExample.TwoBranches.impossible
---
## Statement

Let $u:X\to\mathbb R$ be continuous. If there is a neighbourhood of
$x$ on which $u$ is injective and takes its minimum at $x$, then $x$
cannot admit [two branches](two-branches-fixed-point.md).

## Proof

Restrict two proposed branches to short nondegenerate initial
intervals in the given neighbourhood. Both end at points distinct
from $x$. A real number strictly between $u(x)$ and the smaller
of the two final values must occur along each branch at a positive
time. By injectivity the branches then meet again. $\blacksquare$
